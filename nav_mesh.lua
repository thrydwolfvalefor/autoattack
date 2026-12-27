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
local M = {}
local PN = windower.addon_path .. '../PlayerNav/'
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
        local list = windower.get_dir and windower.get_dir(PN .. 'data/')
        for _, n in pairs(type(list) == 'table' and list or {}) do
            n = tostring(n)
            local id = n:match(' %- (%d+)%.pnav$') or n:match('^(%d+)%.pnav$')
            if id then files[tonumber(id)] = PN .. 'data/' .. n end
        end
    end
    return files[tonumber(zone) or -1]
end
function M.has(zone) return M.file(zone) ~= nil end
function M.kept() return C and C.zone, C and C.kb end

function M.drop()
    if not C then return end
    if C.nav and C.nav.clear_cache then pcall(C.nav.clear_cache) end
    C = nil
    collectgarbage('collect')
end
-- call often: drops the mesh 60 s after its last use / in another zone
function M.tick(zone)
    if C and (C.zone ~= zone or os.clock() - C.t > M.keep) then M.drop() end
end

local function get(zone)
    if C and C.zone == zone then C.t = os.clock(); return C.nav, C.g end
    M.drop()
    local path = M.file(zone)
    if not path then error('no PlayerNav mesh for zone ' .. tostring(zone), 0) end
    local c0 = collectgarbage('count')
    local f, e = loadfile(PN .. 'modules/pnav.lua')
    if not f then error('PlayerNav pnav.lua: ' .. tostring(e), 0) end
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
        local e = 'no PlayerNav mesh for zone ' .. tostring(zone)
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
    -- v7.12 (Mark, 12-27: "can we make the Mesh walking a little less straight
    -- edges, and make them more natural that a player would walk?"): round
    -- every bend -- a short curve (v7.15: up to 1.25y each side of the corner, 3
    -- points) where the mesh is clear for it; a tight spot keeps its corner
    local pts = {raw[1]}
    for k = 1, #out do pts[#pts + 1] = out[k] end
    local sm = {}
    for k = 2, #pts do
        local P = pts[k]
        local A, B = pts[k - 1], pts[k + 1]
        local done = false
        if B then
            local la = math.sqrt((A.x - P.x) ^ 2 + (A.y - P.y) ^ 2)
            local lb = math.sqrt((B.x - P.x) ^ 2 + (B.y - P.y) ^ 2)
            local cut = math.min(1.25, 0.3 * la, 0.3 * lb)   -- v7.15: just a little (was 3.5)
            if cut > 0.5 then
                local z = P.z
                local a = {x = P.x + (A.x - P.x) * cut / la, y = P.y + (A.y - P.y) * cut / la, z = z}
                local b = {x = P.x + (B.x - P.x) * cut / lb, y = P.y + (B.y - P.y) * cut / lb, z = z}
                local c = {x = 0.25 * a.x + 0.5 * P.x + 0.25 * b.x, y = 0.25 * a.y + 0.5 * P.y + 0.25 * b.y, z = z}
                -- the curve a -> b bending toward the corner (quadratic Bezier at 1/4, 1/2, 3/4)
                local q1 = {x = 0.5625 * a.x + 0.375 * P.x + 0.0625 * b.x, y = 0.5625 * a.y + 0.375 * P.y + 0.0625 * b.y, z = z}
                local q2 = {x = 0.0625 * a.x + 0.375 * P.x + 0.5625 * b.x, y = 0.0625 * a.y + 0.375 * P.y + 0.5625 * b.y, z = z}
                if clear(nav, g, a, q1) and clear(nav, g, q1, c) and clear(nav, g, c, q2) and clear(nav, g, q2, b) then
                    sm[#sm + 1] = a; sm[#sm + 1] = q1; sm[#sm + 1] = c; sm[#sm + 1] = q2; sm[#sm + 1] = b
                    done = true
                end
            end
        end
        if not done then sm[#sm + 1] = P end
    end
    return sm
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
return M
