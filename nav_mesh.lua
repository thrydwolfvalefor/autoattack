-- ===========================================================================
-- nav_mesh.lua -- v7.02: aa nav / aa farm walk with PlayerNav's walk meshes
-- (Mark, 12-27: "I am more interested in utilizing the 3d meshes and
-- navigation knowledge directly into AA somehow, while keeping memory low").
--
-- The meshes (addons/PlayerNav/data/<zone name> - <id>.pnav, baked by
-- PlayerNavManager) and the mesh reader / A* (addons/PlayerNav/modules/
-- pnav.lua) are used where they are -- nothing is copied into AA yet.
--
-- v7.08: in the game a job took 1.3-2.2 s (not the 20 ms measured outside it)
-- and froze the game that long. Now:
--   * the work is cut into slices of about 8 ms with a frame in between (no
--     freeze) -- in AA's own coroutines, or in the background with a callback;
--   * the zone's mesh is kept while it's being used and dropped 60 s after
--     its last use or on a zone change (2-5 MB while you walk / farm with it,
--     nothing otherwise) -- the next job doesn't load it again.
-- ===========================================================================
-- v7.46 (Mark, 12-27: "copy the needed data into the AA folder so that 3d mesh
-- walking can work without a PlayerNav folder or install"): AA keeps its own
-- copy -- autoattack/mesh/ (the reader: pnav.lua + 4 helpers, from PlayerNav,
-- used with its author's OK) and autoattack/mesh/data/<zone id>.pnav (the
-- meshes). A zone's mesh that isn't there is downloaded from AA's GitHub the
-- first time it's needed (one file, 0.1-2.4 MB) and kept; the reader too.
-- addons/PlayerNav is still used when it's there and AA's copy isn't.
local M = {}
local PN = windower.addon_path .. '../PlayerNav/'
local AAM = windower.addon_path .. 'mesh/'
M.none = {}              -- zones with no mesh on GitHub either (this session)
M.err = {}               -- v7.54: why a zone's mesh / the reader couldn't be had (said once in chat)
M.ZONES = '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,200,201,202,203,204,205,206,207,208,209,211,212,213,215,216,217,218,222,223,224,225,226,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,256,257,258,259,260,261,262,263,264,265,266,267,268,269,270,271,272,273,274,275,276,277,278,279,280,281,282,283,284,285,287,288,289,290,291,292,293,294,295,296,297,298,299'   -- v7.54: the zones with a mesh on GitHub (aa nav mesh all)
M.LIB = {'pnav.lua', 'pnav_detail.lua', 'pnav_codec.lua', 'gate_routes.lua', 'terrain_avoid.lua'}
local files = nil
local C = nil            -- the kept mesh: {zone, nav, g, t, kb}
local slice_t, can_yield = 0, false
M.keep = 60              -- seconds a mesh is kept after its last use
M.budget = 0.008         -- seconds of work per slice
M.last = nil             -- what the last job did (aa nav mesh shows it)

local function pause()
    if can_yield and os.clock() - slice_t > M.budget then coroutine.yield() end
end

-- the .pnav for a zone ID, or nil
function M.file(zone)
    if not files then
        files = {}
        for _, dir in ipairs({PN .. 'data/', AAM .. 'data/'}) do   -- AA's own copy wins (read last)
            local list = windower.get_dir and windower.get_dir(dir)
            for _, n in pairs(type(list) == 'table' and list or {}) do
                n = tostring(n)
                local id = n:match(' %- (%d+)%.pnav$') or n:match('^(%d+)%.pnav$')
                if id then files[tonumber(id)] = dir .. n end
            end
        end
    end
    return files[tonumber(zone) or -1]
end
-- v7.46: true also when it can be downloaded (not known missing yet)
function M.has(zone)
    if M.file(zone) then return true end
    local z = tonumber(zone) or 0
    return z > 0 and aa_http_get ~= nil and not M.none[z]
end
local function base_url()
    return (aa_update_url and aa_update_url()) or 'https://raw.githubusercontent.com/thrydwolfvalefor/autoattack/main/'
end
local function save(path, body)
    local fh = io.open(path, 'wb')
    if not fh then return false end
    fh:write(body)
    fh:close()
    return true
end
local function mkdirs()
    if windower.dir_exists and windower.create_dir then
        if not windower.dir_exists(AAM) then windower.create_dir(AAM) end
        if not windower.dir_exists(AAM .. 'data') then windower.create_dir(AAM .. 'data') end
    end
end
local function exists(p)
    if windower.file_exists then return windower.file_exists(p) end
    local fh = io.open(p, 'rb')
    if fh then fh:close(); return true end
    return false
end
-- the mesh reader: AA's copy, else PlayerNav's, else download AA's copy
function M.reader()
    if exists(AAM .. 'pnav.lua') then return AAM .. 'pnav.lua' end
    if exists(PN .. 'modules/pnav.lua') then return PN .. 'modules/pnav.lua' end
    if not aa_http_get then return nil, 'no mesh reader (aa update)' end
    mkdirs()
    for _, n in ipairs(M.LIB) do
        if not exists(AAM .. n) then
            local body, e = aa_http_get(base_url() .. 'mesh/' .. n)
            local why = (not body or not loadstring(body)) and ('mesh reader ' .. n .. ': ' .. tostring(e or 'not a Lua file'))
                or (not save(AAM .. n, body) and ('could not write ' .. AAM .. n))
            if why then
                if not M.err.reader then M.err.reader = why; windower.add_to_chat(167, '[AA] mesh: could not get the mesh reader (' .. why .. ') -- walking straight lines.') end
                return nil, why
            end
        end
    end
    return AAM .. 'pnav.lua'
end
-- download a zone's mesh into autoattack/mesh/data (nil when GitHub has none)
function M.fetch(zone)
    local z = tonumber(zone) or -1
    if M.none[z] or not aa_http_get then return nil, 'no mesh for zone ' .. z end
    local body, e = aa_http_get(base_url() .. 'mesh/data/' .. z .. '.pnav')
    local why
    if not body or #body < 64 then why = 'no mesh for zone ' .. z .. ' (' .. tostring(e or 'empty') .. ')' end
    local path = AAM .. 'data/' .. z .. '.pnav'
    if not why then mkdirs(); if not save(path, body) then why = 'could not write ' .. path end end
    if why then   -- v7.54: said in chat (was silent: "straight there")
        M.none[z] = true
        M.err[z] = why
        local listed = (',' .. M.ZONES .. ','):find(',' .. z .. ',', 1, true)
        if listed or not tostring(e):find('404') then
            windower.add_to_chat(167, string.format('[AA] mesh: could not get the walk mesh for zone %d (%s) -- walking straight lines here.', z, why))
        end
        return nil, why
    end
    M.file(z)
    files[z] = path
    windower.add_to_chat(207, string.format('[AA] mesh: downloaded the walk mesh for zone %d (%d KB) -- kept in autoattack/mesh/data.', z, math.floor(#body / 1024)))
    return path
end
function M.kept() return C and C.zone, C and C.kb end

function M.drop()
    if not C then return end
    if C.nav and C.nav.clear_cache then pcall(C.nav.clear_cache) end
    C = nil
    collectgarbage('collect')
end
-- call often: drops the mesh 60 s after its last use / in another zone
-- v7.35 (Mark, 12-27: "we can keep it loaded while a farm is running, but only
-- if it doesn't continue to grow"): hold = kept while a farm runs here (no
-- reload every few minutes). PlayerNav's own caches on it are bounded (64
-- floor details, one region label per polygon); nav.lua also checks AA's
-- memory every 10 min while held and drops it if AA grew.
function M.tick(zone, hold)
    if C and C.zone == zone and hold then C.t = os.clock(); return end
    if C and (C.zone ~= zone or os.clock() - C.t > M.keep) then M.drop() end
end

local function get(zone)
    if C and C.zone == zone then C.t = os.clock(); return C.nav, C.g end
    M.drop()
    local path = M.file(zone)
    if not path then
        local why
        path, why = M.fetch(zone)   -- v7.46
        if not path then error(why or ('no mesh for zone ' .. tostring(zone)), 0) end
    end
    local c0 = collectgarbage('count')
    local rp, re = M.reader()   -- v7.46: AA's copy first
    if not rp then error(tostring(re), 0) end
    local f, e = loadfile(rp)
    if not f then error('mesh reader pnav.lua: ' .. tostring(e), 0) end
    local nav = f()
    local g = nav.load(path, pause)
    if not g then error('could not read ' .. path, 0) end
    C = {zone = zone, nav = nav, g = g, t = os.clock(), kb = math.floor(collectgarbage('count') - c0)}
    return nav, g
end

-- run fn(nav, g) on the zone's mesh.
--   done = nil, sleep = true : in an AA coroutine -- slices with frames between, returns the results
--   done = nil, sleep = nil  : right now in one go (can freeze a moment if the mesh isn't loaded yet)
--   done = function(r1, r2)  : in the background; done() gets the results (nil, why on a failure)
function M.with(zone, fn, done, sleep)
    if not M.has(zone) then
        local e = 'no mesh for zone ' .. tostring(zone)
        if done then done(nil, e) end
        return nil, e
    end
    if M.busy and not (done or sleep) then return nil, 'the mesh is busy with another job' end
    local t0, loaded, co
    local function begin()
        t0, loaded = os.clock(), C and C.zone == zone
        co = coroutine.create(function() local nav, g = get(zone); return fn(nav, g) end)
        M.busy = true
    end
    local slices = 0
    local function drive(sleepy)
        if sleepy then while M.busy do coroutine.sleep(0.05) end end   -- one job at a time
        begin()
        while true do
            slice_t, can_yield = os.clock(), sleepy
            local ok, a, b = coroutine.resume(co)
            can_yield = false
            slices = slices + 1
            if coroutine.status(co) == 'dead' then
                M.busy = false
                M.last = {ms = math.floor((os.clock() - t0) * 1000 + 0.5), kb = C and C.kb or 0, ok = ok,
                          loaded = not loaded, slices = slices}
                if C then C.t = os.clock() end
                if not ok then return nil, tostring(a) end
                return a, b
            end
            coroutine.sleep(0.02)
        end
    end
    if done then
        coroutine.schedule(function() done(drive(true)) end, 0)
        return
    end
    return drive(sleep and true or false)
end

-- the floor (poly, height) under x,y nearest to height z
local function floor_at(nav, g, x, y, z)
    local h = nav.probe(g, {x = x, y = y, z = z}, pause)
    if h.nearest then return h.nearest, h.z, h.id ~= nil end
end
-- straight line a -> b stays on the mesh (no wall / drop / gap)
local function clear(nav, g, a, b)
    local dx, dy = b.x - a.x, b.y - a.y
    local d = math.sqrt(dx * dx + dy * dy)
    local n = math.max(1, math.ceil(d / 0.75))
    local z = a.z
    for k = 1, n do
        local x, y = a.x + dx * k / n, a.y + dy * k / n
        local h = nav.probe(g, {x = x, y = y, z = z}, pause)
        if not h.id then return false end
        z = h.z
        pause()
    end
    return true, z
end
M.clear_line = clear
-- v7.09: a spot just off the mesh (an NPC by a wall, you in a doorway -- the
-- mesh keeps a margin from walls): the nearest covered spot within 8y
local function onto(nav, g, x, y, z)
    for r = 1, 8 do
        for k = 0, 11 do
            local th = k * math.pi / 6
            local px, py = x + r * math.cos(th), y + r * math.sin(th)
            local h = nav.probe(g, {x = px, y = py, z = z or 0}, pause)
            if h.nearest and (not z or math.abs(h.z - z) < 4) then return px, py, h.z end
        end
        pause()
    end
end
-- mesh path a -> b (both {x, y, z}; b.z may be a guess): points after a,
-- ending at b, smoothed to as few straight legs as the mesh allows.
local function path(nav, g, a, b)
    local s = nav.start(g, a, pause)
    -- v7.14: only a floor at your height counts (Oldton 06:18: the only mesh
    -- above the spot you stood on was a ceiling 43y up, so every way was "no
    -- way through"); else the nearest covered spot at your height (onto)
    local sp = s.id or ((s.nearest and s.z and math.abs(s.z - (a.z or s.z)) < 4) and s.nearest or nil)
    local gp, gz = floor_at(nav, g, b.x, b.y, b.z or a.z)
    if gp and b.z and gz and math.abs(gz - b.z) >= 4 then gp = nil end
    if not sp then   -- v7.09: start from the nearest covered spot
        local x, y, z = onto(nav, g, a.x, a.y, a.z ~= 0 and a.z or nil)
        if x then
            local rest, why = path(nav, g, {x = x, y = y, z = z}, b)
            if not rest then return nil, why end
            table.insert(rest, 1, {x = x, y = y, z = z})
            return rest
        end
    end
    if not gp then   -- v7.09: end at the nearest covered spot, then straight on to b
        local x, y, z = onto(nav, g, b.x, b.y, b.z)
        if x and sp then
            local rest, why = path(nav, g, a, {x = x, y = y, z = z})
            if not rest then return nil, why end
            rest[#rest + 1] = {x = b.x, y = b.y, z = z}
            return rest
        end
    end
    if not sp or not gp then return nil, 'off the mesh' end
    local gh = nav.probe(g, {x = b.x, y = b.y, z = gz}, pause)
    local ps, pg = sp, gp
    if s.id and gh.id and nav.pair then
        local x1, x2 = nav.pair(g, s, gh, pause)
        if x1 then ps, pg = x1, x2 end
    end
    local route = nav.plan(g, ps, pg, {x = b.x, y = b.y, z = gz}, pause)
    if not route then return nil, 'no way through' end
    local raw = {{x = a.x, y = a.y, z = a.z}}
    if s.entry then raw[#raw + 1] = {x = s.entry.x, y = s.entry.y, z = s.z} end
    for k = #route, 1, -1 do raw[#raw + 1] = {x = route[k].x, y = route[k].y, z = route[k].z} end
    -- string-pull: from each kept point, the farthest point (up to 16 on) in a clear line
    local out, i = {}, 1
    while i < #raw do
        local j = math.min(#raw, i + 16)
        while j > i + 1 and not clear(nav, g, raw[i], raw[j]) do j = j - 1 end
        out[#out + 1] = raw[j]
        i = j
    end
    -- v7.17 (Mark, 12-27: "please go back to original mesh version... smoothing
    -- the corners is NOT working"): straight legs corner to corner, as in v7.09
    -- v7.22 (Mark, 12-27: "its still getting stuck when a mob is found"): a
    -- corner the way wraps round sits right on the obstacle's edge, and you
    -- bump it -- each corner moves up to 1y away from the obstacle (out of the
    -- bend), only where the legs to and from it stay clear. Still straight legs.
    local prev = {x = a.x, y = a.y, z = a.z}
    for k = 1, #out - 1 do
        local P, B = out[k], out[k + 1]
        local ux, uy = prev.x - P.x, prev.y - P.y
        local vx, vy = B.x - P.x, B.y - P.y
        local lu, lv = math.sqrt(ux * ux + uy * uy), math.sqrt(vx * vx + vy * vy)
        if lu > 0.5 and lv > 0.5 then
            local bx, by = ux / lu + vx / lv, uy / lu + vy / lv   -- into the bend (toward the obstacle)
            local lb = math.sqrt(bx * bx + by * by)
            if lb > 0.05 then
                for _, push in ipairs({1.0, 0.5}) do
                    local Q = {x = P.x - bx / lb * push, y = P.y - by / lb * push, z = P.z}
                    if clear(nav, g, prev, Q) and clear(nav, g, Q, B) then out[k] = Q; P = Q; break end
                end
            end
        end
        prev = P
    end
    return out
end
M.path_in = path

-- a way from a (you, with z) to b: list of points after a, or nil, why
function M.detour(zone, a, b, done, sleep)
    return M.with(zone, function(nav, g) return path(nav, g, a, b) end, done, sleep)
end

-- fill in a recorded route: wherever the straight line between two points
-- crosses a wall / gap, the mesh way between them goes in. uses (doors /
-- NPCs by point index) are moved along, and the legs next to them are left
-- alone (a door isn't on the mesh). Gives {pts, uses, added}.
function M.dense(zone, pts, z0, uses, done, sleep)
    uses = uses or {}
    return M.with(zone, function(nav, g)
        local out, nu, added = {}, {}, 0
        local z = z0
        for k = 1, #pts do
            local p = pts[k]
            if k > 1 and not uses[k] and not uses[k - 1] then
                local a = out[#out]
                local _, za = floor_at(nav, g, a.x, a.y, z)
                local _, zb = floor_at(nav, g, p.x, p.y, za or z)
                local A = {x = a.x, y = a.y, z = za or z}
                if za and zb and not clear(nav, g, A, {x = p.x, y = p.y, z = zb}) then
                    local w = path(nav, g, A, {x = p.x, y = p.y, z = zb})
                    if w and #w > 1 then
                        for q = 1, #w - 1 do out[#out + 1] = {x = w[q].x, y = w[q].y, mesh = true}; added = added + 1 end
                    end
                end
                z = zb or z
            end
            out[#out + 1] = p
            if uses[k] then nu[#out] = uses[k] end
        end
        return {pts = out, uses = nu, added = added}
    end, done, sleep)
end
-- v7.55: listed zones whose mesh isn't on this PC yet
function M.missing()
    local n = 0
    for id in M.ZONES:gmatch('%d+') do if not M.file(tonumber(id)) then n = n + 1 end end
    return n
end
-- v7.54: download every zone's mesh now (in an AA coroutine; one file a second)
function M.get_all(say)
    local todo = {}
    for id in M.ZONES:gmatch('%d+') do
        local z = tonumber(id)
        M.none[z] = nil
        if not M.file(z) then todo[#todo + 1] = z end
    end
    if #todo == 0 then return say('mesh: every zone\'s walk mesh is here already (' .. select(2, M.ZONES:gsub(',', '')) + 1 .. ' zones).') end
    if M.getting then return say('mesh: already downloading them.') end
    M.getting = true
    say(string.format('mesh: downloading %d zone walk meshes (about %d MB) -- one a second; nav works meanwhile.', #todo, math.floor(#todo * 0.6 + 0.5)))
    local got, bad = 0, 0
    local rp = M.reader()
    if not rp then M.getting = nil; return say('mesh: the reader could not be had -- ' .. tostring(M.err.reader)) end
    for i, z in ipairs(todo) do
        while true do   -- v7.55: not while you fight or zone (a download stalls the game a moment)
            local pl = windower.ffxi.get_player()
            local inf = windower.ffxi.get_info()
            if pl and pl.status ~= 1 and inf and (inf.zone or 0) > 0 then break end
            coroutine.sleep(3)
        end
        local p = M.fetch(z)
        if p then got = got + 1 else bad = bad + 1 end
        if i % 25 == 0 then say(string.format('mesh: %d of %d downloaded (%d failed).', i, #todo, bad)) end
        coroutine.sleep(1)
    end
    M.getting = nil
    say(string.format('mesh: done -- %d downloaded, %d failed. They live in autoattack/mesh/data.', got, bad))
end
return M
