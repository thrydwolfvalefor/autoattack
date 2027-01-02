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
M.budget = 0.014         -- seconds of work per slice (v7.58: was 0.008; a way took 15 s of waiting)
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
    -- v8.03: reading a mesh leaves tens of MB of decoding behind -- freed right away
    -- (one short collect) instead of sitting in AA's memory until the collector gets there
    collectgarbage('collect')
    C = {zone = zone, nav = nav, g = g, t = os.clock(), kb = math.max(0, math.floor(collectgarbage('count') - c0))}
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
            if aa_next_frame then aa_next_frame() else coroutine.sleep(0) end   -- v9.38: the next frame for real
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
-- v7.60 (Mark, 12-27: "'//aa nav splintered' accidently took me upstairs to the
-- 'Door: Audience Chamber' instead of around the stairs and behind"): Ru'Lude
-- Gardens, both ends on the ground floor (1.9) -- the straight line between them
-- ran up the palace stairs (to -6.7) and the mesh counted it as clear. Now a line
-- is clear only if the floor along it stays within M.zdev of the straight height
-- between its two ends (a stair between two corners at its foot and top still is).
M.zdev = 3
local function clear(nav, g, a, b)
    local dx, dy = b.x - a.x, b.y - a.y
    local d = math.sqrt(dx * dx + dy * dy)
    local n = math.max(1, math.ceil(d / 0.75))
    local z = a.z
    local za, zb = tonumber(a.z), tonumber(b.z)
    for k = 1, n do
        local x, y = a.x + dx * k / n, a.y + dy * k / n
        local h = nav.probe(g, {x = x, y = y, z = z}, pause)
        if not h.id then return false end
        z = h.z
        if za and zb and z and math.abs(z - (za + (zb - za) * k / n)) > M.zdev then return false end
        pause()
    end
    return true, z
end
M.clear_line = clear
-- v9.20 (Mark, 12-30 08:16: "its having a tough time walking through the SE area, on the way to
-- the canyon efts"): Abyssea - Tahrongi, Conflux #01 -> the efts: the mesh's corridor dips south
-- to (124, -680) round a rock; the straightened leg (113, -672) -> (129, -674) was "clear" but ran
-- 2y from the mesh's edge, and the character stuck on the rock at (122, -671) (01:08, 08:10,
-- 08:15). A straightened leg now also needs M.clearance (1y) of floor on both sides of it --
-- it keeps to the corridor's middle (more legs, none hugging an edge). 0 = as before
M.clearance = 1.0
-- v9.21: is (x, y) at height z on the floor of the mesh held now? true / false; nil = not known
-- (that zone's mesh isn't in memory). Quick, no job: for checking a point AA moved itself
function M.floor_ok(zone, x, y, z)
    if not (C and C.zone == zone and C.nav and C.g and x and y) then return nil end
    local ok, h = pcall(C.nav.probe, C.g, {x = x, y = y, z = tonumber(z) or 0}, pause)
    if not ok or not h then return nil end
    if h.id then return true end
    if h.nearest and h.z and z and math.abs(h.z - z) < M.zdev then return true end
    return false
end
-- v9.95 (Mark, 01-01 11:10 -- 10:36-11:10 stuck at a Dark Miasma at (218, 1) in Abyssea - Attohwa that the
-- counteragents didn't put out): spots the way must keep away from, per zone: {x, y, z, r, till (os.clock)}.
-- M.block / M.unblock (nav.lua: the miasma watch). The mesh's way goes round them: the polygons within r
-- are never entered (pnav M.BLOCK) and no straightened leg passes within r
M.BLOCKS = M.BLOCKS or {}
function M.block(zone, x, y, z, r, secs)
    local L = M.BLOCKS[zone] or {}
    for i = #L, 1, -1 do if (L[i].x - x) ^ 2 + (L[i].y - y) ^ 2 < 9 then table.remove(L, i) end end
    L[#L + 1] = {x = x, y = y, z = z, r = r or 5, till = os.clock() + (secs or 1200)}
    M.BLOCKS[zone] = L
    M.BLOCKV = (M.BLOCKV or 0) + 1
end
function M.unblock(zone, x, y)
    local L = M.BLOCKS[zone]
    if not L then return end
    local n0 = #L
    for i = #L, 1, -1 do if (L[i].x - x) ^ 2 + (L[i].y - y) ^ 2 < 9 then table.remove(L, i) end end
    if #L ~= n0 then M.BLOCKV = (M.BLOCKV or 0) + 1 end
end
function M.blocks_now(zone)
    local L = zone and M.BLOCKS[zone]
    if not L then return nil end
    local now = os.clock()
    for i = #L, 1, -1 do if L[i].till < now then table.remove(L, i); M.BLOCKV = (M.BLOCKV or 0) + 1 end end
    return #L > 0 and L or nil
end
local function seg_near(a, b, L)
    if not L then return false end
    local dx, dy = b.x - a.x, b.y - a.y
    local dd = dx * dx + dy * dy
    for _, k in ipairs(L) do
        local t = dd > 0 and math.max(0, math.min(1, ((k.x - a.x) * dx + (k.y - a.y) * dy) / dd)) or 0
        local px, py = a.x + dx * t, a.y + dy * t
        if (px - k.x) ^ 2 + (py - k.y) ^ 2 < k.r * k.r then return true end
    end
    return false
end
M.ACTIVE_BLOCKS = nil
local function wide(nav, g, a, b)
    if seg_near(a, b, M.ACTIVE_BLOCKS) then return false end   -- v9.95
    local ok, z = clear(nav, g, a, b)
    if not ok then return false end
    local w = M.clearance or 0
    local dx, dy = b.x - a.x, b.y - a.y
    local d = math.sqrt(dx * dx + dy * dy)
    if w <= 0 or d < 2 then return ok, z end
    local nx, ny = -dy / d * w, dx / d * w
    local n = math.max(1, math.ceil(d / 1.5))
    local za, zb = tonumber(a.z) or 0, tonumber(b.z) or tonumber(a.z) or 0
    for k = 1, n - 1 do
        local t = k / n
        local x, y, zz = a.x + dx * t, a.y + dy * t, za + (zb - za) * t
        for _, s in ipairs({1, -1}) do
            local h = nav.probe(g, {x = x + nx * s, y = y + ny * s, z = zz}, pause)
            if not h.id or math.abs((h.z or zz) - zz) > M.zdev then return false end
        end
        pause()
    end
    return ok, z
end
-- v7.09: a spot just off the mesh (an NPC by a wall, you in a doorway -- the
-- mesh keeps a margin from walls): the nearest covered spot within 8y
-- v7.57: any = no height known / none near yours: whatever level is there
local function onto(nav, g, x, y, z, any)
    for r = 1, 8 do
        for k = 0, 11 do
            local th = k * math.pi / 6
            local px, py = x + r * math.cos(th), y + r * math.sin(th)
            local h = nav.probe(g, {x = px, y = py, z = z or 0}, pause)
            if h.nearest and (any or not z or math.abs(h.z - z) < 4) then return px, py, h.z end
        end
        pause()
    end
end
-- mesh path a -> b (both {x, y, z}; b.z may be a guess): points after a,
-- ending at b, smoothed to as few straight legs as the mesh allows.
local function path1(nav, g, a, b)
    local s = nav.start(g, a, pause)
    -- v7.14: only a floor at your height counts (Oldton 06:18: the only mesh
    -- above the spot you stood on was a ceiling 43y up, so every way was "no
    -- way through"); else the nearest covered spot at your height (onto)
    local sp = s.id or ((s.nearest and s.z and math.abs(s.z - (a.z or s.z)) < 4) and s.nearest or nil)
    local gp, gz = floor_at(nav, g, b.x, b.y, b.z or a.z)
    if gp and b.z and gz and math.abs(gz - b.z) >= 4 then gp = nil end
    if not sp then   -- v7.09: start from the nearest covered spot
        -- v7.57: your height as it is -- 0 is a height too (Port Jeuno's ground is at 0;
        -- it was read as "not known" and the way began on another level: 17 legs)
        local x, y, z = onto(nav, g, a.x, a.y, a.z)
        if not x then x, y, z = onto(nav, g, a.x, a.y, a.z, true) end
        if x then
            local rest, why = path1(nav, g, {x = x, y = y, z = z}, b)
            if not rest then return nil, why end
            table.insert(rest, 1, {x = x, y = y, z = z})
            return rest
        end
    end
    if not gp then   -- v7.09: end at the nearest covered spot, then straight on to b
        local x, y, z = onto(nav, g, b.x, b.y, b.z)
        if x and sp then
            local rest, why = path1(nav, g, a, {x = x, y = y, z = z})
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
    -- v9.95: the polygons under the blocked spots (C.zone) -- not entered by the way
    local BL = C and M.blocks_now(C.zone)
    local bset = nil
    if BL then
        local key = tostring(C.zone) .. ':' .. tostring(M.BLOCKV)
        if M.BSET_KEY == key then bset = M.BSET
        else
            bset = {}
            for _, k in ipairs(BL) do
                for dx = -k.r, k.r, 1.5 do
                    for dy = -k.r, k.r, 1.5 do
                        if dx * dx + dy * dy <= k.r * k.r then
                            local h = nav.probe(g, {x = k.x + dx, y = k.y + dy, z = k.z or a.z or 0}, pause)
                            if h and h.id then bset[h.id] = true end
                        end
                    end
                end
            end
            M.BSET, M.BSET_KEY = bset, key
        end
        -- you stand in one: that polygon is left out of the blocks (the way out is through it). v10.15 (Mark, 01-01
        -- 16:10, "run into the same walls over and over"): before, standing in ANY blocked polygon dropped ALL the
        -- blocks -- the survey's wall 2.5y ahead always took in your own polygon, so no block ever counted
        if bset[ps] then
            local b2 = {}
            for id in pairs(bset) do if id ~= ps then b2[id] = true end end
            bset = next(b2) and b2 or nil
        end
    end
    M.ACTIVE_BLOCKS = bset and BL or nil
    nav.BLOCK = bset
    local route = nav.plan(g, ps, pg, {x = b.x, y = b.y, z = gz}, pause)
    nav.BLOCK = nil
    if not route then return nil, 'no way through' end
    local raw = {{x = a.x, y = a.y, z = a.z}}
    if s.entry then raw[#raw + 1] = {x = s.entry.x, y = s.entry.y, z = s.z} end
    for k = #route, 1, -1 do raw[#raw + 1] = {x = route[k].x, y = route[k].y, z = route[k].z} end
    -- string-pull: from each kept point, the farthest point (up to 16 on) in a clear line
    local out, i = {}, 1
    while i < #raw do
        local j = math.min(#raw, i + 16)
        while j > i + 1 and not wide(nav, g, raw[i], raw[j]) do j = j - 1 end   -- v9.20: with room either side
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
    local AB = M.ACTIVE_BLOCKS
    M.ACTIVE_BLOCKS = nil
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
                    if clear(nav, g, prev, Q) and clear(nav, g, Q, B) and not seg_near(prev, Q, AB) and not seg_near(Q, B, AB) then out[k] = Q; P = Q; break end
                end
            end
        end
        prev = P
    end
    return out
end
-- v7.56 (Mark, 12-27: "//aa nav ashrad ... isn't finding a mesh to walk through
-- the environment" -- Bastok Markets, Home Point #4 -> Bashraf). Two causes:
--   * the mesh of some zones is in pieces: the top step of every stair up to
--     the fountain plaza is missing (1.5y gap, 1y rise), so no way joined them.
--     Now, when there is no way, the pieces are joined where their edges are a
--     step apart (M.gap across, M.rise up / down) and the way crosses there.
--   * an NPC's height isn't known and the floor nearest to YOUR height was taken
--     (the wrong level). Now the levels at the spot that you can get to count.
M.gap, M.rise = 1.8, 1.1
local function u16(s, i) local a, b = s:byte(i, i + 1); return a + b * 256 end
local function region(nav, g, id, z)
    return (next(nav.region_set(g, {id = id, z = z or 0}, pause)))
end
-- the places to step from one piece of the mesh to another: list of
-- {r1, x1, y1, z1, r2, x2, y2, z2}; worked out once per loaded mesh
local function steps(nav, g)
    if g.aa_steps then return g.aa_steps end
    local d, reg, big = g.data, {}, nil
    for i = 0, g.count - 1 do
        reg[i] = region(nav, g, i, g.cz[i])
        if i % 64 == 0 then pause() end
    end
    for r, n in pairs(g.sizes) do if not big or n > g.sizes[big] then big = r end end
    -- open edges, a point every yalm (moved a little into its polygon)
    local function edges(want, fn)
        for i = 0, g.count - 1 do
            if (reg[i] == big) == want then
                local p = g.offset[i]
                local n = d:byte(p)
                for k = 0, n - 1 do
                    if u16(d, p + 1 + 2 * (n + k)) == 65535 then
                        local a, b = u16(d, p + 1 + 2 * k), u16(d, p + 1 + 2 * ((k + 1) % n))
                        local ax, ay, az, bx, by, bz = g.x[a], g.y[a], g.z[a], g.x[b], g.y[b], g.z[b]
                        local m = math.max(1, math.ceil(math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2)))
                        for s = 0, m do
                            local f = s / m
                            fn(i, ax + f * (bx - ax), ay + f * (by - ay), az + f * (bz - az))
                        end
                    end
                end
            end
            if i % 16 == 0 then pause() end
        end
    end
    local X, Y, Z, I, cell, n = {}, {}, {}, {}, {}, 0
    local function key(x, y) return math.floor(x / 2) * 65536 + math.floor(y / 2) end
    local best = {}
    local function look(i, x, y, z)
        for u = -1, 1 do for v = -1, 1 do
            for _, q in ipairs(cell[key(x + 2 * u, y + 2 * v)] or {}) do
                local dz = math.abs(Z[q] - z)
                if reg[I[q]] ~= reg[i] and dz <= M.rise then
                    local dd = math.sqrt((X[q] - x) ^ 2 + (Y[q] - y) ^ 2)
                    if dd <= M.gap then
                        local r1, r2 = math.min(reg[i], reg[I[q]]), math.max(reg[i], reg[I[q]])
                        local k = r1 .. ':' .. r2 .. ':' .. math.floor(x / 6) .. ':' .. math.floor(y / 6)
                        local c = dd + dz
                        if not best[k] or c < best[k].c then
                            best[k] = {c = c, i = i, x = x, y = y, z = z, j = I[q], x2 = X[q], y2 = Y[q], z2 = Z[q]}
                        end
                    end
                end
            end
        end end
    end
    edges(false, function(i, x, y, z)
        look(i, x, y, z)
        n = n + 1
        X[n], Y[n], Z[n], I[n] = x, y, z, i
        local k = key(x, y)
        local c = cell[k]
        if not c then c = {}; cell[k] = c end
        c[#c + 1] = n
    end)
    if n > 0 then edges(true, look) end
    local out = {}
    local function inward(i, x, y)   -- 0.3y into its polygon, off the very edge
        local dx, dy = g.cx[i] - x, g.cy[i] - y
        local l = math.max(0.001, math.sqrt(dx * dx + dy * dy))
        local f = math.min(1, 0.3 / l)
        return x + dx * f, y + dy * f
    end
    for _, b in pairs(best) do
        local x1, y1 = inward(b.i, b.x, b.y)
        local x2, y2 = inward(b.j, b.x2, b.y2)
        out[#out + 1] = {reg[b.i], x1, y1, b.z, reg[b.j], x2, y2, b.z2}
    end
    table.sort(out, function(p, q) if p[2] ~= q[2] then return p[2] < q[2] end return p[3] < q[3] end)
    g.aa_steps = out
    return out
end
-- shortest chain of steps from a (region ra) to any goal {x, y, z, r}: goal, {step points}
local function chain(st, a, ra, goals)
    local N = {}   -- one node per side you come out on
    for _, s in ipairs(st) do
        N[#N + 1] = {r0 = s[1], x0 = s[2], y0 = s[3], z0 = s[4], r = s[5], x = s[6], y = s[7], z = s[8]}
        N[#N + 1] = {r0 = s[5], x0 = s[6], y0 = s[7], z0 = s[8], r = s[1], x = s[2], y = s[3], z = s[4]}
    end
    local cur, bestg, bestc = {r = ra, x = a.x, y = a.y, c = 0}, nil, math.huge
    while cur and cur.c < bestc do
        cur.done = true
        for _, q in ipairs(goals) do
            if q.r == cur.r then
                local c = cur.c + math.sqrt((q.x - cur.x) ^ 2 + (q.y - cur.y) ^ 2) + (q.off or 0) * 3
                if c < bestc then bestg, bestc, q.from = q, c, cur end
            end
        end
        local nx
        for _, v in ipairs(N) do
            if not v.done then
                if v.r0 == cur.r then
                    local c = cur.c + math.sqrt((v.x0 - cur.x) ^ 2 + (v.y0 - cur.y) ^ 2) + 5
                    if c < (v.c or math.huge) then v.c, v.prev = c, cur end
                end
                if v.c and (not nx or v.c < nx.c) then nx = v end
            end
        end
        cur = nx
        pause()
    end
    if not bestg then return nil end
    local list, v = {}, bestg.from
    while v.prev do table.insert(list, 1, v); v = v.prev end
    return bestg, list
end
-- every level of the mesh at / within r0..r1 of b (b.z known: only that level)
local function levels(nav, g, b, zref, r0, r1)
    if not g.aa_zmin then
        local lo, hi = math.huge, -math.huge
        for _, z in pairs(g.z) do if z < lo then lo = z end; if z > hi then hi = z end end
        g.aa_zmin, g.aa_zmax = lo, hi
    end
    local lo, hi = math.max(g.aa_zmin, zref - 40), math.min(g.aa_zmax, zref + 40)
    if b.z then lo, hi = b.z - 1.2, b.z + 1.2 end
    local out = {}
    for r = r0, r1 do
        for k = 0, (r == 0) and 0 or 11 do
            local th = k * math.pi / 6
            local x, y = b.x + r * math.cos(th), b.y + r * math.sin(th)
            local any = nav.probe(g, {x = x, y = y, z = zref}, pause)
            if any.nearest then
                local seen, z = {}, lo
                while z <= hi + 2.4 do
                    local h = nav.probe(g, {x = x, y = y, z = z}, pause)
                    for id, hz in pairs(h.options) do
                        if not seen[id] and (not b.z or math.abs(hz - b.z) < 4) then
                            seen[id] = true
                            out[#out + 1] = {x = x, y = y, z = hz, off = r, r = region(nav, g, id, hz)}
                        end
                    end
                    z = z + 2.4
                end
            end
            pause()
        end
    end
    return out
end
local function walks(nav, g, a, b, smax)
    -- v7.64 (Mark, 12-27: "is there a command where I can walk around the give POS
    -- data to fill in the mesh map?"): walks recorded with aa nav mesh rec (M.links)
    -- join pieces the mesh doesn't: the mesh way to the walk's point nearest you
    -- (on your piece), along the walk to its point nearest the goal, then the mesh
    -- (or straight) on to the goal
    -- v7.65 (Mark, 12-27: "ran all around the upper jueno Chocobo stable and the
    -- ramp down to it"): the walks are one net -- every point joined to the next
    -- one and to any point of any walk within 3y (same height) -- and the shortest
    -- way through it is taken (v7.64 followed the walk in the order it was walked,
    -- loops and all)
    if M.links then
        local smax2 = smax and smax * smax
        local ok, list = pcall(M.links, M.zone_now)
        local P = {}
        for _, wk in ipairs(ok and list or {}) do
            local first = #P + 1
            for i, p in ipairs(wk) do P[#P + 1] = {x = p.x, y = p.y, z = p.z, prev = (i > 1) and (#P) or nil} end
            if #P < first then P = P end
        end
        if #P >= 2 then
            local n = #P
            local adj = {}
            for i = 1, n do adj[i] = {} end
            local function link(i, j)
                local d = math.sqrt((P[i].x - P[j].x) ^ 2 + (P[i].y - P[j].y) ^ 2)
                adj[i][#adj[i] + 1] = {j, d}
                adj[j][#adj[j] + 1] = {i, d}
            end
            for i = 1, n do
                if P[i].prev then link(i, P[i].prev) end
                for j = i + 1, n do
                    if j ~= (P[i].prev or 0) and math.abs(P[i].z - P[j].z) < 1.5 and (P[i].x - P[j].x) ^ 2 + (P[i].y - P[j].y) ^ 2 <= 9 then link(i, j) end
                end
                if i % 50 == 0 then pause() end
            end
            -- the goal end: the point nearest the goal (15y at most)
            local gi, gd = nil, 15 ^ 2
            for i, p in ipairs(P) do
                local d = (p.x - b.x) ^ 2 + (p.y - b.y) ^ 2
                if d < gd then gi, gd = i, d end
            end
            if gi then
                -- the start end: the nearest points to you that the mesh can reach (3 tries)
                local order = {}
                for i = 1, n do order[i] = i end
                table.sort(order, function(i, j) return (P[i].x - a.x) ^ 2 + (P[i].y - a.y) ^ 2 < (P[j].x - a.x) ^ 2 + (P[j].y - a.y) ^ 2 end)
                for t = 1, math.min(3, n) do
                    local si = order[t]
                    if smax2 and (P[si].x - a.x) ^ 2 + (P[si].y - a.y) ^ 2 > smax2 then break end   -- v9.43
                    if si ~= gi then
                        local sd = (P[si].x - a.x) ^ 2 + (P[si].y - a.y) ^ 2
                        local w1 = (sd <= 4) and {} or path1(nav, g, a, P[si])
                        if w1 then
                            -- shortest way through the net si -> gi
                            local dist, from, done = {[si] = 0}, {}, {}
                            while true do
                                local u, ud = nil, math.huge
                                for k, d in pairs(dist) do if not done[k] and d < ud then u, ud = k, d end end
                                if not u or u == gi then break end
                                done[u] = true
                                for _, e in ipairs(adj[u]) do
                                    local v, nd = e[1], ud + e[2]
                                    if not dist[v] or nd < dist[v] then dist[v], from[v] = nd, u end
                                end
                            end
                            if dist[gi] then
                                local chainp, v = {}, gi
                                while v do table.insert(chainp, 1, v); v = from[v] end
                                local out = {}
                                for _, q in ipairs(w1) do out[#out + 1] = q end
                                for _, k in ipairs(chainp) do out[#out + 1] = {x = P[k].x, y = P[k].y, z = P[k].z, rec = true} end
                                local e = P[gi]
                                if (b.x - e.x) ^ 2 + (b.y - e.y) ^ 2 > 1 then
                                    local w2 = path1(nav, g, {x = e.x, y = e.y, z = e.z}, b)
                                    if w2 then for _, q in ipairs(w2) do out[#out + 1] = q end
                                    else out[#out + 1] = {x = b.x, y = b.y, z = e.z} end
                                end
                                return out
                            end
                        end
                    end
                end
            end
        end
    end
    return nil
end
local function path0(nav, g, a, b)
    local why
    if b.z then   -- height known: straight as before; joined pieces only when there's no way
        local w
        w, why = path1(nav, g, a, b)
        if w then return w end
    end
    local s = nav.start(g, a, pause)
    local A, id, z = a, s.id, s.z
    if not id and s.nearest and math.abs(s.z - (a.z or s.z)) < 4 then id = s.nearest end
    if not id then
        local x, y, oz = onto(nav, g, a.x, a.y, a.z)
        if not x then x, y, oz = onto(nav, g, a.x, a.y, a.z, true) end
        if not x then return nil, why or 'off the mesh' end
        A = {x = x, y = y, z = oz}
        id, z = nav.probe(g, A, pause).nearest, oz
    end
    local ra = region(nav, g, id, z)
    local zref = a.z or 0
    for _, ring in ipairs({{0, 0}, {0, 3}, {4, 8}}) do   -- the spot itself and close by, then farther
        local L = levels(nav, g, b, zref, ring[1], ring[2])
        if ring[2] == 0 then   -- quick: the spot itself, on your level and your piece
            local q0
            for _, q in ipairs(L) do if q.r == ra and math.abs(q.z - zref) < 4 then q0 = q end end
            L = q0 and {q0} or {}
        end
        if #L > 0 then
            -- v7.58 (Mark, 12-27: "tried to take him to the dinghy instead of curio
            -- moogle", Port San d'Oria): the moogle stands 2y off the mesh of his own
            -- level, so only the harbour under him was found (18 legs down there for
            -- 9y). Every level within 3y counts now; the shortest way there wins.
            local bw, bl = nil, math.huge
            if not b.z then
                local lev = {}
                for _, q in ipairs(L) do
                    if q.r == ra then
                        local hit
                        for _, v in ipairs(lev) do if math.abs(v.z - q.z) < 3 then hit = v; break end end
                        if not hit then lev[#lev + 1] = q
                        elseif q.off < hit.off then
                            for k, v in ipairs(lev) do if v == hit then lev[k] = q end end
                        end
                    end
                end
                for _, q in ipairs(lev) do
                    local w, e = path1(nav, g, a, {x = q.x, y = q.y, z = q.z})
                    if w then
                        if q.off > 0 then w[#w + 1] = {x = b.x, y = b.y, z = q.z} end
                        local l, px, py = q.off * 2, a.x, a.y
                        for _, p in ipairs(w) do l = l + math.sqrt((p.x - px) ^ 2 + (p.y - py) ^ 2); px, py = p.x, p.y end
                        if l < bl then bw, bl = w, l end
                    else why = e end
                end
                if bw then return bw end
            end
            local q, list = chain(steps(nav, g), A, ra, L)
            if q then
                local out, from, ok = {}, a, true
                local function leg(p)
                    local w, e = path1(nav, g, from, p)
                    if not w then why, ok = e, false; return end
                    for _, v in ipairs(w) do out[#out + 1] = v end
                end
                for _, v in ipairs(list) do
                    if ok then leg({x = v.x0, y = v.y0, z = v.z0}) end
                    if ok then
                        out[#out + 1] = {x = v.x, y = v.y, z = v.z, step = true}
                        from = {x = v.x, y = v.y, z = v.z}
                    end
                end
                if ok then leg({x = q.x, y = q.y, z = q.z}) end
                if ok then
                    if q.off > 0 then out[#out + 1] = {x = b.x, y = b.y, z = q.z} end
                    return out
                end
            end
        end
    end
    do   -- v9.43: as its own function (walks) -- the mesh had no way: your walks
        local w = walks(nav, g, a, b)
        if w then return w end
    end
    -- v7.66 (Mark, 12-27: "The navigation up the stairs from the upper jueno mog house
    -- was not great... running along the stair walls most of the way up"): Upper
    -- Jeuno's mesh is in many small pieces (stairs, landings); from one of them there
    -- was "no way through" and AA ran straight up the stairs. Now, YOUR end too:
    -- the nearest spot within 12y on a piece the goal is on, straight there, then
    -- the mesh way on.
    do
        local G = levels(nav, g, b, zref, 0, 3)
        local seen = {}
        for _, q2 in ipairs(G) do
            if q2.r and q2.r ~= ra and not seen[q2.r] then
                seen[q2.r] = true
                -- AutoAttack v8.63 (Mark, 12-29 03:01: "shadow is stuck on geometry at the edge
                -- on a wall, in the home camp"): from the Abyssea - Tahrongi camp by the Maw
                -- (0, -679) "no way through" -- your piece is small there; 30y around you now
                local S = levels(nav, g, {x = a.x, y = a.y, z = a.z}, zref, 1, 30)
                table.sort(S, function(p, q) return p.off < q.off end)
                local tried = 0
                for _, q in ipairs(S) do
                    if q.r == q2.r and tried < 6 then
                        tried = tried + 1
                        local w = path1(nav, g, {x = q.x, y = q.y, z = q.z}, {x = q2.x, y = q2.y, z = q2.z})
                        if w then
                            table.insert(w, 1, {x = q.x, y = q.y, z = q.z, hop = true})
                            if q2.off > 0 then w[#w + 1] = {x = b.x, y = b.y, z = q2.z} end
                            return w
                        end
                    end
                end
            end
        end
    end
    -- v7.63 (Mark, 12-27: "'//aa nav mapito' didnt use 3d mesh walking in upper
    -- jueno, but tried to walk straight and got stuck"): Mapitoto stands on a piece
    -- of the mesh (the stables, 8y below the street) that isn't joined to yours, and
    -- nothing within 8y of him is on your piece -- "no way through", so AA ran
    -- straight at him. Now: the nearest spot on your piece within 20y of the goal,
    -- the way there on the mesh, then straight on the last bit.
    do
        local L = levels(nav, g, {x = b.x, y = b.y}, zref, 4, 20)
        table.sort(L, function(p, q) return p.off < q.off end)
        local tried = 0
        for _, q in ipairs(L) do
            if q.r == ra and tried < 4 then
                tried = tried + 1
                local w, e = path1(nav, g, a, {x = q.x, y = q.y, z = q.z})
                if w then
                    w[#w + 1] = {x = b.x, y = b.y, z = q.z, near = true}
                    return w
                end
                why = e
            end
        end
    end
    return nil, why or 'no way through'
end
-- v9.43 (Mark, 12-30 23:14: "when there are particularly tricky areas.. can we just have AA monitor
-- as I walk all around, showing what pathways work in that area?" / 23:20 "yes"): walks recorded
-- with aa nav mesh rec were used only where the mesh had no way at all. In places the mesh gets
-- wrong (cactus, plants, small walls it doesn't know), its way is there but bad. Now, where you've
-- walked: the way along your walks (the mesh only to get onto them, within 25y of you, and off at
-- the end, within 15y of the goal) is taken whenever it is no more than 1.5x the mesh's way + 10y.
-- Trips under 15y stay on the mesh. M.prefer_walks = false (nav.prefer_walks = false): off.
local function wlen(a, w)
    local l, px, py = 0, a.x, a.y
    for _, p in ipairs(w) do l = l + math.sqrt((p.x - px) ^ 2 + (p.y - py) ^ 2); px, py = p.x, p.y end
    return l
end
-- v10.05 (Mark, 01-01 15:04: "please start on phase 2"): TRAIL WAYS -- the ground AA / you really walked (nav.lua
-- trails: 3D cells 3y x 3y x 2y high, their average walked point, and the walked links between cells) is a map of
-- its own next to the pnav mesh. A way a -> b: from the walked cell nearest you (within 9y, a clear line to it)
-- along walked links to the walked cell nearest b (within 9y), then on to b. It is taken when the mesh has no way
-- (Upper Jeuno's stairs down to the auction house), or when it is no more than 30% (+10y) longer than the mesh's
-- -- it is ground that was walked, the mesh's is only ground that should be. Cells with stalls cost more (each
-- stall x2, at most x8); legs are straightened only across walked cells. M.trails (nav.lua) gives this zone's
-- trails; M.trail_pref = 1.3
M.trail_pref = 1.3
local function tr_cell(T, x, y, z)
    local cx, cy, cz = math.floor(x / 3), math.floor(y / 3), math.floor((z or 0) / 2)
    for _, dz in ipairs({0, -1, 1}) do
        local k = cx .. ',' .. cy .. ',' .. (cz + dz)
        if T.g[k] then return k end
    end
end
local function tr_near(T, p, R)
    local cx, cy, cz = math.floor(p.x / 3), math.floor(p.y / 3), math.floor((p.z or 0) / 2)
    local best, bd
    for dx = -R, R do
        for dy = -R, R do
            for dz = -1, 1 do
                local k = (cx + dx) .. ',' .. (cy + dy) .. ',' .. (cz + dz)
                local c = T.g[k]
                if c and T.adj[k] then
                    local d = (c.x - p.x) ^ 2 + (c.y - p.y) ^ 2 + ((c.z - (p.z or c.z)) * 2) ^ 2
                    if not bd or d < bd then best, bd = k, d end
                end
            end
        end
    end
    return best, bd and math.sqrt(bd)
end
-- v10.19 (Mark, 01-01 16:28, one-way ground: a dais you can drop off anywhere but only climb by its stairs):
-- "d" links go one way, as walked; the old "e" links (v10.04-v10.18) go both ways
local function tr_adj(T)
    local ne = 0
    for _ in pairs(T.e) do ne = ne + 1; if ne > 200000 then break end end
    for _ in pairs(T.d or {}) do ne = ne + 1; if ne > 400000 then break end end
    if T.adj and T.adj_n == ne then return T.adj end
    local A = {}
    local function add(a, b) A[a] = A[a] or {}; A[a][#A[a] + 1] = b end
    for k in pairs(T.e) do
        local a, b = k:match('^(.-)>(.+)$')
        local ga, gb = a and T.g[a], b and T.g[b]
        if ga and gb then
            local dz = (gb.z or 0) - (ga.z or 0)
            add(a, b); add(b, a)   -- v10.23: both ways, as before v10.19 (which way z runs is not proven yet)
        end
    end
    for k in pairs(T.d or {}) do
        local a, b = k:match('^(.-)>(.+)$')
        if a and T.g[a] and T.g[b] then add(a, b) end
    end
    T.adj, T.adj_n = A, ne
    return A
end
local function trail_way(nav, g, a, b)
    local T = M.trails and M.trails(M.zone_now)
    if not (T and T.g and T.e) then return nil end
    tr_adj(T)
    local s, ds = tr_near(T, a, 3)
    local t, dt = tr_near(T, b, 3)
    if not (s and t) or s == t then return nil end
    local S0, G0 = T.g[s], T.g[t]
    if not clear(nav, g, a, {x = S0.x, y = S0.y, z = S0.z}) then return nil end
    -- A* over the walked links
    local open, keys, cost, parent, closed = {}, {}, {[s] = 0}, {}, {}
    local function push(id, key)
        local j = #open + 1
        while j > 1 do
            local i = math.floor(j / 2)
            if keys[i] <= key then break end
            open[j], keys[j] = open[i], keys[i]
            j = i
        end
        open[j], keys[j] = id, key
    end
    local function pop()
        local n = #open
        local id, last, key = open[1], open[n], keys[n]
        open[n], keys[n] = nil, nil
        if n == 1 then return id end
        local i = 1
        while 2 * i < n do
            local j = i * 2
            if j + 1 < n and keys[j + 1] < keys[j] then j = j + 1 end
            if key <= keys[j] then break end
            open[i], keys[i] = open[j], keys[j]
            i = j
        end
        open[i], keys[i] = last, key
        return id
    end
    local function h(k) local c = T.g[k]; return math.sqrt((c.x - G0.x) ^ 2 + (c.y - G0.y) ^ 2 + (c.z - G0.z) ^ 2) end
    push(s, h(s))
    local found, n = false, 0
    while #open > 0 do
        local k = pop()
        if k == t then found = true; break end
        if not closed[k] then
            closed[k] = true
            n = n + 1
            if n % 200 == 0 then pause() end
            if n > 30000 then break end
            local c = T.g[k]
            for _, j in ipairs(T.adj[k] or {}) do
                if not closed[j] then
                    local cj = T.g[j]
                    local step = math.sqrt((cj.x - c.x) ^ 2 + (cj.y - c.y) ^ 2 + (cj.z - c.z) ^ 2)
                    local bad = T.b[j] or 0
                    local v = cost[k] + step * math.min(8, 2 ^ math.min(bad, 3))
                    if not cost[j] or v < cost[j] then cost[j], parent[j] = v, k; push(j, v + h(j)) end
                end
            end
        end
    end
    if not found then return nil end
    local seq = {}
    local k = t
    while k do table.insert(seq, 1, k); k = parent[k] end
    -- straighten: from each kept cell the farthest (up to 12 on) with every 1.5y of the line on walked cells
    local BL = M.blocks_now and M.blocks_now(M.zone_now)
    local function on_trail(P, Q)
        if BL and seg_near(P, Q, BL) then return false end
        local d = math.sqrt((Q.x - P.x) ^ 2 + (Q.y - P.y) ^ 2)
        local m = math.max(1, math.ceil(d / 1.5))
        for i = 1, m - 1 do
            local f = i / m
            local kk = tr_cell(T, P.x + (Q.x - P.x) * f, P.y + (Q.y - P.y) * f, P.z + (Q.z - P.z) * f)
            if not kk or (T.b[kk] or 0) >= 2 then return false end
        end
        return true
    end
    local out, i = {}, 1
    while i < #seq do
        local j = math.min(#seq, i + 12)
        while j > i + 1 and not on_trail(T.g[seq[i]], T.g[seq[j]]) do j = j - 1 end
        local c = T.g[seq[j]]
        out[#out + 1] = {x = c.x, y = c.y, z = c.z}
        i = j
    end
    table.insert(out, 1, {x = S0.x, y = S0.y, z = S0.z})
    if dt and dt > 1.5 then out[#out + 1] = {x = b.x, y = b.y, z = b.z or G0.z} end
    return out
end
M.trail_way = trail_way
-- v10.24 (Mark, 01-01 16:51-16:56, a little cliff by the Abyssea - Tahrongi camp: "with the direction traveled ...
-- it needs to identify places where we can travel one way but not the other way ... a lot of oneway cliffs are
-- positioned down hills ... knowing where all of the one way locations are will make a seamless nav up the
-- hill"): the one-way spots are the walked links that only ever went one way across 1.2y+ of height (10
-- times down that cliff, never back up it -- the way up went round its east end). Going the other way there
-- is a climb nobody made: a mesh way that does it gives way to the walked trail way (any length up to 3x + 30y)
local function tr_oneway(T)
    local nd = 0
    for _ in pairs(T.d or {}) do nd = nd + 1; if nd > 400000 then break end end
    if T.ow and T.ow_n == nd then return T.ow, T.ow_c end
    local F, c = {}, 0
    for k in pairs(T.d or {}) do
        local a, b = k:match('^(.-)>(.+)$')
        local ga, gb = a and T.g[a], b and T.g[b]
        if ga and gb and not T.d[b .. '>' .. a] and not T.e[a .. '>' .. b] and not T.e[b .. '>' .. a]
           and (gb.z or 0) - (ga.z or 0) >= 1.2 then   -- went down (z grows going down: the Upper Jeuno stables, and
           -- this cliff -- dropped off 10 times, all to the bigger z); a slope only walked up is not one
            local ax, ay = a:match('^(%-?%d+),(%-?%d+)')
            local bx, by = b:match('^(%-?%d+),(%-?%d+)')
            local fk = bx .. ',' .. by .. '>' .. ax .. ',' .. ay   -- the way never walked: b back to a
            if not F[fk] then c = c + 1 end
            F[fk] = {za = ga.z, zb = gb.z}
        end
    end
    T.ow, T.ow_n, T.ow_c = F, nd, c
    return F, c
end
M.tr_oneway = tr_oneway
-- true when the way (from a) climbs a one-way spot the wrong way
local function tr_climbs(a, w)
    local T = M.trails and M.trails(M.zone_now)
    if not (T and T.g and T.d and w and #w > 0) then return false end
    local F, c = tr_oneway(T)
    if c == 0 then return false end
    local last = {}
    local px, py, pz = a.x, a.y, a.z
    for _, q in ipairs(w) do
        local dx, dy = q.x - px, q.y - py
        local n = math.max(1, math.ceil(math.sqrt(dx * dx + dy * dy)))
        for s = 1, n do
            local x, y = px + dx * s / n, py + dy * s / n
            local z = (pz and q.z) and (pz + (q.z - pz) * s / n) or q.z or pz
            local ck = math.floor(x / 3) .. ',' .. math.floor(y / 3)
            if ck ~= last[1] then
                for i = 1, #last do
                    local f = F[last[i] .. '>' .. ck]
                    if f and (not z or math.abs(z - f.zb) <= 3 or math.abs(z - f.za) <= 3) then
                        M.oneway_hits = (M.oneway_hits or 0) + 1
                        return true
                    end
                end
                table.insert(last, 1, ck)
                if #last > 3 then last[4] = nil end
            end
        end
        px, py, pz = q.x, q.y, q.z or pz
    end
    return false
end
M.tr_climbs = tr_climbs

local function path(nav, g, a, b)
    local w, e = path0(nav, g, a, b)
    do   -- v10.05: the walked trails -- no mesh way, or the walked way not much longer: that one
        local tw = M.trails and trail_way(nav, g, a, b)
        if tw and #tw > 0 then
            local lt = wlen(a, tw)
            local climbs = w and tr_climbs(a, w)   -- v10.24: the mesh way goes up a one-way spot
            if not w or lt <= wlen(a, w) * (M.trail_pref or 1.3) + 10 or climbs and lt <= wlen(a, w) * 3 + 30 then
                M.trails_used = (M.trails_used or 0) + 1
                M.last_trail = os.clock()
                return tw
            end
        end
    end
    if w and M.links and M.prefer_walks ~= false then
        local lm = wlen(a, w)
        if lm >= 15 then
            local ww = walks(nav, g, a, b, 25)   -- sliced: no pcall
            if ww and #ww > 0 then
                local lw = wlen(a, ww)
                if lw <= lm * 1.5 + 10 then M.walks_used = (M.walks_used or 0) + 1; return ww end
            end
        end
    end
    return w, e
end
M.path_in = path

-- a way from a (you, with z) to b: list of points after a, or nil, why
function M.detour(zone, a, b, done, sleep)
    return M.with(zone, function(nav, g) M.zone_now = zone; return path(nav, g, a, b) end, done, sleep)
end

-- fill in a recorded route: wherever the straight line between two points
-- crosses a wall / gap, the mesh way between them goes in. uses (doors /
-- NPCs by point index) are moved along, and the legs next to them are left
-- alone (a door isn't on the mesh). Gives {pts, uses, added}.
function M.dense(zone, pts, z0, uses, done, sleep, pull)
    uses = uses or {}
    return M.with(zone, function(nav, g)
        if pull then return M.pull_in(nav, g, pts, z0, uses) end   -- v9.34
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
-- v9.34 (Mark, 12-30 18:08: "once it does find its way around and it knows all the points that it
-- did walk, it shouldn't copy that exact walk path because it may be back and forth and very
-- jaggedy ... Next time it should try a smoother pathway that still gets the character where it
-- needs to go"): a walked / recorded way made smooth -- loops and back-and-forth taken out (a point
-- you come back to within 3y: what lay between goes), then each point goes straight on to the
-- farthest one after it that the mesh shows is clear with 1y of floor either side (M.clearance).
-- Points with a click (doors, ???) and the one after stay, so does the first and the last. Where
-- the mesh has no floor (off it), the points stay as walked.
function M.pull_in(nav, g, pts, z0, uses)
    uses = uses or {}
    local n = #pts
    if n < 3 then return {pts = pts, uses = uses, added = 0, pulled = 0} end
    -- 1. loops out (not across a click)
    local a, au = {}, {}
    for k = 1, n do
        local p = pts[k]
        local cut
        if not uses[k] then
            for j = 1, #a - 2 do
                if (a[j].x - p.x) ^ 2 + (a[j].y - p.y) ^ 2 <= 9 then
                    local ok = true
                    for q = j, #a do if au[q] then ok = false; break end end
                    if ok then cut = j; break end
                end
            end
        end
        if cut then for q = #a, cut + 1, -1 do a[q] = nil end
        else a[#a + 1] = p end
        if uses[k] then au[#a] = uses[k] end
        pause()
    end
    -- 2. heights on the mesh
    local zs, z = {}, tonumber(z0) or 0
    for k, p in ipairs(a) do
        local _, zz = floor_at(nav, g, p.x, p.y, z)
        zs[k] = zz
        z = zz or z
    end
    -- 3. straight on to the farthest clear point
    local out, nu = {a[1]}, {}
    if au[1] then nu[1] = au[1] end
    local i = 1
    while i < #a do
        local lim = #a
        for k = i + 1, #a do if au[k] or au[k - 1] or not zs[k] then lim = k; break end end
        local j = math.min(lim, i + 24)
        if zs[i] then
            while j > i + 1 do
                local A = {x = a[i].x, y = a[i].y, z = zs[i]}
                local B = {x = a[j].x, y = a[j].y, z = zs[j]}
                if zs[j] and wide(nav, g, A, B) then break end
                j = j - 1
            end
        else
            j = i + 1
        end
        out[#out + 1] = a[j]
        if au[j] then nu[#out] = au[j] end
        i = j
        pause()
    end
    return {pts = out, uses = nu, added = 0, pulled = n - #out}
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
-- v7.69 (Mark, 12-27: "for '//aa update force' we need to validate all files, and
-- make sure all are downloaded including meshes"): mesh/index.txt on GitHub lists
-- every mesh file and the reader with its size. After every load (so after aa
-- update and aa update force) AA compares them with the files here and downloads
-- the ones missing or a different size (one a second, not while you fight or
-- zone). aa nav mesh check runs it now. No index (older GitHub): get_all.
local function fsize(p)
    local fh = io.open(p, 'rb')
    if not fh then return nil end
    local n = fh:seek('end')
    fh:close()
    return n
end
function M.validate(say, quiet)
    if not aa_http_get then return say('mesh: no web access to check the meshes (aa_party.lua).') end
    if M.getting then return say('mesh: already downloading meshes.') end
    local idx, e = aa_http_get(base_url() .. 'mesh/index.txt')
    if not idx then
        if not quiet then say('mesh: no mesh index on GitHub (' .. tostring(e) .. ') -- fetching the missing ones instead.') end
        return M.get_all(say)
    end
    local todo, total = {}, 0
    for rel, size in idx:gmatch('([%w_%./%-]+)%s+(%d+)') do
        total = total + 1
        if fsize(AAM .. rel) ~= tonumber(size) then todo[#todo + 1] = {rel = rel, size = tonumber(size)} end
    end
    if #todo == 0 then
        if not quiet then say(string.format('mesh: all %d mesh files are here and match GitHub.', total)) end
        return
    end
    M.getting = true
    mkdirs()
    say(string.format('mesh: %d of %d mesh files missing or not the GitHub copy -- downloading them (one a second; nav works meanwhile).', #todo, total))
    local got, bad = 0, 0
    for i, f in ipairs(todo) do
        while true do   -- not while you fight or zone
            local pl = windower.ffxi.get_player()
            local inf = windower.ffxi.get_info()
            if pl and pl.status ~= 1 and inf and (inf.zone or 0) > 0 then break end
            coroutine.sleep(3)
        end
        local body, why = aa_http_get(base_url() .. 'mesh/' .. f.rel)
        if body and #body == f.size and save(AAM .. f.rel, body) then
            got = got + 1
            local z = tonumber(f.rel:match('^data/(%d+)%.pnav$'))
            if z then M.none[z] = nil; M.err[z] = nil; M.file(z); files[z] = AAM .. f.rel end
        else
            bad = bad + 1
            if bad <= 3 then say(string.format('mesh: %s did not download (%s).', f.rel, tostring(why or (body and (#body .. ' bytes, expected ' .. f.size)) or '?'))) end
        end
        if i % 25 == 0 then say(string.format('mesh: %d of %d done (%d failed).', i, #todo, bad)) end
        coroutine.sleep(1)
    end
    M.getting = nil
    say(string.format('mesh: done -- %d downloaded, %d failed.%s', got, bad, bad > 0 and ' aa nav mesh check tries again.' or ''))
end
return M
