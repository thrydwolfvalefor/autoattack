-- ===========================================================================
-- nav_mesh.lua -- v7.02: aa nav / aa farm walk with PlayerNav's walk meshes
-- (Mark, 12-27: "I am more interested in utilizing the 3d meshes and
-- navigation knowledge directly into AA somehow, while keeping memory low").
--
-- The meshes (addons/PlayerNav/data/<zone name> - <id>.pnav, baked by
-- PlayerNavManager) and the mesh reader / A* (addons/PlayerNav/modules/
-- pnav.lua) are used where they are -- nothing is copied into AA yet.
-- A mesh is loaded only for one job (fill in a route, find a way round
-- something you're stuck on), then dropped: 3-12 MB for well under a
-- second, nothing kept. Loaded by nav.lua only when it needs it.
-- ===========================================================================
local M = {}
local PN = windower.addon_path .. '../PlayerNav/'
local noop = function() end
local files = nil
M.last = nil   -- what the last job did (aa nav mesh shows it)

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

-- load the reader + this zone's mesh, run fn(nav, g), drop both.
-- No yields in here (it runs inside pcall).
function M.with(zone, fn)
    local path = M.file(zone)
    if not path then return nil, 'no PlayerNav mesh for zone ' .. tostring(zone) end
    local t0 = os.clock()
    local c0 = collectgarbage('count')
    local ok, res, res2 = pcall(function()
        local f, e = loadfile(PN .. 'modules/pnav.lua')
        if not f then error('PlayerNav pnav.lua: ' .. tostring(e), 0) end
        local nav = f()
        local g = nav.load(path, noop)
        if not g then error('could not read ' .. path, 0) end
        local r1, r2 = fn(nav, g)
        if nav.clear_cache then nav.clear_cache() end
        return r1, r2
    end)
    local peak = collectgarbage('count') - c0
    collectgarbage('collect')
    M.last = {ms = math.floor((os.clock() - t0) * 1000 + 0.5), kb = math.floor(peak), ok = ok,
              left = math.floor(collectgarbage('count') - c0)}
    if not ok then return nil, tostring(res) end
    return res, res2
end

-- the floor (poly, height) under x,y nearest to height z
local function floor_at(nav, g, x, y, z)
    local h = nav.probe(g, {x = x, y = y, z = z}, noop)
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
        local h = nav.probe(g, {x = x, y = y, z = z}, noop)
        if not h.id then return false end
        z = h.z
    end
    return true, z
end
M.clear_line = clear
-- mesh path a -> b (both {x, y, z}; b.z may be a guess): points after a,
-- ending at b, smoothed to as few straight legs as the mesh allows.
local function path(nav, g, a, b)
    local s = nav.start(g, a, noop)
    local sp = s.id or s.nearest
    local gp, gz = floor_at(nav, g, b.x, b.y, b.z or a.z)
    if not sp or not gp then return nil, 'off the mesh' end
    local gh = nav.probe(g, {x = b.x, y = b.y, z = gz}, noop)
    local ps, pg = sp, gp
    if s.id and gh.id and nav.pair then
        local x1, x2 = nav.pair(g, s, gh, noop)
        if x1 then ps, pg = x1, x2 end
    end
    local route = nav.plan(g, ps, pg, {x = b.x, y = b.y, z = gz}, noop)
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
    return out
end
M.path_in = path

-- a way from a (you, with z) to b: list of points after a, or nil, why
function M.detour(zone, a, b)
    return M.with(zone, function(nav, g) return path(nav, g, a, b) end)
end

-- fill in a recorded route: wherever the straight line between two points
-- crosses a wall / gap, the mesh way between them goes in. uses (doors /
-- NPCs by point index) are moved along, and the legs next to them are left
-- alone (a door isn't on the mesh). Returns new pts, new uses, points added.
function M.dense(zone, pts, z0, uses)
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
    end)
end
return M
