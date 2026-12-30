--[[
    nav.lua -- AutoAttack travel: aa nav (v5.06; v5.07 NPCs + unreachable zones listed, v5.08 lands closest to the way on, v5.09 walks you to a close warp, v5.10 warps inside your own zone toward the way on, v5.11 zone-moving NPCs, v5.12 trips with legs + finding NPCs, v5.13 warps not loaded yet after zoning, v5.14 checked NPC targeting, v5.15 more ways to target + updates on your own screen, v5.16 walking legs keep the goal, v5.17 hovered line highlighted, v5.18 NPCs found by what they are, v5.19 aa stop stops nav + your own /p line opens the list, v5.20 list pages, v5.21 [X] close, v5.22 learns routes you use by hand + Mog House, v5.23 ways out of Mog Garden, v5.24 Mog Garden always out to Eastern Adoulin, v5.25 stronger row highlight, v5.30 Escha / Abyssea entrances reached by ring or warp first (v5.60: + Undulating Confluences), v5.31 in-zone warp to the NPC (Eschan Portal #8 for Emporox) + craft-style rows + aa stop stops it all, v5.32 Walk of Echoes via Xarcabard [S] + Kupofried's medallion, Warp Ring / Warp home from a zone with no warp, v5.33 Mog Garden ways + nav.via preference, ring cooldowns, warp spots AA has seen, v5.34 walks around things in the way + learns the path, v5.35 Mog Garden: out by the Mog Dinghy / Green Thumb Moogle, never warped out, v5.36 Shadowhammer into Mog Garden via Eastern Adoulin, v5.37 Mog Garden always through Eastern Adoulin: in by Cunegonde, out by the Green Thumb Moogle, v5.38 or the Mog Dinghy's Eastern Adoulin choice, v5.39 the walk from where a Survival Guide lands counts too, v5.40 [X] close is a button that lights up, v5.41 Warp Ring / Instant Warp / Warp never on top when this zone has a Home Point or Survival Guide, v5.42 also with a nav.via way, v5.43 side-step off the Eastern Adoulin Mog House / Mog Garden spawn, v5.44 Warp Ring before Instant Warp, Walk of Echoes out by the conflux first, v5.45 aa buy for the Curio Vendor / Green Thumb Moogles, v5.46 in your Mog House: out the door first, v5.62 into it by the Elevator Button & co., v5.63 numbered warps by name ("kamihr drifts #4"), v5.64 nav.via per place + landing warp ("Western Adoulin #1"), v5.49 aa trade: seals / crests to Shami, Rem's Tales to Monisette, Shemo exchanges, v5.50 aa trade seals / crests both trade every seal and crest, v5.51 no 255 cap for Rem's Tales, v5.54 aa buy: several matches open a list to click, words match by their start, shop slots read right, v5.55 aa trade clicks through Shami's / Monisette's talk itself, v5.61 aa buy: Asrahd's Imperial Standing items)

    Loaded by autoattack.lua. Finds the fastest way to a zone (or a place in
    a zone, like an Auction House) from where you stand, shows the choices in
    a clickable list, and does the warp for you: it talks to the Home Point /
    Survival Guide / Waypoint / ... itself and answers its menu with packets,
    so the menu never shows.

        //aa nav tar          list every zone / place with "tar" in its name
        //aa nav 2            go with line 2 of the list (or left-click it)
        //aa nav p2           line 2 for the whole party (or right-click it)
        //aa nav party <text> every AA in the party goes to <text>, each its own fastest way
        /p aa nav <text>      the same, from party chat (friends only)
        //aa nav close        close the list (cancel stops a warp / a walk)
        //aa nav unlocks      what AA knows about this character's unlocks
        //aa nav pos <x> <y>  move the list

    Ways it knows: Home Points, Survival Guides (gil first, tabs only when
    you are short on gil), Adoulin Waypoints, Proto-Waypoints (listed last),
    Unity Concord, Escha / Reisenjima portals, Abyssea, Runic Portals,
    Campaign Arbiters, Voidwatch, plus Warp Ring, Dim. Rings, Tavnazian Ring,
    Instant Warp and your own Warp / Teleport / Recall spells. Rings go on the
    RIGHT ring (ring2) like aa warp, and your ring goes back after the warp.

    Order: fastest first -- walk to the warp, menu and zoning time, plus a
    rough walk for every zone you still have to cross. Cost does not count.
    If the warp is too far away, the list says how far; walk there and AA
    warps when you are within reach (aa nav cancel stops that).

    Unlocks: which warps a character has is server data that only shows up
    in the warp menu. The first time you touch any Home Point (by hand or by
    aa nav) AA reads every Home Point unlock at once, the same for Survival
    Guides, Waypoints and the rest, and keeps them in data/nav_<name>.lua.
    Until then every warp counts as unlocked; a locked one is cancelled
    cleanly and remembered.

    Warp data: nav_maps.lua (from SuperWarp by Akaden, BSD licence -- see
    that file). Zone connections: nav_zones.lua.
]]

local packets = require('packets')
require('tables'); require('sets'); require('lists'); require('strings'); require('functions')
local texts = require('texts')
local res = require('resources')

local N = {maps = {}, params = {}, locked = {}, learned = {}, home = nil,
           cur = nil, pending = nil, armed = nil, rows = nil, gui = nil, gui_lines = {},
           char = nil, gen = 0}
AA_NAV = N

-- ---------------------------------------------------------------------------
-- settings (aa_config.lua: nav = {...})
-- ---------------------------------------------------------------------------
local D = {
    enabled       = true,
    max_rows      = 14,     -- lines in the list
    device_range  = 6,      -- yalms: close enough to talk to a warp
    arm_timeout   = 120,    -- s AA waits for you to walk to a warp before giving up
    walk_range    = 50,     -- yalms: a warp NPC this close (and farther than device_range) -- AA walks you to it
    seek_range    = 40,     -- v5.12: yalms: an NPC you look for gets the cursor once it is this close
    seek_timeout  = 600,    -- v5.12: s AA keeps telling you the way to an NPC
    seek_every    = 5,      -- v5.15: s between "it is Ny <dir> of you" updates
    run_speed     = 5,      -- yalms/s when your speed can't be read
    zone_seconds  = 10,     -- s of zoning per warp to another zone
    hop_seconds   = 90,     -- s guessed for walking through one zone
    update_every  = 5,      -- v6.20: s between progress lines to whoever sent the nav (0 = off)
    follow_mirror = true,   -- v6.30: aa follow -- followers click / answer menus / sneak / mount like the player they follow
    max_hops      = 3,      -- zones away AA looks for a warp when the zone itself has none
    use_tabs      = false,  -- Survival Guides: tabs first (false = gil first, tabs only when short)
    hide_locked   = false,  -- true = locked warps aren't listed at all
    proto_last    = true,   -- Proto-Waypoints always at the bottom
    -- v6.83 (Mark, 12-26: "unity warp 135 to behemoth dominion is closer, so
    -- please prefer it"): ['<zone>'] = '<warp kind>' -- the way whose last warp
    -- into that zone is this kind goes first (homepoints, survivalguides,
    -- waypoints, unity, escha, abyssea ...). nav.prefer_warp in aa_config.lua
    -- adds / changes entries; '' turns one off.
    prefer_warp   = {["Behemoth's Dominion"] = 'unity'},
    zone_settle   = 3,      -- v6.85: s to wait after a zone has loaded before the next warp of a trip
    farm_reach    = 30,     -- v6.92: aa farm <route> leaves the route for whitelisted mobs up to this far from it
    farm_move     = 'melee',-- v6.97: move_to_target while aa farm <route> runs (melee = run in and hit it)
    mesh          = true,   -- v7.02: use PlayerNav's walk meshes (addons/PlayerNav/data) for routes / getting unstuck
    walk_to       = true,   -- v7.08: aa nav walks you from the landing to the NPC / NM / next zone line (false: AA points the way)
    path_ahead    = 0,      -- v7.15 / v7.17: yalms mesh walkers steer ahead along the way (0 = at the next corner)
    redproc       = true,   -- v7.42: red proc Abyssea NMs that drop key items (aa redproc)
    redproc_trusts = true,  -- v7.43: in Abyssea call only Trusts that do no damage (true: Monberaux, Apururu (UC), Cornelia ...; or your own list; false: your usual group)
    drops_min_kills = 25,   -- v7.53: a tracked drop rate (ffxidb) counts from this many tracked kills; fewer: the server's grade, the rate shown beside it
    drops_gap     = 4,      -- v7.47: aa drops crawl: seconds between ffxidb pages
    farm_nm_window = 3600,  -- v7.68: s an NM can't pop again after a kill, until AA has seen a shorter one (aa farm <NM>)
    farm_ph_slot  = true,   -- v7.38: an NM's placeholders that are never up together = one placeholder that pops at either spot: wait where both spots are in sight
    farm_learn_ph = false,  -- v7.37: a mob standing on an NM's spawn spot is NOT added as a placeholder (true: it is, as before)
    farm_keep_mesh = true,  -- v7.35: the PlayerNav mesh stays loaded while aa farm runs (no reload every few minutes); dropped if AA grows
    farm_mesh_first = true, -- v7.31: aa farm: a mob behind walls isn't targeted till the farm has walked the mesh way to an open line to it
    farm_timed    = 3,      -- v7.20: timed pops (seen dying and spawning) per mob before aa farm trusts its respawn time and waits
    npc_learn     = true,   -- v7.61: NPCs and objects near you are checked against the NPC list; new / moved ones are saved in data/npcs (false: no)
    mob_learn     = 'always', -- v7.23 / v7.24 / v7.25: learn mobs into the mob list -- 'always', 'farm' (only while aa farm runs), or false
    sync_dir      = [[C:\Users\thryd\OneDrive\Games\FFXI\mob data sync]],   -- v7.25: every PC's learning goes here too (shared, merged at release)
    stealth_stop_level = 'auto', -- v7.25 / v7.33: no Sneak / Invisible and a mob above what you can fight on the way: aa nav / farm trips stop (unless "force"). 'auto' = by master level (below), or a level (120 = stop at 120+)
    stealth_fight_ml30 = 119, -- v7.33: master level 30-50: fights through mobs up to this level
    stealth_fight_ml0  = 115, -- v7.33: master level below 30: up to this level (below 99: up to your level)
    stealth       = true,   -- v7.24: aa nav / aa farm trips use Sneak / Invisible past mobs that would aggro (false: never)
    stealth_ahead = 15,     -- v7.26: Sneak / Invisible go on when a mob that would aggro is this far along the way ...
    stealth_radius = 22,    -- v7.26: ... and within this of it (spots / roam in the mob list, or the mob itself)
    stealth_gap   = 'auto', -- v7.24: a mob this many levels (or more) under yours doesn't aggro (too weak); v8.07 'auto': 20 at lv 90+, 15 at 70+, else 10
    true_avoid    = true,   -- v8.09: an AA walk goes around a true-sight / true-sound mob that would aggro you (false: never)
    true_avoid_radius = 16, -- v8.09: ... kept this far from it
    pots_keep     = 72,     -- v8.07: at a Curio Vendor Moogle before a trip / farm, Prism Powder + Silent Oil topped up to this (0 = off); v8.09: 36; v9.06 (Mark, 12-29: "since I ran out of pots this run, lets up the TOP OFF purchase to 72 (6 stacks)"): 72
    pots_low      = 12,     -- v8.09: fewer than this (or Instant Warp under nav.warp_scrolls): the Voidwalker farm stops by a Curio Vendor Moogle before it leaves for the next zone
    restock_trip  = true,   -- v8.09: false: never that side trip
    stock_up      = true,   -- v8.10: leaving a town for the field (aa nav / aa farm): top up the list below first (false: never)
    reraise_keep  = 1,      -- v8.10: Instant Reraise III (Asrahd, Aht Urhgan Whitegate); v8.11: Rare / Ex -- 1
    food_keep     = 36,     -- v8.10: Red Curry Bun (Curio Vendor Moogle)
    trusts_first  = true,   -- v7.10: in a zone where Trusts can be called, call them before AA walks you on / farms
    menu_seconds  = {homepoints = 5, survivalguides = 6, waypoints = 5, protowaypoints = 6,
                     unity = 7, escha = 5, abyssea = 6, portals = 6, campaign = 7, voidwatch = 7},
    ring_seconds  = 4,      -- s from /item to the warp (after party.warp_ring_delay)
    gui           = {x = 420, y = 240, font = 'Consolas', size = 10},
    -- v5.33: the way you like into a place, per character: ['<destination>'] =
    -- {<character> = '<zone you go through>', default = ...}. Those ways are
    -- listed and used first; the rest still show in the list.
    -- v5.37: '<zone>' or '<zone> / <NPC>'; with a preference only that way (and
    -- warps that land you somewhere first) is used, the other ways in are left out
    via           = {['Mog Garden'] = {default = 'Eastern Adoulin / Cunegonde'},
                     -- v5.64: '<zone> #<n>' = land on that warp there (Western Adoulin
                     -- Home Point #1, by the Auction House), then the Waypoint
                     ['Kamihr Drifts #4'] = {default = 'Western Adoulin #1'}},
    -- v5.37: leaving Mog Garden: always this way out (Green Thumb Moogle ->
    -- Eastern Adoulin); '' / false = the fastest of all its ways out (Mog Dinghy too)
    garden_exit   = 'Eastern Adoulin',
    -- v5.55: aa trade: AA presses Enter through Shami's / Monisette's talk after
    -- each trade (their words still show, so AA still reads the counts); false = you click
    trade_auto_talk = true,
    -- v6.42: aa nav rides your mount (party.mount, Raptor) where the zone allows
    -- it, for walks of mount_min yalms or more; off it again before a click / warp
    mount         = true,
    mount_min     = 40,
    -- v6.43: characters without Adoulin (Mark, 12-22: "my mules ... don't have
    -- eastern adouline, so their access to mog garden is typically done through
    -- Dinghey, not mog house nor adoulin"): names, or Lua patterns on the name
    -- ('vfi?$' = every name ending in vf / vfi). For them Mog Garden is reached
    -- only by a port's Mog Dinghy, and left by the Mog Dinghy to a port.
    no_adoulin    = {'vfi?$'},
}
local function opt(k)
    local c = AA_CFG and AA_CFG.nav
    local v = nil
    if type(c) == 'table' then v = c[k] end
    if v == nil then return D[k] end
    if type(v) == 'table' and type(D[k]) == 'table' then
        return setmetatable(v, {__index = D[k]})
    end
    return v
end

-- v6.43: this character has no Adoulin (nav.no_adoulin: a name or a pattern)
function N.no_adoulin()
    local list = opt('no_adoulin')
    if type(list) == 'string' then list = {list} end
    if type(list) ~= 'table' then return false end
    local p = windower.ffxi.get_player()
    local nm = p and p.name or ''
    if nm == '' then return false end
    for _, pat in ipairs(list) do
        if type(pat) == 'string' and pat ~= '' then
            if nm:lower() == pat:lower() then return true end
            local ok, hit = pcall(string.find, nm, pat)
            if ok and hit then return true end
        end
    end
    return false
end
local function say(msg) if info_msg then info_msg('NAV: ' .. msg) else windower.add_to_chat(207, '[AA] NAV: ' .. msg) end end
local function dbg(msg) if aa_dbg then aa_dbg('NAV: ' .. msg) end end
local function send(str) if aa_send then aa_send(str) else windower.send_command(str) end end
local function me() return windower.ffxi.get_player() end
local function my_name() local p = me(); return p and p.name or '' end
local function zone_id() local i = windower.ffxi.get_info(); return i and i.zone or 0 end

-- ---------------------------------------------------------------------------
-- warp maps (nav_maps.lua) -- SuperWarp's map tables, run in their own environment
-- ---------------------------------------------------------------------------
local MAPS = {
    {key = 'homepoints',     tag = 'HP',  label = 'Home Point'},
    {key = 'survivalguides', tag = 'SG',  label = 'Survival Guide'},
    {key = 'waypoints',      tag = 'WP',  label = 'Waypoint'},
    {key = 'protowaypoints', tag = 'PWP', label = 'Proto-Waypoint'},
    {key = 'unity',          tag = 'UN',  label = 'Unity'},
    {key = 'escha',          tag = 'ESC', label = 'Escha'},
    {key = 'abyssea',        tag = 'ABY', label = 'Abyssea'},
    {key = 'portals',        tag = 'RP',  label = 'Runic Portal'},
    {key = 'campaign',       tag = 'CA',  label = 'Campaign'},
    {key = 'voidwatch',      tag = 'VW',  label = 'Voidwatch'},
}
local MAPINFO = {}
for _, m in ipairs(MAPS) do MAPINFO[m.key] = m end

-- what the map code gets as "settings" (SuperWarp's names)
local SW = {simulated_response_time = 0, simulated_response_variation = 0,
            enable_same_zone_teleport = true, use_tabs_at_survival_guides = false, debug = false}
local ENV = setmetatable({
    packets = packets,
    settings = SW,
    has_bit = function(data, x) return data:unpack('q', math.floor(x / 8) + 1, x % 8 + 1) end,
    wiggle_value = function(v, var) return math.max(0, v + (math.random() * 2 * var - var)) end,
    log = function(msg) say(tostring(msg)) end,
    debug = function(msg) dbg(tostring(msg)) end,
    aa_unlocked = function(map, place) return N.unlocked_for_me and N.unlocked_for_me(map, place) end,   -- v8.60
}, {__index = _G})

local function load_maps()
    local chunk, err = loadfile(windower.addon_path .. 'nav_maps.lua')
    if not chunk then return false, err end
    local ok, src = pcall(chunk)
    if not ok or type(src) ~= 'table' then return false, tostring(src) end
    for _, m in ipairs(MAPS) do
        local fn = src[m.key]
        if type(fn) == 'function' then
            setfenv(fn, ENV)
            local ok2, map = pcall(fn)
            if ok2 and type(map) == 'table' and type(map.warpdata) == 'table' then
                for _, zd in pairs(map.warpdata) do
                    if type(zd) == 'table' and not zd.index and not zd.shortcut then
                        for k, d in pairs(zd) do if type(d) == 'table' then d.key = k end end
                    end
                end
                N.maps[m.key] = map
            else
                say('warp data "' .. m.key .. '" did not load: ' .. tostring(map))
            end
        end
    end
    return true
end

-- ---------------------------------------------------------------------------
-- zones
-- ---------------------------------------------------------------------------
local ZID, ZLIST = {}, {}
for id, z in pairs(res.zones) do
    if type(z) == 'table' and type(z.en) == 'string' and z.en ~= '' and z.en:lower() ~= 'unknown' then
        ZID[z.en:lower()] = id
        ZLIST[#ZLIST + 1] = {id = id, name = z.en}
    end
end
table.sort(ZLIST, function(a, b) return a.name < b.name end)
local function zname(id) local z = id and res.zones[id]; return z and z.en or ('zone ' .. tostring(id)) end

local ADJ, DOORS, SPOTS = {}, {}, {}
do
    local chunk = loadfile(windower.addon_path .. 'nav_zones.lua')
    local ok, t = pcall(chunk or function() return {} end)
    if ok and type(t) == 'table' then
        ADJ = t.links or t
        DOORS = t.doors or {}
        SPOTS = t.spots or {}   -- v5.12: [zone] = {{map, x, y}} warp NPCs the warp data has no spot for
        N.DOORS2 = t.doors2 or {}   -- v7.77: second (third...) zone lines between two zones
        N.DOORROT = t.doorrot or {}   -- v7.87: which way the zone line is from its arrival spot
    end
end
-- v7.76 (Mark, 12-28: "it took me to Souramouge Champaign, outside the 2nd
-- entrance to Garliage Citadel, and then it tried to use the warp ring?"):
-- (1) nav_zones keeps ONE door per pair of zones (Sauromugue -> Garlaige: the
-- G-11 one; the J-10 one was missing). A zone line you walk through is learned
-- ("doors:<a>><b>" = "x,y;x,y", where you stood just before, and where you came
-- out as the way back) and every trip uses the door nearest to you.
-- (2) A warp named for a zone can land OUTSIDE it (Voidwatch "Garlaige
-- Citadel" -> Sauromugue Champaign J-10): learned as "landz:<warp>:<zone>" =
-- "<zone it landed in>,x,y" and planned as that, plus the walk in -- AA had
-- thought it was already there and warped back out to try again.
N.door_base = {}
function N.door_list(a, b)
    local k = tostring(a) .. '>' .. tostring(b)
    local out = {}
    local base = N.door_base[k] or DOORS[k]
    if base then out[#out + 1] = base end
    for _, L in ipairs({N.DOORS2 and N.DOORS2[k], N.learned and N.learned['doors:' .. k]}) do   -- v7.77: + shipped
        if type(L) == 'string' then
            for x, y in L:gmatch('(%-?[%d.]+),(%-?[%d.]+)') do out[#out + 1] = {tonumber(x), tonumber(y)} end
        end
    end
    return out
end
function N.door_near(a, b, x, y)
    local best, bd
    for _, d in ipairs(N.door_list(a, b)) do
        local dd = (x and y) and math.sqrt((d[1] - x) ^ 2 + (d[2] - y) ^ 2) or 0
        if not bd or dd < bd then best, bd = d, dd end
    end
    return best
end
function N.door_learn(a, b, x, y)
    if not (N.learned and x and y) then return end
    local k = tostring(a) .. '>' .. tostring(b)
    for _, d in ipairs(N.door_list(a, b)) do
        if math.sqrt((d[1] - x) ^ 2 + (d[2] - y) ^ 2) < 40 then return end   -- known
    end
    local L = N.learned['doors:' .. k]
    L = (type(L) == 'string' and L ~= '') and (L .. ';') or ''
    N.learned['doors:' .. k] = L .. string.format('%d,%d', math.floor(x + 0.5), math.floor(y + 0.5))
    if N.save_learned then pcall(N.save_learned) end   -- v7.82: save_learned is defined further down (was a nil global)
    dbg(string.format('learned: another way from %s into %s at (%d, %d)', zname(a), zname(b), math.floor(x + 0.5), math.floor(y + 0.5)))
end
-- v7.87: at a zone line's arrival spot (within 15y): the way to the zone line
-- (behind the way you face when you arrive there)
function N.door_back(z, x, y)
    local best, bd
    local pre = tostring(z) .. '>'
    for k, v in pairs(N.DOORROT or {}) do
        if k:sub(1, #pre) == pre then
            for dx, dy, r in v:gmatch('(%-?%d+),(%-?%d+),(%d+)') do
                local d = math.sqrt((tonumber(dx) - x) ^ 2 + (tonumber(dy) - y) ^ 2)
                if d <= 15 and (not bd or d < bd) then best, bd = tonumber(r), d end
            end
        end
    end
    if not best then return nil end
    local a = best / 256 * 2 * math.pi   -- clockwise from east
    return -math.cos(-a), -math.sin(-a)
end
-- before a plan: each door out of this zone = the one nearest to you
function N.door_pick()
    if not N.learned then return end
    local here = zone_id()
    local m = windower.ffxi.get_mob_by_target('me')
    if not (m and tonumber(m.x)) then return end
    local keys = {}
    for k in pairs(N.DOORS2 or {}) do keys['doors:' .. k] = true end   -- v7.77
    for k in pairs(N.learned) do keys[k] = true end
    for k in pairs(keys) do
        local a, b
        if type(k) == 'string' then a, b = k:match('^doors:(%d+)>(%d+)$') end
        if a then
            local key = a .. '>' .. b
            if N.door_base[key] == nil then N.door_base[key] = DOORS[key] or false end
            if tonumber(a) == here then
                DOORS[key] = N.door_near(tonumber(a), tonumber(b), m.x, m.y)
            elseif N.door_base[key] then
                DOORS[key] = N.door_base[key]
            end
        end
    end
end
-- 'landz:<map>:<zone>' -> zone it really lands in, x, y. Shipped: the Voidwatch
-- dungeon warps land just outside the entrance (bg-wiki "Voidwatch Warp")
N.LANDZ_SEED = {['voidwatch:193'] = 102, ['voidwatch:190'] = 101, ['voidwatch:191'] = 107, ['voidwatch:198'] = 117,
    ['voidwatch:195'] = 105, ['voidwatch:197'] = 110, ['voidwatch:200'] = 120, ['voidwatch:205'] = 124,
    ['voidwatch:159'] = 124, ['voidwatch:208'] = 125, ['voidwatch:175'] = 84, ['voidwatch:171'] = 91, ['voidwatch:164'] = 98}
function N.landz(mkey, z)
    if not (mkey and z) then return nil end
    local v = N.learned and N.learned['landz:' .. mkey .. ':' .. tostring(z)]
    if type(v) == 'string' then
        local lz, x, y = v:match('^(%d+),(%-?[%d.]+),(%-?[%d.]+)$')
        if lz then return tonumber(lz), tonumber(x), tonumber(y) end
    end
    local sz = N.LANDZ_SEED[mkey .. ':' .. tostring(z)]
    if sz then   -- only next to it
        for _, n in ipairs(ADJ[sz] or {}) do if n == z then return sz end end
    end
end
-- v5.12: compass direction from (x1, y1) to (x2, y2) (+y = north)
local function compass(x1, y1, x2, y2)
    local a = math.deg(math.atan2(x2 - x1, y2 - y1)) % 360
    local names = {'north', 'north-east', 'east', 'south-east', 'south', 'south-west', 'west', 'north-west'}
    return names[math.floor((a + 22.5) / 45) % 8 + 1]
end
-- zones within max hops of a zone: {[id] = hops}, {[id] = the next zone toward 'from'}
local function nearby(from, max_h)
    local dist, par, q = {[from] = 0}, {}, {from}
    local i = 1
    while q[i] do
        local z = q[i]; i = i + 1
        if dist[z] < max_h then
            for _, n in ipairs(ADJ[z] or {}) do
                if dist[n] == nil then dist[n] = dist[z] + 1; par[n] = z; q[#q + 1] = n end
            end
        end
    end
    return dist, par
end

-- v5.11: NPCs that move you to another zone (nav_transports.lua, from the
-- server project's NPC scripts): TR_FROM[zone] = list, TR_TO[zone] = list
local TR_FROM, TR_TO = {}, {}
do
    local chunk = loadfile(windower.addon_path .. 'nav_transports.lua')
    local ok, t = pcall(chunk or function() return {} end)
    if ok and type(t) == 'table' then
        for _, r in ipairs(t) do
            if type(r) == 'table' and r[1] and r[2] and r[5] then
                local tr = {name = r[1], zone = r[2], x = r[3], y = r[4], to = r[5], tx = r[6], ty = r[7],
                            menu = r[8], option = r[9], auto = r[10] == true}
                TR_FROM[tr.zone] = TR_FROM[tr.zone] or {}
                table.insert(TR_FROM[tr.zone], tr)
                TR_TO[tr.to] = TR_TO[tr.to] or {}
                table.insert(TR_TO[tr.to], tr)
            end
        end
    end
end

-- v5.22: a route learned by hand (menu choice at any NPC followed by a zone
-- change: the Mog House moogle, the Mog Dinghy, Adoulin NPCs ...) becomes a
-- zone-moving NPC like the ones from the server data
local function in_mog_house()
    local i = windower.ffxi.get_info()
    return i and i.mog_house and true or false
end
-- v7.73 (Mark, 12-28: "//aa nav Hovering Hotpot, its trying to warp by talking to
-- curio moogle????"): shops never move you. A zone change within 30 s of buying
-- there (an Instant Warp used right after) was learned as "the Curio Vendor
-- Moogle takes you to Tavnazian Safehold" (Asrahd: to Mog Garden) -- neither is
-- learned, planned or kept now. (Green Thumb Moogle really moves you: not here.)
N.not_zoner = {['Curio Vendor Moogle'] = true, ['Asrahd'] = true, ['Gate Guard'] = true,
    ['Greeter Moogle'] = true, ['Monberaux'] = true, ['Shemo'] = true, ['Gorpa-Masorpa'] = true, ['Mighty Fist'] = true,
    ['Joachim'] = true, ['Conflux Surveyor'] = true}   -- v8.81: "Conflux Surveyor -> Tahrongi Canyon" was learned by mistake (12-29 09:20)   -- v8.58: Joachim gives stones / abyssites; Horst next to him moves you ("Joachim -> Port San d'Oria" learned 12-29)   -- v7.74 (Mark: "now its warping via greeter moogle?")
-- v7.74: a conquest gate guard ("Achantere, T.K.") sells, it never moves you
function N.is_not_zoner(name)
    return name and (N.not_zoner[name] or name:find(', [TIW]%.[KMW]%.$')) and true or false
end
local function add_route(key, L)
    local z, name, to = tostring(key):match('^npc:(%d+):(.-):(%d+)$')
    if not z or type(L) ~= 'table' then return end
    if N.is_not_zoner(name) then return end   -- v7.73
    if N.pcs and N.pcs[name] then return end   -- v6.14: a menu your own character opened (Sortie gadget...) is no NPC
    z, to = tonumber(z), tonumber(to)
    for _, tr in ipairs(TR_FROM[z] or {}) do
        if tr.name == name and tr.to == to then
            if L.mh ~= nil then tr.mh = (L.mh == true or L.mh == 1) end
            if not tr.x and L.x then tr.x, tr.y = L.x, L.y end
            if L.tx then tr.tx, tr.ty = L.tx, L.ty end
            return
        end
    end
    local tr = {name = name, zone = z, x = L.x, y = L.y, to = to, tx = L.tx, ty = L.ty, menu = L.menu, option = L.opt, unk = L.unk,
                auto = true, mh = (L.mh == true or L.mh == 1), learned = true}
    TR_FROM[z] = TR_FROM[z] or {}
    table.insert(TR_FROM[z], tr)
    TR_TO[to] = TR_TO[to] or {}
    table.insert(TR_TO[to], tr)
end

-- v5.23: ways out of a zone with no warp and no zone line, whose destination
-- the data doesn't have (Mog Garden: the Green Thumb Moogle's menu or the Mog
-- Dinghy). Used when nothing else gets you out: AA talks to it, you pick the
-- first time, AA learns it, and the trip carries on from wherever you land.
local EXITS = {}

-- v5.24: Mog Garden: nav always leaves by the Green Thumb Moogle to Eastern
-- Adoulin (Home Point, Survival Guide and Waypoint close by). "Return from
-- whence you came" goes back to wherever you came in from, so it is never
-- learned as a route. The first time you pick Eastern Adoulin in its menu;
-- AA remembers that choice.
local FIXED_ONLY = {['280:Green Thumb Moogle'] = {[256] = true, [257] = true},   -- learn only these destinations
                    ['280:Mog Dinghy'] = {[232] = true, [236] = true, [240] = true, [257] = true}}   -- v5.35, v5.38 Eastern Adoulin
-- v5.35: zones you leave by their own way out, never by a warp ring / item /
-- spell (Mark, 2026-11-23: "'aa nav' when player is in mog garden should first
-- be to exit mog garden via dinghy or green thumb moogle, not warping out")
local NO_WARP_OUT = {[280] = true}
SHOP_NPCS_ALL = {['Curio Vendor Moogle'] = true, ['Green Thumb Moogle'] = true, ['Asrahd'] = true}   -- v5.46 (aa buy's moogles; v5.61 + Asrahd)
-- v5.44: zones whose own way out comes before any warp (Mark, 2026-11-23: "in
-- Walk of Echoes, favor Conflux instead of warp") -- warps are still listed
local PREFER_EXIT = {[182] = true}
-- v5.37: zone-moving NPCs from zone z, without Mog Garden's ways out other
-- than nav.garden_exit (Mark, 2026-11-23: "when exiting the mog garden, lets
-- always choose 'exit to east adoulin'")
local function tr_allowed(tr)
    if tr.zone ~= 280 or tr.to == 280 then return true end
    if N.no_adoulin() then return tr.name == 'Mog Dinghy' and tr.to ~= 256 and tr.to ~= 257 end   -- v6.43: a port, by the Dinghy
    local ge = opt('garden_exit')
    if type(ge) ~= 'string' or ge == '' then return true end
    local gz = ZID[ge:lower()]
    return not gz or tr.to == gz
end
local function tr_from(z)
    local out = {}
    for _, tr in ipairs(TR_FROM[z] or {}) do if tr_allowed(tr) then out[#out + 1] = tr end end
    return out
end
do   -- the Mog Dinghy in Mog Garden: to the three starting-town ports (you pick the first time)
    -- v5.38: and to Eastern Adoulin (Mark: "eastern adoulin is the bottom option from Dinghy")
    for _, to in ipairs({232, 236, 240, 257}) do
        local tr = {name = 'Mog Dinghy', zone = 280, x = -17, y = -24, to = to, auto = false, garden = true}
        TR_FROM[280] = TR_FROM[280] or {}
        table.insert(TR_FROM[280], tr)
        TR_TO[to] = TR_TO[to] or {}
        table.insert(TR_TO[to], tr)
    end
end
do
    local tr = {name = 'Green Thumb Moogle', zone = 280, x = 0, y = 0, to = 257, auto = false, garden = true}
    TR_FROM[280] = TR_FROM[280] or {}
    table.insert(TR_FROM[280], tr)
    TR_TO[257] = TR_TO[257] or {}
    table.insert(TR_TO[257], tr)
end

-- v5.32: Walk of Echoes (Mark, 2026-11-23: "go to xarcabard (S), go to the
-- veridical conflux nearby, buy a kupofried medallion for 1000gil, then use the
-- veridical conflux to enter Walk of Echoes"). Spots from the NPC list / AA's
-- own sightings; the menu is learned the first time (you pick). ki = the
-- temporary key item it sells (1000 gil): AA buys it first when you lack it.
local NEED_KI = {['137:Veridical Conflux'] = {id = 1599, name = "Kupofried's medallion", gil = 1000}}
do
    for _, tr in ipairs({
        {name = 'Veridical Conflux', zone = 137, x = 239, y = -248, to = 182, tx = -414, ty = -60, auto = false},
        {name = 'Veridical Conflux', zone = 182, x = -420, y = -38, to = 137, tx = 238, ty = -248, auto = false},
    }) do
        TR_FROM[tr.zone] = TR_FROM[tr.zone] or {}
        table.insert(TR_FROM[tr.zone], tr)
        TR_TO[tr.to] = TR_TO[tr.to] or {}
        table.insert(TR_TO[tr.to], tr)
    end
end
-- v5.33: Mog Garden (Mark, 2026-11-23: "You can get to mog garden from the
-- dingy at all three starting town ports, from typically any mog house, and
-- from East and West adoulin"). Menus learned the first time (you pick Mog
-- Garden); a Mog House moogle's choice learned in one town is tried in the others.
do
    local list = {
        {name = 'Mog Dinghy', zone = 232, x = 22, y = -51, to = 280, auto = false},
        {name = 'Mog Dinghy', zone = 236, x = 81, y = -174, to = 280, auto = false},
        {name = 'Mog Dinghy', zone = 240, x = -197, y = 70, to = 280, auto = false},
        -- v5.37: Eastern Adoulin, by Home Point #2 / the Survival Guide (Mark: "go to
        -- eastern adoulin HP 2, or the book, and then talk to Cunegonde")
        {name = 'Cunegonde', zone = 257, x = -56, y = -130, to = 280, auto = false},
    }
    for _, z in ipairs({230, 231, 232, 234, 235, 236, 238, 239, 240, 241, 243, 244, 245, 246, 50, 256, 257}) do
        list[#list + 1] = {name = 'Moogle', zone = z, to = 280, auto = false, mh = true}
    end
    for _, tr in ipairs(list) do
        local dup = false
        for _, t2 in ipairs(TR_FROM[tr.zone] or {}) do if t2.name == tr.name and t2.to == tr.to then dup = true end end
        if not dup then
            TR_FROM[tr.zone] = TR_FROM[tr.zone] or {}
            table.insert(TR_FROM[tr.zone], tr)
            TR_TO[tr.to] = TR_TO[tr.to] or {}
            table.insert(TR_TO[tr.to], tr)
        end
    end
end
-- v5.33: a Veridical Conflux outside Abyssea (Xarcabard [S], Walk of Echoes ...) is not an Abyssea warp
local ABY_ZONES = {[15]=1,[45]=1,[132]=1,[215]=1,[216]=1,[217]=1,[218]=1,[253]=1,[254]=1}
local function vc_not_abyssea(name, z)
    return type(name) == 'string' and name:sub(1, 17) == 'Veridical Conflux' and not ABY_ZONES[z]
end
local function has_ki(id)
    local kis = windower.ffxi.get_key_items and windower.ffxi.get_key_items()
    if type(kis) ~= 'table' then return false end
    for _, k in pairs(kis) do if k == id then return true end end
    return false
end
local function my_gil()
    local it = windower.ffxi.get_items()
    return type(it) == 'table' and tonumber(it.gil) or nil
end
-- a menu answer of several steps (buy, then enter): "menu,opt,unk,auto;..."
local function seq_str(seq)
    local t = {}
    for _, x in ipairs(seq or {}) do t[#t + 1] = string.format('%d,%d,%d,%d', x.menu or 0, x.opt or 0, x.unk or 0, x.auto and 1 or 0) end
    return table.concat(t, ';')
end
local function seq_parse(str)
    local out = {}
    for m, o, u, a in tostring(str or ''):gmatch('(%d+),(%d+),(%d+),(%d)') do
        out[#out + 1] = {menu = tonumber(m), opt = tonumber(o), unk = tonumber(u), auto = a == '1'}
    end
    return out
end

-- Escha / Abyssea "enter" and "exit": where they lead (learned when used)
local ENTER_SEED = {
    ['escha:enter:126'] = 288, ['escha:enter:25'] = 289, ['escha:enter:102'] = 291,
    ['escha:enter:108'] = 291, ['escha:enter:117'] = 291, ['escha:enter:291'] = 293,
    ['abyssea:enter:102'] = 132, ['abyssea:enter:108'] = 15, ['abyssea:enter:117'] = 45,
}
local function enter_dest(map, kind, from)
    local k = map .. ':' .. kind .. ':' .. tostring(from)
    return N.learned[k] or ENTER_SEED[k], k
end
-- v5.30: where the entrances stand (Windower x / y), so a trip can go "Dim.
-- Ring to the crag, then the Dimensional Portal" and AA can head for it before
-- it has loaded. Konschtat / Tahrongi portals and the Maws from LandSandBoat
-- (!pos); La Theine's portal is estimated (crag layout) -- a portal seen in
-- game (data/nav_npcs_seen.lua) wins. r = how far from the spot it may stand.
local ENTER_SPOTS = {
    ['escha:102'] = {name = 'Dimensional Portal', x = 420, y = -140, r = 60},
    ['escha:108'] = {name = 'Dimensional Portal', x = 220, y = 140, r = 40},
    ['escha:117'] = {name = 'Dimensional Portal', x = 260, y = 340, r = 40},
    ['abyssea:102'] = {name = 'Cavernous Maw', x = -558, y = 638, r = 40},
    ['abyssea:108'] = {name = 'Cavernous Maw', x = 95, y = -580, r = 40},
    ['abyssea:117'] = {name = 'Cavernous Maw', x = -28, y = -685, r = 40},
    -- v5.60: the Undulating Confluences into Escha - Zi'Tah (Qufim Island) and
    -- Escha - Ru'Aun (Misareaux Coast), from LandSandBoat (!pos; Qufim's matches
    -- where AA saw it)
    ['escha:126'] = {name = 'Undulating Confluence', x = -205, y = 75, r = 40},
    ['escha:25']  = {name = 'Undulating Confluence', x = -49, y = 572, r = 40},
}
local enter_spot   -- defined with the NPC spots (N.np_warps)
local seen_warps   -- v5.33: warp NPC spots AA has seen in a zone (defined with the NPC spots)

-- ---------------------------------------------------------------------------
-- destination index
-- ---------------------------------------------------------------------------
local BY_MAP, LANDMARKS = {}, {}
local function zid_of(name, d)
    if d and d.zone then return d.zone end
    return ZID[name:lower()]
end
local function resolve_sc(zd, sd, depth)
    depth = depth or 0
    if sd and sd.shortcut and depth < 5 then return resolve_sc(zd, zd[sd.shortcut], depth + 1) end
    return sd
end
local function build_index()
    BY_MAP, LANDMARKS = {}, {}
    for _, m in ipairs(MAPS) do
        local map = N.maps[m.key]
        local list = {}
        BY_MAP[m.key] = list
        if map then
            for zn, zd in pairs(map.warpdata) do
                if type(zd) == 'table' then
                    if zd.index then
                        list[#list + 1] = {map = m.key, zone_name = zn, data = zd, zone_id = zid_of(zn, zd), label = zn}
                    elseif not zd.shortcut then
                        for sub, sd in pairs(zd) do
                            if type(sd) == 'table' then
                                local num = tostring(sub):match('^%d+$')
                                if sd.shortcut then
                                    local tgt = resolve_sc(zd, sd)
                                    if not num and tgt and tgt.index then
                                        LANDMARKS[#LANDMARKS + 1] = {map = m.key, zone_name = zn, sub = tostring(sub),
                                            data = tgt, zone_id = zid_of(zn, tgt), label = zn .. ' - ' .. tostring(sub)}
                                    end
                                elseif sd.index then
                                    list[#list + 1] = {map = m.key, zone_name = zn, sub = tostring(sub), data = sd,
                                        zone_id = zid_of(zn, sd),
                                        label = zn .. (num and (' #' .. sub) or (' - ' .. tostring(sub)))}
                                    if not num then LANDMARKS[#LANDMARKS + 1] = list[#list]
                                    else   -- v5.63: "Kamihr Drifts #4" -- searched only with a number in it
                                        LANDMARKS[#LANDMARKS + 1] = {map = m.key, zone_name = zn, sub = tostring(sub), data = sd, zone_id = list[#list].zone_id,
                                            label = list[#list].label, num = true}
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        table.sort(list, function(a, b) return a.label < b.label end)
    end
    table.sort(LANDMARKS, function(a, b)
        if a.label ~= b.label then return a.label < b.label end
        return a.map < b.map
    end)
end

-- ---------------------------------------------------------------------------
-- unlocks (data/nav_<name>.lua) + learned Escha / Abyssea entrances (data/nav_learned.lua)
-- ---------------------------------------------------------------------------
local function hex(s) return (s:gsub('.', function(c) return string.format('%02x', c:byte()) end)) end
local function unhex(h) return (h:gsub('%x%x', function(x) return string.char(tonumber(x, 16)) end)) end
local function data_file(name) return windower.addon_path .. 'data/' .. name end
local function read_table(path)
    local chunk = loadfile(path)
    if not chunk then return nil end
    local ok, t = pcall(chunk)
    return ok and type(t) == 'table' and t or nil
end
local function compute_locked(mkey)
    local map, params = N.maps[mkey], N.params[mkey]
    if not (map and map.missing and params) then N.locked[mkey] = nil; return end
    local ok, list = pcall(map.missing, map.warpdata, zone_id(), {['Menu Parameters'] = params, ['Menu ID'] = 0})
    if ok and type(list) == 'table' then
        local set = {}
        for _, n in ipairs(list) do set[tostring(n)] = true end
        N.locked[mkey] = set
    end
end
local function save_char()
    if not N.char then return end
    local f = io.open(data_file('nav_' .. N.char .. '.lua'), 'w')
    if not f then return end
    f:write('-- AutoAttack aa nav: what ' .. N.char .. ' has unlocked (menu data read from each warp menu)\n')
    f:write('return {\n    home = ' .. tostring(N.home or 'nil') .. ',\n    params = {\n')
    for _, m in ipairs(MAPS) do
        if N.params[m.key] then f:write(string.format('        %s = %q,\n', m.key, hex(N.params[m.key]))) end
    end
    f:write('    },\n    used = {\n')   -- v5.33: when rings / warp items were last used (os.time)
    for k, v in pairs(N.used or {}) do f:write(string.format('        [%q] = %d,\n', k, v)) end
    f:write('    },\n}\n')
    f:close()
end
local function save_learned()
    local f = io.open(data_file('nav_learned.lua'), 'w')
    if not f then return end
    f:write('-- AutoAttack aa nav: where Escha / Abyssea entrances and exits lead ([map:kind:from zone] = to zone),\n')
    f:write('-- and the menu choice that makes a zone-moving NPC take you somewhere ([npc:zone:name:to zone])\nreturn {\n')
    local keys = {}
    for k, v in pairs(N.learned) do
        if not (N.lbase and N.lbase[k] ~= nil and N.lbase[k] == v) then keys[#keys + 1] = k end   -- v6.36: shipped ones stay shipped
    end
    table.sort(keys)
    for _, k in ipairs(keys) do
        local v = N.learned[k]
        if type(v) == 'table' then   -- v5.11: a zone-moving NPC's menu choice
            f:write(string.format('    [%q] = {menu = %d, opt = %d, unk = %d%s%s%s%s},\n', k, v.menu or 0, v.opt or 0, v.unk or 0,
                (v.x and v.y) and string.format(', x = %d, y = %d', v.x, v.y) or '',
                (v.tx and v.ty) and string.format(', tx = %d, ty = %d', v.tx, v.ty) or '', v.mh and ', mh = true' or '',
                (type(v.seq) == 'string' and v.seq ~= '') and string.format(', seq = %q', v.seq) or ''))
        elseif type(v) == 'string' then   -- v5.34: a learned walking path "x,y;x,y"
            f:write(string.format('    [%q] = %q,\n', k, v))
        elseif type(v) == 'boolean' then   -- v8.60: "unlocked:..." = true broke the whole save
            f:write(string.format('    [%q] = %s,\n', k, tostring(v)))
        elseif tonumber(v) then
            f:write(string.format('    [%q] = %d,\n', k, tonumber(v)))
        end
    end
    f:write('}\n')
    f:close()
end
N.save_learned = save_learned   -- v7.82: for code above this line (N.door_learn)
-- v6.36 (Mark, 12-19: "I want the full functionality shipping with AA ...
-- All of it ships so the other clients don't need to relearn"): what the AA
-- PCs learned -- NPC menu choices, doors, paths, Escha / Abyssea, the aa buy
-- menus (nav_learned) and the Shemo exchanges (aa trade) -- ships in
-- aa_navdata.lua, like aa_shops.lua / aa_routes.lua. What you learn here
-- wins over it and only that is saved in your data/ files.
function N.nd_base()
    if N.nd and not (N.nd_none and not N.nd_fetching and aa_shops_fetch) then return N.nd end
    N.nd = read_table(windower.addon_path .. 'aa_navdata.lua')
    N.nd_none = not N.nd
    if N.nd_none and not N.nd_fetching and aa_shops_fetch then   -- updated from v6.35 or older
        N.nd_fetching = true
        coroutine.schedule(function()
            local ok, got = pcall(aa_shops_fetch, 'navdata', 'NAVDATA', 'learned nav / trade data')
            if ok and got then
                N.nd, N.nd_none = nil, nil
                if N.reload_char then N.reload_char() end
                if AA_TRADE then AA_TRADE.char = nil end
            end
        end, 1)
    end
    N.nd = N.nd or {}
    return N.nd
end
local function load_char()
    local name = my_name()
    if name == '' then return end
    N.char, N.params, N.locked, N.home = name, {}, {}, nil
    -- v6.14: characters on this PC (data/nav_<name>.lua) -- never "talk to Shadowhammer"
    N.pcs = {[name] = true}
    if windower.get_dir then
        for _, f in pairs(windower.get_dir(windower.addon_path .. 'data/') or {}) do
            local c = tostring(f):match('^nav_(%u%l+)%.lua$')
            if c then N.pcs[c] = true end
        end
    end
    local t = read_table(data_file('nav_' .. name .. '.lua'))
    if t then
        N.home = tonumber(t.home)
        N.used = {}
        for k, v in pairs(type(t.used) == 'table' and t.used or {}) do if tonumber(v) then N.used[k] = tonumber(v) end end
        for k, h in pairs(t.params or {}) do
            if type(h) == 'string' then N.params[k] = unhex(h) end
        end
        for k in pairs(N.params) do compute_locked(k) end
    end
    N.learned = read_table(data_file('nav_learned.lua')) or {}
    N.lbase = {}   -- v6.36: the shipped ones (aa_navdata.lua), yours win
    for k, v in pairs(N.nd_base().learned or {}) do
        local who = type(k) == 'string' and k:match('^npc:%d+:(.-):%d+$')
        if N.learned[k] == nil and not (who and (N.pcs[who] or (aa_is_friend and aa_is_friend(who)))) then
            N.learned[k], N.lbase[k] = v, v
        end
    end
    do   -- v7.73: a shop's "zone move" learned by mistake is dropped (saved back without it)
        local gone = 0
        for k in pairs(N.learned) do
            local who = type(k) == 'string' and k:match('^npc:%d+:(.-):%d+')
            if who and N.is_not_zoner(who) then N.learned[k] = nil; gone = gone + 1 end
        end
        if gone > 0 then pcall(save_learned) end
    end
    for k, v in pairs(N.learned) do if type(v) == 'table' then add_route(k, v) end end   -- v5.22
    -- v7.37: placeholders AA "learned" (any mob on the NM's spot) are out of the
    -- plans -- dropped at load (saved back without them)
    if opt('farm_learn_ph') ~= true then
        local gone = 0
        for k in pairs(N.learned) do
            if type(k) == 'string' and k:find('^nmph:') then N.learned[k] = nil; gone = gone + 1 end
        end
        if gone > 0 then pcall(save_learned) end
    end
end
N.reload_char = load_char
-- v8.60: "unlocked:<map>:<place>" = the characters it is open for ("Shadowhammer,Vayne"); an
-- old true counts for everyone
function N.unlocked_for_me(map, place)
    local v = N.learned and map and place and N.learned['unlocked:' .. map .. ':' .. place]
    if v == true then return true end
    if type(v) == 'string' then return (',' .. v .. ','):find(',' .. my_name() .. ',', 1, true) ~= nil end
    return false
end
local function locked(e)
    -- v8.33: a destination you took by hand at that warp NPC is open, whatever its menu bits say
    if N.unlocked_for_me(e.map, e.zone_name) then return false end
    local set = N.locked[e.map]
    if not set then return nil end   -- never seen this kind of menu: unknown
    if set[e.zone_name] then return true end
    local sub = (e.data and e.data.key) or e.sub   -- a place (Auction House) -> its warp number
    if sub and set[e.zone_name .. '-' .. tostring(sub)] then return true end
    return false
end

-- the menu of a warp NPC came in (ours or the player's own): keep its unlock bits
local function map_of_npc(name, kind)
    if not name then return nil end
    for _, m in ipairs(MAPS) do
        local map = N.maps[m.key]
        local names = map and map.npc_names and map.npc_names[kind or 'warp']
        if names then
            for n in pairs(names) do
                if type(n) == 'string' and name:sub(1, #n) == n then return m.key end
            end
        end
    end
    return nil
end
local function record_params(p)
    local mob = p['NPC Index'] and windower.ffxi.get_mob_by_index(p['NPC Index'])
    local mkey = mob and map_of_npc(mob.name, 'warp')
    if mkey == 'abyssea' and vc_not_abyssea(mob.name, zone_id()) then return end   -- v5.33
    local params = p['Menu Parameters']
    if not (mkey and type(params) == 'string' and #params > 0) then return end
    if N.params[mkey] == params then return end
    N.params[mkey] = params
    compute_locked(mkey)
    save_char()
    dbg('unlocks read from ' .. tostring(mob.name) .. ' (' .. mkey .. ')')
end

-- ---------------------------------------------------------------------------
-- items and spells
-- ---------------------------------------------------------------------------
local ITEMS = {   -- dest = zone id, or 'home' (your Home Point)
    {name = 'Warp Ring',         kind = 'ring', dest = 'home'},
    {name = 'Dim. Ring (Holla)', kind = 'ring', dest = 102},
    {name = 'Dim. Ring (Dem)',   kind = 'ring', dest = 108},
    {name = 'Dim. Ring (Mea)',   kind = 'ring', dest = 117},
    {name = 'Tavnazian Ring',    kind = 'ring', dest = 26},
    {name = 'Instant Warp',      kind = 'item', dest = 'home'},
}
local SPELLS = {
    {name = 'Warp', dest = 'home'}, {name = 'Warp II', dest = 'home'},
    {name = 'Teleport-Holla', dest = 102}, {name = 'Teleport-Dem', dest = 108},
    {name = 'Teleport-Mea', dest = 117}, {name = 'Teleport-Altep', dest = 114},
    {name = 'Teleport-Yhoat', dest = 124}, {name = 'Teleport-Vahzl', dest = 112},
    {name = 'Recall-Jugner', dest = 82}, {name = 'Recall-Pashh', dest = 90}, {name = 'Recall-Meriph', dest = 97},
}
local RING_BAGS = {0, 8, 10, 11, 12, 13, 14, 15, 16}
-- v8.27: seconds until a usable item (ring / scroll) can be used again, from its
-- extdata (next use time); nil = not found / not known
function N.recast_left(name)
    local it = aa_item_named and aa_item_named(name)
    if not (it and it.id) then return nil end
    local okx, ext = pcall(require, 'extdata')
    if not (okx and ext) then return nil end
    for _, bid in ipairs(RING_BAGS) do
        local b = windower.ffxi.get_items(bid)
        if type(b) == 'table' then
            for _, e in ipairs(b) do
                if type(e) == 'table' and e.id == it.id then
                    local ok, info = pcall(ext.decode, e)
                    if ok and type(info) == 'table' and tonumber(info.next_use_time) then
                        return math.max(0, tonumber(info.next_use_time) - os.time())
                    end
                    return nil
                end
            end
        end
    end
    return nil
end
local function have_item(name, bags)
    local it = aa_item_named and aa_item_named(name)
    if not it then return false end
    for _, bag in ipairs(bags) do
        local items = windower.ffxi.get_items(bag)
        if type(items) == 'table' then
            for _, e in ipairs(items) do
                if type(e) == 'table' and e.id == it.id then return true end
            end
        end
    end
    return false
end
local function spell_ok(name)
    local sp = res.spells:with('en', name)
    local p = me()
    if not (sp and p) then return false end
    local known = windower.ffxi.get_spells()
    if not (known and known[sp.id]) then return false end
    local lv = sp.levels or {}
    local lvl_ok = (p.main_job_id and lv[p.main_job_id] and lv[p.main_job_id] <= (p.main_job_level or 0))
                or (p.sub_job_id and lv[p.sub_job_id] and lv[p.sub_job_id] <= (p.sub_job_level or 0))
    if not lvl_ok then return false end
    if (p.vitals and p.vitals.mp or 0) < (sp.mp_cost or 0) then return false end
    return true, sp
end
-- v7.78: zones with a Home Point (where Warp / Warp Ring / Instant Warp can take you);
-- a "home" with none (Garlaige Citadel, learned by mistake) isn't used
function N.hp_zone(z)
    for _, e in ipairs(BY_MAP['homepoints'] or {}) do if e.zone_id == z then return true end end
    return false
end
local function item_dest(d)
    if d == 'home' then
        if N.home and BY_MAP['homepoints'] and not N.hp_zone(N.home) then return nil end
        return N.home
    end
    return d
end
-- v5.33: rings / items on their reuse timer are left out (Mark: Warp Ring first,
-- the conflux back to Xarcabard [S] when it's on cooldown). AA notes every
-- use (action packet, also by hand / aa warp) and a ring that didn't go off.
N.used = N.used or {}
local function item_ready(name)
    -- v8.27: the item's own reuse timer (extdata) -- a Warp Ring on its recast isn't offered
    -- (23:23 / 23:29 / 23:37: "Warp Ring did not go off")
    local left = N.recast_left and N.recast_left(name)
    if left and left > 15 then return false end
    local t = N.used[name]
    if not t then return true end
    -- v6.65: from AA's item cache (res.items:with loaded all 23,000 items each time, ~30 MB for 10 s)
    local it = aa_item_named and aa_item_named(name)
    local cd = (it and tonumber(it.recast_delay)) or 600
    return os.time() - t >= cd
end

-- ---------------------------------------------------------------------------
-- routes
-- ---------------------------------------------------------------------------
local function speed()
    local m = windower.ffxi.get_mob_by_target('me')
    local s = m and tonumber(m.movement_speed)
    if not s or s <= 0 then s = opt('run_speed') end
    return s
end

-- the nearest warp NPC of every kind in this zone
local function devices_here()
    local list = {}
    local here = zone_id()
    for _, m in ipairs(MAPS) do
        local map = N.maps[m.key]
        if map and map.zone_npc_list and map.npc_names then
            for _, kind in ipairs({'warp', 'enter', 'exit'}) do
                if map.npc_names[kind] and (kind == 'warp' or m.key == 'escha' or m.key == 'abyssea') then
                    local ok, needles = pcall(map.zone_npc_list, kind)
                    if ok and type(needles) == 'table' then
                        local best, bd = nil, nil
                        for idx in pairs(needles) do
                            local mob = windower.ffxi.get_mob_by_index(idx)
                            if mob and mob.valid_target and (mob.id or 0) > 0 then
                                local d = math.sqrt(mob.distance or 0)
                                -- v8.40 (Mark, 12-29: "its trying to run 972y to adze instead of using
                                -- the vertical conflux"): a far NPC (Veridical Conflux #06, ~1000y off)
                                -- comes with a stale distance of 0-1y -- measured from where it stands
                                local me0 = windower.ffxi.get_mob_by_target('me')
                                if me0 and tonumber(me0.x) and tonumber(mob.x) and not (mob.x == 0 and mob.y == 0) then
                                    d = math.sqrt((me0.x - mob.x) ^ 2 + (me0.y - mob.y) ^ 2)
                                end
                                if not bd or d < bd then best, bd = mob, d end
                            end
                        end
                        -- v5.32: a Veridical Conflux is an Abyssea warp only inside Abyssea
                        -- (Xarcabard [S]'s goes to Walk of Echoes)
                        if best and m.key == 'abyssea' and kind == 'warp' and type(best.name) == 'string'
                           and best.name:sub(1, 17) == 'Veridical Conflux'
                           and not (map.abyssea_zones and map.abyssea_zones:contains(here)) then
                            best = nil
                        end
                        if best then
                            local useful = (kind == 'warp')
                            if m.key == 'escha' and kind ~= 'warp' then
                                local inside = map.escha_zones and map.escha_zones:contains(here)
                                useful = (kind == 'exit' and inside) or (kind == 'enter' and here ~= 293 and not (inside and here ~= 291))
                            elseif m.key == 'abyssea' and kind ~= 'warp' then
                                local inside = map.abyssea_zones and map.abyssea_zones:contains(here)
                                useful = (kind == 'exit' and inside) or (kind == 'enter' and not inside)
                            end
                            if useful then list[#list + 1] = {map = m.key, kind = kind, mob = best, dist = bd} end
                        end
                    end
                end
            end
        end
    end
    -- v5.13: right after zoning the warp NPCs aren't loaded yet -- use where
    -- the data says they stand (the NPC is picked up once it shows)
    local me_m = windower.ffxi.get_mob_by_target('me')
    if me_m and tonumber(me_m.x) then
        local have = {}
        for _, dv in ipairs(list) do if dv.kind == 'warp' then have[dv.map] = true end end
        local spots = {}
        for _, mkey in ipairs({'homepoints', 'waypoints', 'escha', 'abyssea'}) do
            for _, e in ipairs(BY_MAP[mkey] or {}) do
                local d = e.data
                if e.zone_id == here and d and tonumber(d.x) and tonumber(d.y) and d.index then
                    spots[#spots + 1] = {map = mkey, x = d.x, y = d.y}
                end
            end
        end
        for _, sp in ipairs(SPOTS[here] or {}) do spots[#spots + 1] = {map = sp[1], x = sp[2], y = sp[3]} end
        for _, sp in ipairs(seen_warps and seen_warps(here) or {}) do spots[#spots + 1] = sp end   -- v5.33
        local best = {}
        for _, sp in ipairs(spots) do
            if not have[sp.map] and N.maps[sp.map] then
                local d = math.sqrt((me_m.x - sp.x) ^ 2 + (me_m.y - sp.y) ^ 2)
                if not best[sp.map] or d < best[sp.map].dist then
                    best[sp.map] = {map = sp.map, kind = 'warp', mob = nil, dist = d, spot = {x = sp.x, y = sp.y},
                                    name = MAPINFO[sp.map] and MAPINFO[sp.map].label}
                end
            end
        end
        for _, dv in pairs(best) do list[#list + 1] = dv end
        -- v5.30: an Escha / Abyssea entrance not loaded yet: where it stands
        for _, mkey in ipairs({'escha', 'abyssea'}) do
            local live = false
            for _, dv in ipairs(list) do if dv.map == mkey and dv.kind == 'enter' then live = true end end
            local sp = (not live) and N.maps[mkey] and enter_spot(mkey, here)
            if sp then
                list[#list + 1] = {map = mkey, kind = 'enter', mob = nil, spot = {x = sp.x, y = sp.y}, radius = sp.r,
                                   dist = math.sqrt((me_m.x - sp.x) ^ 2 + (me_m.y - sp.y) ^ 2), name = sp.name}
            end
        end
    end
    return list
end
-- v5.13: the NPC an option talks to: the one seen, else the first that shows
-- up near the spot the data gives (warp NPCs load a few seconds after zoning)
local function dev_name(o)
    local dv = o.dev
    return (dv.mob and dv.mob.name) or dv.name or (o.tr and o.tr.name) or 'warp'
end
local function resolve_dev(o)
    local dv = o.dev
    if dv.mob then
        local m = windower.ffxi.get_mob_by_index(dv.mob.index)
        if m and m.valid_target then return m end
    end
    local names
    if o.kind == 'npc' then names = {[o.tr.name] = true}
    else
        local map = N.maps[o.map]
        names = map and map.npc_names and map.npc_names[dv.kind or 'warp']
    end
    if not names then return nil end
    local best, bd = nil, nil
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if type(name) == 'string' and name ~= '' then
            local hit = false
            for n in pairs(names) do if type(n) == 'string' and name:sub(1, #n) == n then hit = true; break end end
            if hit then
                local m = windower.ffxi.get_mob_by_index(idx)
                if m and m.valid_target and (m.id or 0) > 0 and tonumber(m.x) then
                    local me1 = windower.ffxi.get_mob_by_target('me')   -- v8.40: from where it stands, not its (stale) distance
                    local sd = dv.spot and math.sqrt((m.x - dv.spot.x) ^ 2 + (m.y - dv.spot.y) ^ 2)
                        or (me1 and tonumber(me1.x) and math.sqrt((m.x - me1.x) ^ 2 + (m.y - me1.y) ^ 2)) or math.sqrt(m.distance or 0)
                    if (not dv.spot or sd <= (dv.radius or 20)) and (not bd or sd < bd) then best, bd = m, sd end
                end
            end
        end
    end
    if best then dv.mob = best end
    return best
end

-- v5.11/v5.12: talking to a zone-moving NPC in this zone, as an option
local function npc_option(tr, spd)
    local mob, d = nil, nil
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if name == tr.name then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and (m.id or 0) > 0 then
                local md = math.sqrt(m.distance or 0)
                if not d or md < d then mob, d = m, md end
            end
        end
    end
    local myself = windower.ffxi.get_mob_by_target('me')
    if not d and myself and myself.x and tr.x then d = math.sqrt((myself.x - tr.x) ^ 2 + (myself.y - tr.y) ^ 2) end
    d = d or 0
    return {kind = 'npc', map = 'transport', tr = tr, dev = {mob = mob, dist = d, spot = tr.x and {x = tr.x, y = tr.y} or nil, name = tr.name}, to = tr.to,
            entry = {map = 'transport', zone_name = zname(tr.to), label = zname(tr.to), zone_id = tr.to, data = {x = tr.tx, y = tr.ty}},
            time = d / spd + 6 + opt('zone_seconds')}
end

-- v5.39: where a warp lands you: the warp data's spot, else where that warp
-- stands in its zone (nav_zones spots / seen in game). Survival Guides have no
-- spot in the warp data, so their walk to an NPC wasn't counted and they won
-- over Home Points that land much closer (Mark, 2026-11-23: Eastern Adoulin
-- -> Delivery Crate in Ru'Lude Gardens went Survival Guide, then Home Point #2
-- -> #1 in Ru'Lude, instead of Home Point -> Ru'Lude #1).
local function land_spot(mkey, e)
    local d = e and e.data
    if d and tonumber(d.x) and tonumber(d.y) then return d.x, d.y end
    local z = e and e.zone_id
    if not (z and mkey) then return nil end
    -- v6.82: where this kind of warp put you in that zone last time (learned)
    local Ls = N.learned and N.learned['land:' .. mkey .. ':' .. tostring(z)]
    if type(Ls) == 'string' then
        local lx, ly = Ls:match('^(%-?[%d.]+),(%-?[%d.]+)$')
        if lx then return tonumber(lx), tonumber(ly) end
    end
    for _, sp in ipairs(SPOTS[z] or {}) do if sp[1] == mkey then return sp[2], sp[3] end end
    for _, sp in ipairs(seen_warps and seen_warps(z) or {}) do if sp.map == mkey then return sp.x, sp.y end end
    return nil
end

-- every way to get to zone T in one step
local function options_for(T, devs, here, spd, extra, hops, via, tgt)
    local out = {}
    local zs = opt('zone_seconds')
    local menu = opt('menu_seconds')
    local function add(o)
        o.time = (o.time or 0) + (extra or 0)
        o.hops, o.via, o.to = hops or 0, via, T
        -- v7.76: this warp lands outside T: + the walk in from where it lands
        local LZ, LX, LY = N.landz(o.map, o.entry and o.entry.zone_id)
        if LZ and LZ ~= T then
            local dr = LX and N.door_near(LZ, T, LX, LY)
            o.time = o.time + zs + ((dr and math.sqrt((dr[1] - LX) ^ 2 + (dr[2] - LY) ^ 2)) or (LX and 300) or 40) / spd
            o.landz = LZ
        end
        -- an NPC / spot: walk from where the warp lands (when the warp data has it)
        local lx, ly = land_spot(o.map, o.entry)   -- v5.39
        if tgt and lx then
            o.arrive = math.sqrt((lx - tgt.x) ^ 2 + (ly - tgt.y) ^ 2)
            -- v8.27 (Mark's 23:37 test: "Escha enter (26y away) -> Reisenjima (+707y walk)
            -- [77s]" lost to the Warp Ring [70s]): into a zone with its own warps the
            -- walk on is one warp hop at most (Eschan Portal by Emporox) -- 30 s
            local wt = o.arrive / spd
            if o.sub_cmd == 'enter' and wt > 30 then
                for _, e in ipairs(BY_MAP[o.map] or {}) do if e.zone_id == T then wt = 30; break end end
            end
            o.time = o.time + wt
        elseif tgt and o.entry and o.map and o.map ~= 'transport' then
            -- v5.63: lands who knows where in that zone
            -- v8.24 (Mark, 12-28: "I was already right next to the Dimensional Portal in
            -- tarongi ... it tried to use warp ring to go back to town... it should instead
            -- walk up to the portal and enter risien"): through an entrance into a zone
            -- with its own warps (Reisenjima's Eschan Portals), the walk on is one
            -- warp hop there -- 30 s, not 60 (it lost to Warp Ring -> Ru'Lude Gardens)
            local inz = false
            if o.sub_cmd == 'enter' then
                for _, e in ipairs(BY_MAP[o.map] or {}) do if e.zone_id == T then inz = true; break end end
            end
            o.time = o.time + (inz and 30 or 60)
        end
        out[#out + 1] = o
    end
    for _, dv in ipairs(devs) do
        local walk = dv.dist / spd
        if dv.kind == 'warp' then
            local same_ok = (dv.map == 'homepoints' or dv.map == 'waypoints' or dv.map == 'escha' or dv.map == 'abyssea')
            -- v8.38 (Mark, 12-29: "I am back at camp, and its try to walk to #6 instead of
            -- using the warp"): standing at Veridical Conflux #06, "#06 -> Abyssea -
            -- Tahrongi #6" (itself: "You are already at that location") was the way -- the
            -- warp to the spot you're at is no way
            local dnum = T == here and dv.mob and type(dv.mob.name) == 'string' and tonumber(dv.mob.name:match('#%s*(%d+)$')) or nil
            for _, e in ipairs(BY_MAP[dv.map] or {}) do
                local enum = dnum and tonumber(tostring((e.data and e.data.key) or e.sub or ''):match('^(%d+)$') or tostring(e.label or ''):match('#%s*(%d+)$'))
                if e.zone_id == T and (T ~= here or same_ok) and not (dnum and enum == dnum) then
                    local lk = locked(e)
                    if not (lk and opt('hide_locked')) then
                        add({kind = 'device', map = dv.map, dev = dv, entry = e, locked = lk,
                             time = walk + (menu[dv.map] or 6) + ((T ~= here) and zs or 2)})
                    end
                end
            end
        else
            local dz, key = enter_dest(dv.map, dv.kind, here)
            if dz == T then
                add({kind = 'device', map = dv.map, dev = dv, sub_cmd = dv.kind, learn_key = key,
                     entry = {map = dv.map, zone_name = zname(T), label = zname(T), zone_id = T},
                     -- v8.25 (Mark, 12-28: "its still trying to use the warp ring when I am
                     -- just 20-30 yalms from the Dimensional Portal that goes right into
                     -- Reisen"): an entrance this close (nav.enter_near, 60y) straight into
                     -- T is taken -- no warp out (ring delay, Home Point menus) beats it
                     time = walk + (menu[dv.map] or 6) + zs - ((dv.dist or 999) <= (tonumber(opt('enter_near')) or 60) and 60 or 0)})
            end
        end
    end
    -- v5.11: an NPC here that takes you to T
    -- v5.22: one inside your Mog House only from in there; from outside the
    -- step is "go into your Mog House" first
    if T ~= here then
        local inside = in_mog_house()
        for _, tr in ipairs(tr_from(here)) do
            if tr.to == T then
                if not tr.mh or inside then
                    add(npc_option(tr, spd))
                else
                    add({kind = 'mh', tr = tr, to = T, time = 25 + zs})
                end
            end
        end
    end
    if T ~= here and not NO_WARP_OUT[here] then   -- v5.35: not out of Mog Garden
        local delay = (AA_CFG and type(AA_CFG.party) == 'table' and AA_CFG.party.warp_ring_delay) or 11
        for _, it in ipairs(ITEMS) do
            if item_dest(it.dest) == T and item_ready(it.name) and have_item(it.name, it.kind == 'ring' and RING_BAGS or {0}) then
                add({kind = it.kind, name = it.name, home = (it.dest == 'home'),
                     time = (it.kind == 'ring' and (delay + opt('ring_seconds')) or 4) + zs})
            end
        end
        for _, s in ipairs(SPELLS) do
            if item_dest(s.dest) == T then
                local ok, sp = spell_ok(s.name)
                if ok then
                    add({kind = 'spell', name = s.name, home = (s.dest == 'home'), time = (sp.cast_time or 5) + 2 + zs})
                end
            end
        end
    end
    return out
end

-- v6.83: the kind of the last warp into o.to, and whether nav.prefer_warp wants it
function N.last_warp(o)
    if not o then return nil end
    if o.ww_map then return o.ww_map end
    if o.kind == 'device' and o.entry and o.to and o.entry.zone_id == o.to then return o.map end
    return nil
end
function N.preferred(o)
    local pw = opt('prefer_warp')
    if type(pw) ~= 'table' or not (o and o.to) then return false end
    local want = pw[zname(o.to)] or pw[o.to] or pw[tostring(o.to)]
    return type(want) == 'string' and want ~= '' and N.last_warp(o) == want
end
local function sort_opts(list)
    table.sort(list, function(a, b)
        local la, lb = a.locked and 1 or 0, b.locked and 1 or 0
        if la ~= lb then return la < lb end
        local pa, pb = N.preferred(a) and 0 or 1, N.preferred(b) and 0 or 1   -- v6.83
        if pa ~= pb then return pa < pb end
        if opt('proto_last') then
            local pa = a.map == 'protowaypoints' and 1 or 0
            local pb = b.map == 'protowaypoints' and 1 or 0
            if pa ~= pb then return pa < pb end
        end
        return a.time < b.time
    end)
    return list
end

-- v5.12: the warps of zone z (spots from the warp data, else nav_zones.lua spots)
local function zone_devices(z)
    local list = {}
    for _, mkey in ipairs({'homepoints', 'waypoints', 'escha', 'abyssea'}) do
        for _, e in ipairs(BY_MAP[mkey] or {}) do
            local d = e.data
            if e.zone_id == z and d and tonumber(d.x) and tonumber(d.y) and d.index then
                list[#list + 1] = {map = mkey, x = d.x, y = d.y}
            end
        end
    end
    for _, sp in ipairs(SPOTS[z] or {}) do list[#list + 1] = {map = sp[1], x = sp[2], y = sp[3]} end
    for _, sp in ipairs(seen_warps and seen_warps(z) or {}) do list[#list + 1] = sp end   -- v5.33
    return list
end
-- leaving this zone: by an NPC (Faurie) or walking into a zone next door
local function first_legs(here, spd)
    local legs = {}
    local m = windower.ffxi.get_mob_by_target('me')
    local by_npc = {}
    for _, tr in ipairs(tr_from(here)) do
        local o = npc_option(tr, spd)
        by_npc[tr.to] = true
        if tr.to then
            legs[#legs + 1] = {z = tr.to, first = o, time = o.time, land = tr.tx and {x = tr.tx, y = tr.ty} or nil}
        end
    end
    for _, n in ipairs(ADJ[here] or {}) do
        if not by_npc[n] then
            local door, back = DOORS[here .. '>' .. n], DOORS[n .. '>' .. here]
            local o = {kind = 'walk', to = n, hops = 1, time = opt('hop_seconds')}
            if door and m and m.x then
                o.arrive = math.sqrt((m.x - door[1]) ^ 2 + (m.y - door[2]) ^ 2)
                o.door = door
                o.time = o.arrive / spd + 5
            end
            legs[#legs + 1] = {z = n, first = o, time = o.time, land = back and {x = back[1], y = back[2]} or nil}
        end
    end
    return legs
end
-- two legs: leave here (NPC / walk), then a warp in that zone to T
local function two_legs(T, here, spd, tgt)
    local out = {}
    local menu, zs = opt('menu_seconds'), opt('zone_seconds')
    for _, leg in ipairs(first_legs(here, spd)) do
        if leg.z ~= T then
            for _, dv in ipairs(zone_devices(leg.z)) do
                local walk = leg.land and math.sqrt((leg.land.x - dv.x) ^ 2 + (leg.land.y - dv.y) ^ 2) / spd or 30 / spd
                for _, e in ipairs(BY_MAP[dv.map] or {}) do
                    if e.zone_id == T then
                        local lk = locked(e)
                        if not (lk and opt('hide_locked')) then
                            local o = {kind = 'leg', first = leg.first, z = leg.z, map = dv.map, entry = e, locked = lk, to = T, hops = 0,
                                       time = leg.time + walk + (menu[dv.map] or 6) + zs}
                            local lx, ly = land_spot(dv.map, e)   -- v5.39
                            if tgt and lx then
                                o.arrive = math.sqrt((lx - tgt.x) ^ 2 + (ly - tgt.y) ^ 2)
                                o.time = o.time + o.arrive / spd
                            end
                            out[#out + 1] = o
                        end
                    end
                end
            end
        end
    end
    return out
end

-- v5.99: WARP, THEN WARP. Mark, 12-07, Port San d'Oria by the Mog House Home
-- Point, "aa nav king r": the best way is Home Point -> Northern San d'Oria
-- Home Point, walk to the Survival Guide there, book -> King Ranperre's Tomb.
-- AA only knew one warp, or walking out then a warp (two legs), so that trip
-- wasn't listed. Now: a warp from here to a zone that has a warp into T, the
-- walk from where you land to that warp, then that warp (AA carries on after
-- the first zone change). The fastest per zone, at most WARP_WARP_MAX.
WARP_WARP_MAX = 4
local function warp_warp(T, here, devs, spd, tgt)
    local zs, menu = opt('zone_seconds'), opt('menu_seconds')
    local zones = {}
    for z in pairs(SPOTS) do zones[z] = true end
    for _, mkey in ipairs({'homepoints', 'waypoints', 'escha', 'abyssea'}) do
        for _, e in ipairs(BY_MAP[mkey] or {}) do if e.zone_id then zones[e.zone_id] = true end end
    end
    local best = {}
    for z in pairs(zones) do
        if z ~= here and z ~= T then
            for _, dv in ipairs(zone_devices(z)) do
                local into
                for _, e in ipairs(BY_MAP[dv.map] or {}) do
                    if e.zone_id == T and not locked(e) then into = e; break end
                end
                if into then
                    local lbl = (MAPINFO[dv.map] and MAPINFO[dv.map].label) or 'warp'
                    for _, o in ipairs(options_for(z, devs, here, spd, (menu[dv.map] or 6) + zs, 1, z, {x = dv.x, y = dv.y})) do
                        if o.kind == 'device' and not o.locked then
                            o.to, o.via = T, z
                            o.then_warp = string.format('%s%s -> %s', lbl,
                                o.arrive and string.format(' (%dy walk)', math.floor(o.arrive + 0.5)) or '', into.label or zname(T))
                            o.arrive = nil   -- shown in then_warp
                            o.ww_map, o.into = dv.map, into   -- v6.81 / v6.82
                            local lx, ly = land_spot(dv.map, into)
                            if tgt and lx then o.time = o.time + math.sqrt((lx - tgt.x) ^ 2 + (ly - tgt.y) ^ 2) / spd
                            elseif tgt then o.time = o.time + 60 end
                            local bk = z .. '|' .. dv.map   -- v6.81: the best per zone AND warp kind
                            if not best[bk] or o.time < best[bk].time then best[bk] = o end
                        end
                    end
                end
            end
        end
    end
    local out = {}
    for _, o in pairs(best) do out[#out + 1] = o end
    table.sort(out, function(a, b) return a.time < b.time end)
    -- v6.81 (Mark, 12-25: "when doing 'aa nav behmoth' why isn't it giving the
    -- 135 Behemoths Dominion unity warp option?"): every city's Survival Guide
    -- also goes to Behemoth's Dominion, so the 4 fastest were all books and the
    -- Unity warp (walk to the Unity NPC, warp) never made the list. Now the
    -- fastest WARP_WARP_MAX, plus the fastest of every other warp kind.
    local keep, kinds = {}, {}
    for i, o in ipairs(out) do
        if i <= WARP_WARP_MAX or not kinds[o.ww_map or '?'] then
            keep[#keep + 1] = o
            kinds[o.ww_map or '?'] = true
        end
    end
    return keep
end

local function is_jump(o) return o.kind == 'device' or o.kind == 'npc' or o.kind == 'mh' or o.kind == 'leg' or o.kind == 'ring' or o.kind == 'item' or o.kind == 'spell' end

-- v5.33: nav.via -- the zone this character likes to go through to reach T
local function via_pref(T, key)
    local v = opt('via')
    if type(v) ~= 'table' then return nil end
    local e = (key and v[key]) or v[zname(T)] or v[T] or v[tostring(T)]   -- v5.64: a place's own entry first
    if type(e) == 'table' then e = e[my_name()] or e.default end
    if type(e) == 'number' then return e end
    if type(e) == 'string' and e ~= '' then
        local zn, npc = e:match('^%s*(.-)%s*/%s*(.-)%s*$')   -- v5.37: "<zone> / <NPC>"
        if not zn then zn = e end
        local zn2, num = zn:match('^(.-)%s*#(%d+)$')          -- v5.64: "<zone> #<n>"
        if zn2 then zn = zn2 end
        local vz = ZID[zn:lower()]
        if (vz == 256 or vz == 257) and N.no_adoulin() then return nil end   -- v6.43: no Adoulin for this character
        return vz, (npc and npc ~= '') and npc or nil, num
    end
    return nil
end
-- the zone (and NPC) an option goes through on its last step into T
local function gate_zone(o, T)
    if o.then_npc then return o.via, o.then_npc end
    if o.then_mh then return o.via, o.then_mh end
    if (o.kind == 'npc' or o.kind == 'mh') and o.tr and o.tr.to == T then return o.tr.zone, o.tr.name end
    if o.then_warp and o.via and not o.via_home then   -- v5.64: a warp there, then its own warp on
        return o.via, nil, o.entry and o.entry.sub
    end
    return nil
end

-- every way to zone T (or to a landmark lm), fastest first
-- v6.14: full = a place with its own warp here gets every other way too
-- (Mark, 12-16, Kamihr Drifts by Waypoint #4: "'aa nav port san m' is not
-- giving ... 'waypoint' option, but only HP option" -- the Home Point 443y
-- away was the only way listed; Waypoint #4 (12y) -> Western Adoulin -> Home
-- Point is faster). Used for a search with one place, and for its code.
local function route(T, lm, devs, tgt, full)
    local here = zone_id()
    N.door_pick()   -- v7.76
    local lm_direct = false
    -- v5.46: inside your Mog House every trip starts by leaving it through the
    -- door ("area you entered from"); where you come out a Home Point /
    -- Survival Guide is close by and AA works out the rest there (Mark,
    -- 2026-11-23: "when in mog house ... assume we need to exit")
    if here ~= 280 and in_mog_house() then
        local dest = (lm and lm.zone_id) or T
        if not dest then return {} end
        local hp = (opt('menu_seconds').homepoints or 6) + opt('zone_seconds')
        local o = {kind = 'mhexit', to = dest, hops = 0, time = 15 + hp + ((dest ~= here) and (hp + 20) or 20)}
        if lm then o.lm_code = lm end
        return {o}
    end
    devs = devs or devices_here()
    local spd = speed()
    local out = {}
    if lm then
        -- a place: its own warp gets you there exactly; otherwise go to its zone
        local menu = opt('menu_seconds')
        for _, dv in ipairs(devs) do
            if dv.kind == 'warp' and dv.map == lm.map then
                local lk = locked(lm)
                if not (lk and opt('hide_locked')) then
                    out[#out + 1] = {kind = 'device', map = dv.map, dev = dv, entry = lm, locked = lk, to = lm.zone_id, hops = 0,
                                     time = dv.dist / spd + (menu[dv.map] or 6) + ((lm.zone_id ~= here) and opt('zone_seconds') or 2)}
                end
            end
        end
        -- v5.62: already in its zone: walking there counts too (no warp from
        -- Home Point #2 to Home Point #2 to reach the Mog House next to it)
        local me_m = windower.ffxi.get_mob_by_target('me')
        if lm.zone_id == here and lm.data and tonumber(lm.data.x) and me_m and tonumber(me_m.x) then
            local ar = math.sqrt((me_m.x - lm.data.x) ^ 2 + (me_m.y - lm.data.y) ^ 2)
            out[#out + 1] = {kind = 'here', to = here, hops = 0, arrive = ar, time = ar / spd}
        end
        local usable = false
        for _, o in ipairs(out) do if not o.locked then usable = true end end
        if (usable and not full) or not lm.zone_id then return sort_opts(out) end
        lm_direct = usable
        T = lm.zone_id
        -- v5.63: the walk from where you land to the place counts
        if not tgt and lm.data and tonumber(lm.data.x) then tgt = {x = lm.data.x, y = lm.data.y} end
        -- v5.63: no warp of its kind here (a Waypoint for "Kamihr Drifts #4"):
        -- get to a zone that has one, then use it -- the trip carries on there
        if lm.map and lm.map ~= 'homepoints' then
            local zs, menu = opt('zone_seconds'), opt('menu_seconds')
            local done_z = {}
            for _, e in ipairs(BY_MAP[lm.map] or {}) do
                local z = e.zone_id
                if z and z ~= here and not done_z[z] and e.data and tonumber(e.data.x) and not locked(e) then
                    done_z[z] = true
                    for _, o in ipairs(options_for(z, devs, here, spd, (menu[lm.map] or 6) + zs, 1, z, {x = e.data.x, y = e.data.y})) do
                        if o.kind ~= 'npc' and o.kind ~= 'mh' and not o.locked then
                            o.to, o.then_warp = lm.zone_id, (MAPINFO[lm.map] and MAPINFO[lm.map].label or 'warp') .. ' -> ' .. lm.label
                            out[#out + 1] = o
                        end
                    end
                end
            end
        end
    end
    if not T then return out end
    if T == here then
        local o = {kind = 'here', to = T, hops = 0, time = 0}
        local m = tgt and windower.ffxi.get_mob_by_target('me')
        if m and m.x then
            o.arrive = math.sqrt((m.x - tgt.x) ^ 2 + (m.y - tgt.y) ^ 2)
            o.time = o.arrive / spd
        end
        out[#out + 1] = o
    end
    for _, o in ipairs(options_for(T, devs, here, spd, lm and 0.5 or 0, nil, nil, tgt)) do out[#out + 1] = o end
    local from_here = nearby(here, opt('max_hops'))
    local npc_out = false   -- v5.11: an NPC is the way out of here to T (Chateau: Faurie) -- no "walk"
    for _, tr in ipairs(tr_from(here)) do if tr.to == T then npc_out = true end end
    if from_here[T] and from_here[T] > 0 and not npc_out then
        local o = {kind = 'walk', to = T, hops = from_here[T], time = from_here[T] * opt('hop_seconds')}
        -- v5.10: next door with a known way in -- the real walk to it
        local door = from_here[T] == 1 and DOORS[here .. '>' .. T]
        local m = door and windower.ffxi.get_mob_by_target('me')
        if m and m.x then
            o.arrive = math.sqrt((m.x - door[1]) ^ 2 + (m.y - door[2]) ^ 2)
            o.time = o.arrive / spd + 5
            -- v7.62 (Mark, 12-27: "'//aa nav mapito' didn't use the HP which I was
            -- standing right next too"): the walk next door counted only the way to
            -- the zone line -- not the zoning nor the walk on the other side to the
            -- NPC, which every warp way does count. Ru'Lude -> Mapitoto: 61y to the
            -- line, then 155y in Upper Jeuno, against a Home Point by you and 70y
            -- from Upper Jeuno's Home Point #3. Now both are counted.
            o.time = o.time + opt('zone_seconds')
            local back = DOORS[T .. '>' .. here]   -- where you come out: by the way back
            if tgt and tgt.x and back then o.time = o.time + math.sqrt((back[1] - tgt.x) ^ 2 + (back[2] - tgt.y) ^ 2) / spd
            elseif tgt and tgt.x then o.time = o.time + 30 end
        end
        out[#out + 1] = o
    end
    local direct = false
    for _, o in ipairs(out) do if is_jump(o) and not o.locked then direct = true end end
    if not direct and T ~= here then
        -- no warp into T: warp to a zone near it -- to the warp that lands
        -- closest to that zone's way toward T -- then walk
        -- v5.10: also the zone you are in (a Home Point / Waypoint in this
        -- zone can put you right by the way in); with a known way in, the
        -- walk to it is counted exactly and only the zones after it are guessed
        local near, par = nearby(T, opt('max_hops'))
        for z, h in pairs(near) do
            if h > 0 then
                local door = DOORS[z .. '>' .. tostring(par[z])]
                local dt = door and {x = door[1], y = door[2]} or nil
                local extra = dt and ((h - 1) * opt('hop_seconds') + 5) or (h * opt('hop_seconds'))
                for _, o in ipairs(options_for(z, devs, here, spd, extra, h, z, dt)) do
                    o.to, o.next = T, par[z]
                    out[#out + 1] = o
                end
            end
        end
        -- v5.12: nothing here gets you there (Chateau has no warp): first leave
        -- by an NPC or on foot, then use a warp in the next zone
        for _, o in ipairs(two_legs(T, here, spd, tgt)) do out[#out + 1] = o end
        -- v5.30: get to a zone with an Escha / Abyssea entrance into T (Dim.
        -- Ring to the crag), then use it -- AA carries on there by itself
        local seen_k = {}
        local function try_enter(k, dest)
            local mkey, kind, fz = tostring(k):match('^(%a+):(%a+):(%d+)$')
            fz = tonumber(fz)
            if not (mkey and kind == 'enter' and fz and dest == T and fz ~= here and fz ~= T and not seen_k[k]) then return end
            seen_k[k] = true
            local sp = enter_spot(mkey, fz)
            local menu = opt('menu_seconds')
            local extra = (menu[mkey] or 6) + opt('zone_seconds')
            for _, o in ipairs(options_for(fz, devs, here, spd, extra, 1, fz, sp and {x = sp.x, y = sp.y} or nil)) do
                if o.kind ~= 'npc' and o.kind ~= 'mh' then
                    o.to, o.then_npc = T, (sp and sp.name) or (mkey == 'abyssea' and 'Cavernous Maw') or 'the entrance'
                    out[#out + 1] = o
                end
            end
        end
        for k, dest in pairs(N.learned or {}) do if type(dest) == 'number' then try_enter(k, dest) end end
        for k, dest in pairs(ENTER_SEED) do if not (N.learned and N.learned[k]) then try_enter(k, dest) end end
        -- v5.11: get to a zone with an NPC that takes you to T, then talk to it
        for _, tr in ipairs(TR_TO[T] or {}) do
            if tr.zone ~= here and tr_allowed(tr) then
                local tgt2, extra, then_txt = (tr.x and {x = tr.x, y = tr.y}) or nil, 6, tr.name
                if tr.mh then   -- v5.22: land by the Mog House, go in, talk to it
                    tgt2, extra, then_txt = nil, 25, nil
                    for _, lm in ipairs(LANDMARKS) do
                        if lm.zone_id == tr.zone and lm.sub == 'Mog House' and lm.data and lm.data.x then
                            tgt2 = {x = lm.data.x, y = lm.data.y}
                            break
                        end
                    end
                end
                for _, o in ipairs(options_for(tr.zone, devs, here, spd, extra, 1, tr.zone, tgt2)) do
                    if o.kind ~= 'npc' and o.kind ~= 'mh' then
                        o.to, o.then_npc, o.then_mh = T, then_txt, tr.mh and tr.name or nil
                        out[#out + 1] = o
                    end
                end
            end
        end
    end
    -- v5.99: a warp to a zone with a warp into T, then that warp
    if T ~= here then
        for _, o in ipairs(warp_warp(T, here, devs, spd, tgt)) do out[#out + 1] = o end
    end
    -- v5.32: no Home Point / book / warp in this zone: Warp Ring (or Warp) to
    -- your Home Point, then the Home Point there (Mark, 2026-11-23)
    if T ~= here and N.home ~= T and not NO_WARP_OUT[here] then   -- v5.35
        local warp_here = false
        for _, dv in ipairs(devs) do if dv.kind == 'warp' then warp_here = true end end
        local hz = N.home
        local ok_t = false
        local onward = false   -- v5.33: T has no Home Point (Mog Garden): warp home, then on from there
        -- v7.59 (Mark, 12-27: "I just did 'aa nav splintered' ... it choose an option to
        -- walk to book, but didn't give me an option of warp ring? Why not?"): the
        -- Warp Ring / Warp home way was only offered from a zone with no Home Point,
        -- book or warp. It's offered from every zone now -- below the Home Point /
        -- book ways when the zone has one (v5.41), so it's there to pick.
        if hz and hz ~= here then
            for _, e in ipairs(BY_MAP.homepoints or {}) do
                if e.zone_id == T and not locked(e) then ok_t = true; break end
            end
            if not ok_t then ok_t, onward = true, true end
        end
        if ok_t then
            local zs = opt('zone_seconds')
            local hp = (opt('menu_seconds').homepoints or 6) + zs
            local delay = (AA_CFG and type(AA_CFG.party) == 'table' and AA_CFG.party.warp_ring_delay) or 11
            local function add_home(o)
                o.home, o.via_home, o.via, o.to, o.hops = true, true, hz, T, 0
                o.then_warp = onward and ('on to ' .. zname(T)) or ('Home Point -> ' .. zname(T))
                o.time = o.time + hp + (onward and 30 or 0)
                out[#out + 1] = o
            end
            for _, it in ipairs(ITEMS) do
                if it.dest == 'home' and item_ready(it.name) and have_item(it.name, it.kind == 'ring' and RING_BAGS or {0}) then
                    add_home({kind = it.kind, name = it.name, time = (it.kind == 'ring' and (delay + opt('ring_seconds')) or 4) + zs})
                end
            end
            for _, sp in ipairs(SPELLS) do
                if sp.dest == 'home' then
                    local ok, sd = spell_ok(sp.name)
                    if ok then add_home({kind = 'spell', name = sp.name, time = (sd.cast_time or 5) + 2 + zs}) end
                end
            end
        end
    end
    -- v5.44: Walk of Echoes: its conflux even when a warp would do
    local prefer_exit = PREFER_EXIT[here] and T ~= here
    local legs_n = 0
    if prefer_exit and direct then
        for _, o in ipairs(two_legs(T, here, spd, tgt)) do out[#out + 1] = o; legs_n = legs_n + 1 end
    elseif prefer_exit then
        for _, o in ipairs(out) do if o.kind == 'leg' then legs_n = legs_n + 1 end end
    end
    -- v5.23: still nothing (Mog Garden): leave by its way out, then carry on
    local any = false
    for _, o in ipairs(out) do if is_jump(o) or o.kind == 'walk' or o.kind == 'here' then any = true end end
    if (not any or (prefer_exit and legs_n == 0)) and T ~= here then
        -- v5.24: an NPC way out of here (Mog Garden: Green Thumb Moogle ->
        -- Eastern Adoulin), then work out the rest from where it lands
        local inside = in_mog_house()
        for _, tr in ipairs(tr_from(here)) do
            local back = N.came_from and tr.to == N.came_from and os.clock() - (N.came_t or -999) < 180   -- v5.33
            if tr.to and (not tr.mh or inside) and not back then
                local o = npc_option(tr, spd)
                o.exit, o.to, o.time = true, T, o.time + 2 * opt('hop_seconds')
                o.entry = {map = 'transport', zone_name = zname(tr.to), label = zname(tr.to), zone_id = tr.to, data = {}}
                out[#out + 1] = o
            end
        end
        for _, ex in ipairs(EXITS[here] or {}) do
            local tr = {name = ex.name, zone = here, x = ex.x, y = ex.y, to = nil, auto = false, exit = true}
            local o = npc_option(tr, spd)
            o.kind, o.exit, o.to, o.time = 'npc', true, T, o.time + opt('hop_seconds')
            o.entry = {map = 'transport', zone_name = 'out of ' .. zname(here), label = 'out of ' .. zname(here), zone_id = nil, data = {}}
            out[#out + 1] = o
        end
    end
    if lm_direct then   -- v6.14: the same warp into the zone (not the place) is the place's own warp again
        local keep = {}
        for _, o in ipairs(out) do
            if not (o.kind == 'device' and o.entry ~= lm and o.map == lm.map and not (o.via or o.then_warp or o.then_npc or o.home or o.next)) then
                keep[#keep + 1] = o
            end
        end
        out = keep
    end
    sort_opts(out)
    -- v5.33: your preferred way in (nav.via) first
    local pz, pn = nil, nil
    local pnum = nil
    if T then pz, pn, pnum = via_pref(T, lm and lm.label) end
    if pz and pz ~= here and T ~= here then
        -- v5.37: your way in even when another way is right here (Port San
        -- d'Oria's Mog Dinghy): get to that zone, then talk to the NPC
        local have = false
        for _, o in ipairs(out) do if gate_zone(o, T) == pz then have = true end end
        if not have then
            for _, tr in ipairs(TR_TO[T] or {}) do
                if tr.zone == pz and (not pn or tr.name == pn) and not tr.mh then
                    for _, o in ipairs(options_for(pz, devs, here, spd, 6, 1, pz, tr.x and {x = tr.x, y = tr.y} or nil)) do
                        if o.kind ~= 'npc' and o.kind ~= 'mh' then
                            o.to, o.then_npc = T, tr.name
                            out[#out + 1] = o
                        end
                    end
                end
            end
            sort_opts(out)
        end
    end
    -- v6.43: a character without Adoulin (mules) gets into Mog Garden only by a
    -- port's Mog Dinghy (Port San d'Oria / Bastok / Windurst) -- not the Mog House
    if T == 280 and here ~= 280 and N.no_adoulin() then
        for _, pz2 in ipairs({232, 236, 240}) do
            local have = false
            for _, o in ipairs(out) do
                local gz, gn = gate_zone(o, T)
                if gz == pz2 and gn == 'Mog Dinghy' then have = true end
            end
            if not have and pz2 ~= here then
                for _, tr in ipairs(TR_TO[T] or {}) do
                    if tr.zone == pz2 and tr.name == 'Mog Dinghy' and not tr.mh then
                        for _, o in ipairs(options_for(pz2, devs, here, spd, 6, 1, pz2, tr.x and {x = tr.x, y = tr.y} or nil)) do
                            if o.kind ~= 'npc' and o.kind ~= 'mh' then
                                o.to, o.then_npc = T, tr.name
                                out[#out + 1] = o
                            end
                        end
                    end
                end
            end
        end
        local keep = {}
        for _, o in ipairs(out) do
            local _, gn = gate_zone(o, T)
            if gn == 'Mog Dinghy' then keep[#keep + 1] = o end
        end
        if #keep > 0 then out = keep; sort_opts(out) end
    end
    -- v5.41 (v5.42: after every re-sort): a Home Point or Survival Guide in this zone: Warp Ring / Instant
    -- Warp / Warp / Warp II (to your Home Point) go below the other ways (Mark,
    -- 2026-11-23: "make sure that Instant Warp or Warp Ring or Warp option are
    -- not the top option, when there are HPs or Books that a player can access")
    local book_here = false
    for _, dv in ipairs(devs or {}) do
        -- v7.80 (Mark, 12-28: "'//aa nav splintered' ... should use the warp scroll
        -- because I am not near a book/HP"): only a Home Point / Survival Guide
        -- within nav.book_near (100y) puts the home warps below it -- Garlaige's
        -- Survival Guide 663y away had beaten Warp Ring / Instant Warp
        if dv.kind == 'warp' and (dv.map == 'homepoints' or dv.map == 'survivalguides')
           and (tonumber(dv.dist) or 0) <= (tonumber(opt('book_near')) or 100) then book_here = true end
    end
    if book_here then
        local a, b, c = {}, {}, {}   -- usable ways, home warps, locked ones
        for _, o in ipairs(out) do
            if o.home and (o.kind == 'ring' or o.kind == 'item' or o.kind == 'spell') then b[#b + 1] = o
            elseif o.locked then c[#c + 1] = o
            else a[#a + 1] = o end
        end
        if #a > 0 then
            for _, o in ipairs(b) do a[#a + 1] = o end
            for _, o in ipairs(c) do a[#a + 1] = o end
            out = a
        end
    end
    -- v5.44: Walk of Echoes: ways out by its conflux first, warps after
    if prefer_exit then
        local a, b = {}, {}
        for _, o in ipairs(out) do
            local by_npc = (o.kind == 'npc') or (o.kind == 'leg' and o.first and o.first.kind == 'npc')
            if by_npc and not o.locked then a[#a + 1] = o else b[#b + 1] = o end
        end
        if #a > 0 then for _, o in ipairs(b) do a[#a + 1] = o end; out = a end
    end
    -- v5.44: Warp Ring before Instant Warp (Mark: "favor Warp Ring before
    -- Instant Warp scroll"): an Instant Warp row goes right after the last
    -- Warp Ring row (when the ring isn't on its reuse timer it is listed)
    do
        local last_ring, items = nil, {}
        for i, o in ipairs(out) do
            if o.kind == 'ring' and o.home then last_ring = i end
        end
        if last_ring then
            local a, moved = {}, {}
            for i, o in ipairs(out) do
                if o.kind == 'item' and o.home and i < last_ring then moved[#moved + 1] = o
                else
                    a[#a + 1] = o
                    if i == last_ring then for _, m in ipairs(moved) do a[#a + 1] = m end end
                end
            end
            out = a
        end
    end
    if pz then
        -- v5.37: only your way in -- other ways in are left out (warps that
        -- land you somewhere first stay: the trip carries on from there)
        local a, b = {}, {}
        for _, o in ipairs(out) do
            local gz, gn, gsub = gate_zone(o, T)
            if not o.locked and gz == pz and (not pn or gn == pn) and (not pnum or tostring(gsub) == pnum) then o.preferred = true; a[#a + 1] = o
            elseif gz == nil then b[#b + 1] = o
            else o.not_pref = true end
        end
        if #a + #b > 0 then
            for _, o in ipairs(b) do a[#a + 1] = o end
            out = a
        end
    end
    return out
end

local function tr_key(tr) return 'npc:' .. tr.zone .. ':' .. tr.name .. ':' .. tostring(tr.to) end

-- ---------------------------------------------------------------------------
-- describing an option
-- ---------------------------------------------------------------------------
local function fmt_time(s)
    if not s or s == math.huge then return '?' end
    s = math.floor(s + 0.5)
    if s >= 60 then return string.format('~%dm%02ds', math.floor(s / 60), s % 60) end
    return string.format('~%ds', s)
end
local function opt_tag(o)
    if o.kind == 'device' then return MAPINFO[o.map].tag end
    if o.kind == 'npc' then return 'NPC' end
    if o.kind == 'mh' then return 'MOGH' end
    if o.kind == 'mhexit' then return 'DOOR' end
    if o.kind == 'leg' then return (o.first.kind == 'npc' and 'NPC+' or 'WALK+') .. MAPINFO[o.map].tag end
    if o.kind == 'ring' then return 'RING' end
    if o.kind == 'item' then return 'ITEM' end
    if o.kind == 'spell' then return 'MAGIC' end
    if o.kind == 'walk' then return 'WALK' end
    if o.kind == 'here' then return 'HERE' end
    return '--'
end
local function opt_how(o)
    local s
    if o.kind == 'device' then
        local d = o.dev.dist
        local where = (d <= opt('device_range')) and 'here' or string.format('%dy away', math.floor(d + 0.5))
        if o.sub_cmd then
            s = string.format('%s %s (%s) -> %s', MAPINFO[o.map].label, o.sub_cmd, where, o.entry.label)
        else
            s = string.format('%s %s -> %s', MAPINFO[o.map].label, where, o.entry.label)
        end
    elseif o.kind == 'npc' then
        local d = o.dev.dist
        local where = (d <= opt('device_range')) and 'here' or string.format('%dy away', math.floor(d + 0.5))
        s = string.format('talk to %s (%s) -> %s', o.tr.name, where, o.entry.label)
        if o.exit and not o.tr.to then s = s .. ', then on from there [you pick]'
        elseif o.exit then
            s = s .. ', then on from there'
            if not o.tr.auto and type(N.learned[tr_key(o.tr)]) ~= 'table' then s = s .. ' [1st time: you pick]' end
        elseif not o.tr.auto and type(N.learned[tr_key(o.tr)]) ~= 'table' then s = s .. ' [1st time: you pick]' end
    elseif o.kind == 'mhexit' then   -- v5.46
        s = 'out of your Mog House (area you entered from), then ' .. ((o.to == zone_id()) and 'walk' or ('a Home Point / Survival Guide close by -> ' .. zname(o.to)))
    elseif o.kind == 'mh' then
        s = string.format('go into your Mog House, then talk to %s -> %s', o.tr.name, zname(o.to))
    elseif o.kind == 'leg' then
        local f = o.first
        if f.kind == 'npc' then
            local d = f.dev.dist
            s = string.format('talk to %s (%s) -> %s', f.tr.name, d <= opt('device_range') and 'here' or string.format('%dy away', math.floor(d + 0.5)), zname(o.z))
        else
            s = 'walk to ' .. zname(o.z) .. (f.arrive and string.format(' (way in %dy)', math.floor(f.arrive + 0.5)) or '')
        end
        s = s .. ', then ' .. MAPINFO[o.map].label .. ' -> ' .. o.entry.label
    elseif o.kind == 'ring' or o.kind == 'item' or o.kind == 'spell' then
        local dz = o.via or o.to
        if o.via_home then dz = o.via or nil end
        s = o.name .. ' -> ' .. (dz and zname(dz) or 'your Home Point')
    elseif o.kind == 'walk' then
        s = o.arrive and string.format('walk (next zone, way in %dy from you)', math.floor(o.arrive + 0.5))
            or string.format('walk (%d zone%s from here)', o.hops, o.hops == 1 and '' or 's')
    elseif o.kind == 'here' then
        s = o.arrive and string.format('in this zone, %dy from you', math.floor(o.arrive + 0.5)) or 'you are in this zone'
    elseif o.kind == 'none' then
        s = 'no warp or walking route known from here'
    else
        s = '?'
    end
    if o.arrive and o.kind ~= 'here' and o.kind ~= 'walk' and not o.via and o.arrive >= 15 then
        s = s .. string.format(' (+%dy walk)', math.floor(o.arrive + 0.5))
    end
    if o.then_warp then   -- v5.32: Warp Ring / Warp home, then a warp there
        s = s .. ', then ' .. o.then_warp
    elseif o.then_mh then
        s = s .. ', then go into your Mog House and talk to ' .. o.then_mh
    elseif o.then_npc then
        s = s .. ', then talk to ' .. o.then_npc
    elseif o.via and o.kind ~= 'walk' then
        if o.hops == 1 then s = s .. ', then walk in'
        else s = s .. string.format(', then walk %d zones (via %s)', o.hops, zname(o.next)) end
    end
    if o.locked then s = s .. ' [LOCKED]' end
    if o.preferred then s = s .. ' [your way]' end   -- v5.33
    return s
end

-- ---------------------------------------------------------------------------
-- NPCs: nav_npcs.lua (server project data, read only while searching) +
-- data/npcs/<zone>.txt (every NPC / object AA has seen in game, v7.61: N.np_*)
-- ---------------------------------------------------------------------------
-- v5.33: warp NPCs AA has seen in zone z (Home Point #1 in Xarcabard [S] has
-- no spot in the warp data; after zoning it may not have loaded yet)
-- v7.61: from N.np_warps(): only the warp NPCs' spots stay in memory
seen_warps = function(z)
    local ok, W = pcall(N.np_warps)
    if not ok then return {} end
    local out = {}
    for name, p in pairs(W[tonumber(z)] or {}) do
        local mkey = map_of_npc(name, 'warp')
        if mkey and not (mkey == 'abyssea' and vc_not_abyssea(name, z)) then
            out[#out + 1] = {map = mkey, x = p[1], y = p[2]}
        end
    end
    return out
end
-- v5.30: an entrance's spot: where AA saw it, else the built-in spot
enter_spot = function(mkey, z)
    local b = ENTER_SPOTS[mkey .. ':' .. tostring(z)]
    if not b then return nil end
    local ok, W = pcall(N.np_warps)
    local p = ok and W[tonumber(z)] and W[tonumber(z)][b.name]
    if p then return {name = b.name, x = p[1], y = p[2], r = 25} end
    return b
end
local function npc_matches(hit, max)
    -- v5.18: an NPC matches by its name or by what it is ("mystery" -> the
    -- Gobbie Mystery Box NPCs; "tenshodo" -> NPCs in that quest ...)
    local chunk = loadfile(windower.addon_path .. 'nav_npcs.lua')
    local ok, list = pcall(chunk or function() return {} end)
    if not (ok and type(list) == 'table') then list = {} end
    local rows, desc_of = {}, {}
    for _, line in ipairs(list) do
        local name, z, x, y, d = line:match('^([^\t]+)\t(%d+)\t(%-?%d+)\t(%-?%d+)\t?([^\t]*)')   -- v7.61: a height may follow
        if name then
            if d == '' then d = nil end
            rows[#rows + 1] = {name, tonumber(z), tonumber(x), tonumber(y), d}
            if d and not desc_of[name] then desc_of[name] = d end
        end
    end
    local hits, have = {}, {}
    local function add(name, z, x, y, d)
        local k = name .. '\t' .. z
        if have[k] or not res.zones[z] or #hits >= max then return end
        have[k] = true
        hits[#hits + 1] = {name = name, zone = z, x = x, y = y, desc = d}
    end
    pcall(N.np_each, function(r, z)   -- seen in game first (v7.61: read from disk for this search only)
        local d = desc_of[r.name]
        if r.name ~= '???' and (hit(r.name) or (d and hit(d))) then add(r.name, z, math.floor(r.x + 0.5), math.floor(r.y + 0.5), d) end
    end)
    for _, r in ipairs(rows) do
        if hit(r[1]) or (r[5] and hit(r[5])) then add(r[1], r[2], r[3], r[4], r[5]) end
        if #hits >= max then break end
    end
    return hits
end

-- ---------------------------------------------------------------------------
-- search -> rows {label, section, opt, code}
-- ---------------------------------------------------------------------------
local function search_with(q, hit)
    local devs = devices_here()
    local zones, others = {}, {}
    for _, z in ipairs(ZLIST) do
        if hit(z.name) then
            local opts = route(z.id, nil, devs)
            if #opts == 0 then opts = {{kind = 'none', to = z.id, hops = 0, time = math.huge}} end
            zones[#zones + 1] = {label = z.name, opts = opts, code = '#z' .. z.id}
        end
    end
    local npcs = {}
    for _, n in ipairs(npc_matches(hit, 150)) do
        local tgt = {x = n.x, y = n.y}
        local opts = route(n.zone, nil, devs, tgt)
        if #opts == 0 then opts = {{kind = 'none', to = n.zone, hops = 0, time = math.huge}} end
        local what = n.desc and n.desc:match('^[^;]+') or nil   -- v5.18: "Gobbie Mystery Box"
        npcs[#npcs + 1] = {label = n.name .. (what and (' [' .. what:sub(1, 24) .. ']') or '') .. ' (' .. zname(n.zone) .. ')',
                           name = n.name, opts = opts, code = string.format('#n%d:%d:%d:%s', n.zone, n.x, n.y, n.name)}
    end
    -- v7.05: notorious monsters (aa_nms.lua, read for this search only)
    for _, e in ipairs(N.mob_matches and N.mob_matches(hit, 15) or {}) do   -- v7.23: any mob (first spawn spot)
        local p = e.spots[1]
        local opts = route(e.zone, nil, devs, {x = p.x, y = p.y})
        if #opts == 0 then opts = {{kind = 'none', to = e.zone, hops = 0, time = math.huge}} end
        npcs[#npcs + 1] = {label = 'mob ' .. e.name .. ' (' .. zname(e.zone) .. (e.lmin and string.format(', lv %d-%d', e.lmin, e.lmax) or '')
                           .. (#e.spots > 1 and (', ' .. #e.spots .. ' spots') or '') .. ')', name = e.name, opts = opts,
                           code = string.format('#n%d:%d:%d:%s', e.zone, p.x, p.y, e.name)}
    end
    for _, n in ipairs(N.nm_matches and N.nm_matches(hit, 20) or {}) do
        local opts = route(n.zone, nil, devs, {x = n.x, y = n.y})
        if #opts == 0 then opts = {{kind = 'none', to = n.zone, hops = 0, time = math.huge}} end
        npcs[#npcs + 1] = {label = 'NM ' .. n.name .. ' (' .. zname(n.zone) .. (n.spots > 1 and (', ' .. n.spots .. ' spots') or '') .. ')',
                           name = n.name, opts = opts, code = string.format('#n%d:%d:%d:%s', n.zone, n.x, n.y, n.name)}
    end
    local digits = q:find('%d') ~= nil   -- v5.63
    for i, lm in ipairs(LANDMARKS) do
        if hit(lm.label) and (not lm.num or digits) then
            local opts = route(nil, lm, devs)
            if #opts > 0 then others[#others + 1] = {label = lm.label, opts = opts, code = '#l' .. i} end
        end
    end
    local function rank(r)
        local n = (r.name or r.label):lower():gsub(' %(.*%)$', '')
        if n == q then return 0 elseif n:sub(1, #q) == q then return 1 end
        return 2
    end
    local function by(a, b)
        local ra, rb = rank(a), rank(b)
        if ra ~= rb then return ra < rb end
        local la, lb = a.opts[1].locked and 1 or 0, b.opts[1].locked and 1 or 0
        if la ~= lb then return la < lb end
        if a.opts[1].time ~= b.opts[1].time then return a.opts[1].time < b.opts[1].time end
        return a.label < b.label
    end
    table.sort(zones, by)
    table.sort(others, by)
    table.sort(npcs, by)
    -- the same place from two warp systems (HP and WP Auction House ...): keep the fastest
    local kept, seen = {}, {}
    for _, r in ipairs(others) do
        if not seen[r.label] then seen[r.label] = true; kept[#kept + 1] = r end
    end
    others = kept
    local rows = {}
    -- v6.14: one place found: every way to it, one line each
    if #zones == 0 and #others == 1 and #npcs == 0 then
        local lm = LANDMARKS[tonumber(others[1].code:match('^#l(%d+)$'))]
        local all = lm and route(nil, lm, devs, nil, true) or others[1].opts
        if #all == 0 then all = others[1].opts end
        for _, o in ipairs(all) do
            rows[#rows + 1] = {label = others[1].label, section = 'other', opt = o, code = others[1].code}
        end
        return rows
    end
    if #zones == 1 and #others == 0 and #npcs == 0 then
        local said = {}   -- v6.88: the same way twice (two Home Points side by side) once
        for _, o in ipairs(zones[1].opts) do
            local how = opt_how(o)
            if not said[how] then
                said[how] = true
                rows[#rows + 1] = {label = zones[1].label, section = 'zone', opt = o, code = zones[1].code}
            end
        end
    elseif #zones == 1 then
        -- v6.88 (Mark, 12-26: "when using 'aa nav toraim' I was not given the
        -- option for the survival guide (book)"): "toraim" also found a zone
        -- line and a door, so only the fastest way to Toraimarai Canal showed.
        -- One zone among other hits: every way to the zone (same text once),
        -- then the other places.
        local said = {}
        for _, o in ipairs(zones[1].opts) do
            local how = opt_how(o)
            if not said[how] then
                said[how] = true
                rows[#rows + 1] = {label = zones[1].label, section = 'zone', opt = o, code = zones[1].code}
            end
        end
        for _, r in ipairs(others) do rows[#rows + 1] = {label = r.label, section = 'other', opt = r.opts[1], code = r.code} end
        for _, r in ipairs(npcs) do rows[#rows + 1] = {label = r.label, section = 'npc', opt = r.opts[1], code = r.code} end
    else
        for _, r in ipairs(zones) do rows[#rows + 1] = {label = r.label, section = 'zone', opt = r.opts[1], code = r.code} end
        for _, r in ipairs(others) do rows[#rows + 1] = {label = r.label, section = 'other', opt = r.opts[1], code = r.code} end
        for _, r in ipairs(npcs) do rows[#rows + 1] = {label = r.label, section = 'npc', opt = r.opts[1], code = r.code} end
    end
    return rows
end
-- v7.56 (Mark, 12-27: "//aa nav ashrad" took him to Bashraf in Bastok Markets --
-- "ashr" is in it -- instead of Asrahd): is q the name (or, one word typed, one
-- of its words) with letters swapped, missing, extra or wrong? The first letter
-- must be right. lim 1: the same letters in another order, or one slip; 2: two.
function N.near_name(q, name, lim)
    local function near(a, b)
        local la, lb = #a, #b
        if a:byte(1) ~= b:byte(1) or math.abs(la - lb) > lim then return false end
        if la == lb then
            local c = {}
            for i = 1, la do
                local x, y = a:byte(i), b:byte(i)
                c[x] = (c[x] or 0) + 1
                c[y] = (c[y] or 0) - 1
            end
            local same = true
            for _, v in pairs(c) do if v ~= 0 then same = false; break end end
            if same then return true end
        end
        if lim > 1 and la < 6 then return false end
        local p2, p1 = nil, {}   -- letters to change (a swap of two neighbours = 1)
        for j = 0, lb do p1[j] = j end
        for i = 1, la do
            local r, low = {[0] = i}, i
            for j = 1, lb do
                local v = math.min(p1[j] + 1, r[j - 1] + 1, p1[j - 1] + (a:byte(i) == b:byte(j) and 0 or 1))
                if i > 1 and j > 1 and a:byte(i) == b:byte(j - 1) and a:byte(i - 1) == b:byte(j) then v = math.min(v, p2[j - 2] + 1) end
                r[j] = v
                if v < low then low = v end
            end
            if low > lim then return false end
            p2, p1 = p1, r
        end
        return p1[lb] <= lim
    end
    if near(q, name) then return true end
    if not q:find(' ') and select(2, name:gsub('%s+', ' ')) < 4 then   -- not the long descriptions
        for w in name:gmatch("[%a'%-]+") do if #w >= 4 and near(q, w) then return true end end
    end
    return false
end
-- v5.12: the name as typed; nothing found -> every word's first 4 letters
-- (a typo later in a word: "ghebi damonohe" finds Ghebi Damomohe)
local function search(q)
    q = (q or ''):lower():gsub('^%s+', ''):gsub('%s+$', '')
    if q == '' then return {} end
    local rows = search_with(q, function(name) return name:lower():find(q, 1, true) ~= nil end)
    if #rows > 0 then return rows end
    if #q >= 5 then   -- v7.56: a slip in the spelling ("ashrad" -> Asrahd, not Bashraf)
        for lim = 1, 2 do
            rows = search_with(q, function(name) return N.near_name(q, name:lower(), lim) end)
            if #rows > 0 then return rows end
        end
    end
    local parts = {}
    for w in q:gmatch('%S+') do parts[#parts + 1] = w:sub(1, 4) end
    return search_with(q, function(name)
        local n = name:lower()
        for _, w in ipairs(parts) do if not n:find(w, 1, true) then return false end end
        return true
    end)
end

-- "#z117", "#l12" or a name -> best option, label (party lines)
local function best_for(q)
    q = q or ''
    local rn = q:match('^#r(.+)$')   -- v6.82: the best way to join a recorded route
    if rn and N.rt_pick then return N.rt_pick(rn) end
    local z = q:match('^#z(%d+)$')
    if z then return route(tonumber(z))[1], zname(tonumber(z)) end
    local nz, nx, ny, nn = q:match('^#n(%d+):(%-?%d+):(%-?%d+):?(.*)$')
    if nz then
        nz = tonumber(nz)
        local label = (nn and nn ~= '') and (nn .. ' (' .. zname(nz) .. ')') or (zname(nz) .. ' (NPC spot)')
        return route(nz, nil, nil, {x = tonumber(nx), y = tonumber(ny)})[1], label
    end
    local l = q:match('^#l(%d+)$')
    if l then
        local lm = LANDMARKS[tonumber(l)]
        if not lm then return nil, q end
        return route(nil, lm, nil, nil, true)[1], lm.label   -- v6.14: every way
    end
    local rows = search(q)
    if #rows == 0 then return nil, q end
    return rows[1].opt, rows[1].label
end

-- v5.12: the code (#z / #l / #n) behind a party / tell target
local function code_for(q)
    if q:match('^#[zl]%d+$') or q:match('^#n%d+:') or q:match('^#r.+$') then return q end
    local rows = search(q)
    return rows[1] and rows[1].code or nil
end

-- ---------------------------------------------------------------------------
-- the list (texts box; click a line)
-- ---------------------------------------------------------------------------
local hl_hide_fn = nil   -- v5.19: set once the highlight bar exists
-- v5.31: rows drawn the craft GUI way: every clickable line is its own box
-- (dark blue-grey, light text); the one under the mouse gets a lighter box
-- (+50) and white text. The window (N.gui) gives the size and background.
local ROW_BG, ROW_TEXT, ROW_HOVER_TEXT = {24, 24, 36}, {225, 225, 225}, {255, 255, 255}
local ROW_LOCKED = {140, 140, 140}
local ROW_HOT_TEXT = {255, 210, 90}   -- v5.49: aa trade's suggested exchange
N.row_objs = {}
local function row_obj(i)
    local t = N.row_objs[i]
    if not t then
        local g = opt('gui')
        t = texts.new('', {
            pos = {x = 0, y = 0},
            bg = {alpha = 255, red = ROW_BG[1], green = ROW_BG[2], blue = ROW_BG[3], visible = true},
            text = {font = g.font, size = g.size, red = ROW_TEXT[1], green = ROW_TEXT[2], blue = ROW_TEXT[3],
                    stroke = {width = 1, alpha = 160, red = 0, green = 0, blue = 0}},
            flags = {draggable = false},
            padding = 0,
        })
        N.row_objs[i] = t
    end
    return t
end
local function rows_hide()
    for _, t in pairs(N.row_objs) do t:hide() end
end
local function gui_close()
    if N.gui then N.gui:hide() end
    rows_hide()
    if hl_hide_fn then hl_hide_fn() end
    N.rows, N.gui_lines = nil, {}
end
local function cs(r, g, b, s) return string.format('\\cs(%d,%d,%d)%s\\cr', r, g, b, s) end
local function gui_show(q, rows, page)
    local g = opt('gui')
    if not N.gui then
        N.gui = texts.new('', {
            pos = {x = g.x, y = g.y},
            bg = {alpha = 215, red = 10, green = 12, blue = 20, visible = true},
            text = {font = g.font, size = g.size, red = 235, green = 235, blue = 235,
                    stroke = {width = 1, alpha = 160, red = 0, green = 0, blue = 0}},
            flags = {draggable = false},
            padding = 3,
        })
    end
    local lines, map, plain = {}, {}, {}
    local function line(s, row, p) lines[#lines + 1] = s; map[#lines] = row; plain[#lines] = p end
    -- v5.21: the title line is the close button ([X])
    local title = rows.title or string.format(' AA nav "%s"   left-click: go   right-click: whole party        [X] close ', q)
    line(cs(255, 210, 90, title), {close = true}, title)
    -- v5.20: pages of max_rows lines; mouse wheel / the << >> line / aa nav next|prev
    local maxr = math.max(1, tonumber(opt('max_rows')) or 14)
    local pages = math.max(1, math.ceil(#rows / maxr))
    page = math.min(math.max(1, page or 1), pages)
    local first, last = (page - 1) * maxr + 1, math.min(#rows, page * maxr)
    local section = nil
    local hot = {}   -- v5.49: aa trade rows (text = the line, info = not clickable, hot = suggested)
    for i = first, last do
        local r = rows[i]
        if r.text then
            if r.info then
                line(cs(r.head and 120 or 200, r.head and 200 or 200, r.head and 255 or 200, r.text), nil, r.text)
            else
                line(r.text, r, r.text)
                if r.hot then hot[#lines] = true end
            end
        elseif r.section ~= section then
            section = r.section
            line(cs(120, 200, 255, section == 'zone' and ' Zones' or section == 'npc' and ' NPCs'
                                   or ' Other matches (places in a zone)'))
        end
        if not r.text then
        local o = r.opt
        local s = string.format(' %2d  %-50s %-6s %-8s %s ', i, r.label:sub(1, 50), opt_tag(o), fmt_time(o.time), opt_how(o))
        local p = s
        if o.locked then s = cs(140, 140, 140, s) end
        line(s, r, p)
        end
    end
    if pages > 1 then
        local pl = string.format(' %s  page %d of %d (%d found)  %s    mouse wheel / click << >> / aa nav next | prev ',
            page > 1 and '<< prev' or '       ', page, pages, #rows, page < pages and 'next >>' or '       ')
        line(cs(255, 210, 90, pl), {pager = true}, pl)
    end
    -- v5.31: every line the same width, so the row boxes line up
    local wmax = 0
    for i = 1, #lines do
        local v = plain[i] or lines[i]:gsub('\\cs%(%d+,%d+,%d+%)', ''):gsub('\\cr', '')
        plain[i] = plain[i] or v
        if #v > wmax then wmax = #v end
    end
    local padded = {}
    for i = 1, #lines do
        local pad = string.rep(' ', wmax - #plain[i])
        lines[i] = lines[i] .. pad
        padded[i] = plain[i] .. pad
    end
    N.gui_q, N.gui_page, N.gui_pages = q, page, pages
    N.gui_text, N.gui_plain, N.hover_li = lines, padded, nil
    N.gui:text(table.concat(lines, '\n'))
    N.gui_lines, N.gui_count = map, #lines
    N.rows = rows
    N.gui_locked, N.gui_hot = {}, hot
    for i, r in pairs(map) do if r and r.opt and r.opt.locked then N.gui_locked[i] = true end end
    N.rows_dirty = true
    N.gui:show()
end
-- v5.20: another page of the list
local function gui_page(step)
    if not (N.gui and N.rows and N.gui_pages and N.gui_pages > 1) then return false end
    local p = math.min(math.max(1, (N.gui_page or 1) + step), N.gui_pages)
    if p == N.gui_page then return true end
    local party = N.gui_party
    gui_show(N.gui_q, N.rows, p)
    N.gui_party = party
    if hl_hide_fn then hl_hide_fn() end
    return true
end

-- v5.17: the line under the mouse is highlighted; v5.19: as a coloured bar
-- behind the line (a Windower prim the size of one line), plus a > in front
local HL = 'aa_nav_hl'
local hl_made = false
local function hl_hide()
    if hl_made then windower.prim.set_visibility(HL, false) end
end
-- v5.31: the craft GUI look -- one box per clickable row; under the mouse
-- the box lights up (+50) and the text turns white. Title / section / page
-- lines stay on the window background.
local CLOSE_BG, CLOSE_TEXT, CLOSE_HOVER_TEXT = {170, 20, 20}, {255, 255, 255}, {255, 225, 60}   -- v5.40: craft's red button
local function row_style(i)
    if i == 1 or i == 'close' then   -- v5.40: the title line's [X] close button
        local t = N.row_objs.close
        if not t then return end
        if N.hover_li == 1 then
            t:bg_color(math.min(255, CLOSE_BG[1] + 50), math.min(255, CLOSE_BG[2] + 50), math.min(255, CLOSE_BG[3] + 50))
            t:color(CLOSE_HOVER_TEXT[1], CLOSE_HOVER_TEXT[2], CLOSE_HOVER_TEXT[3])
        else
            t:bg_color(CLOSE_BG[1], CLOSE_BG[2], CLOSE_BG[3])
            t:color(CLOSE_TEXT[1], CLOSE_TEXT[2], CLOSE_TEXT[3])
        end
        return
    end
    local t = N.row_objs[i]
    if not t then return end
    local hot = (i == N.hover_li)
    local bg = ROW_BG
    if hot then
        t:bg_color(math.min(255, bg[1] + 50), math.min(255, bg[2] + 50), math.min(255, bg[3] + 50))
        t:color(ROW_HOVER_TEXT[1], ROW_HOVER_TEXT[2], ROW_HOVER_TEXT[3])
    else
        t:bg_color(bg[1], bg[2], bg[3])
        local c = (N.gui_locked and N.gui_locked[i]) and ROW_LOCKED or (N.gui_hot and N.gui_hot[i]) and ROW_HOT_TEXT or ROW_TEXT
        t:color(c[1], c[2], c[3])
    end
end
-- lay the row boxes over the window's lines (again whenever it moved / changed)
local function rows_layout()
    if not (N.gui and N.gui_text and N.gui:visible()) then return end
    local px, py = N.gui:pos()
    local w, h = N.gui:extents()
    local n = N.gui_count or 0
    if n == 0 or not h or h <= 0 then return end
    local key = px .. ',' .. py .. ',' .. h
    if not N.rows_dirty and key == N.rows_key then return end
    N.rows_dirty, N.rows_key = false, key
    local lh = h / n
    local used = {}
    for i = 1, n do
        local r = N.gui_lines[i]
        if r and not r.close and not r.pager then
            local t = row_obj(i)
            t:text(N.gui_plain[i])
            t:pos(math.floor(px + 0.5), math.floor(py + (i - 1) * lh + 0.5))
            row_style(i)
            t:show()
            used[i] = true
        end
    end
    -- v5.40: [X] close on the title line as its own button (lights up under the mouse)
    local r1, p1 = N.gui_lines[1], N.gui_plain[1]
    local cs_at = (r1 and r1.close and p1) and p1:find('[X] close', 1, true)
    if cs_at and w and w > 0 and #p1 > 0 then
        local t = row_obj('close')
        t:text('[X] close')
        t:pos(math.floor(px + (cs_at - 1) * (w / #p1) + 0.5), math.floor(py + 0.5))
        row_style('close')
        t:show()
        used.close = true
    end
    for i, t in pairs(N.row_objs) do if not used[i] then t:hide() end end
end
N.rows_layout = rows_layout
local function gui_hover(li)
    if not (N.gui and N.gui_text) or li == N.hover_li then return end
    local old = N.hover_li
    N.hover_li = li
    if old then row_style(old) end
    if li then row_style(li) end
end
windower.register_event('unload', function()
    if hl_made then windower.prim.delete(HL) end
    for _, t in pairs(N.row_objs) do t:destroy() end
end)
hl_hide_fn = hl_hide

-- ---------------------------------------------------------------------------
-- doing the warp (a port of SuperWarp's menu runner)
-- ---------------------------------------------------------------------------
local function tell_ctx(ctx, text)
    if ctx and ctx.reply then ctx.reply(text) else windower.add_to_chat(207, '[AA] ' .. text) end
end

local function set_target(index)
    local player = windower.ffxi.get_mob_by_target('me')
    local target = windower.ffxi.get_mob_by_index(index)
    if not (player and target) then return end
    packets.inject(packets.new('incoming', 0x058, {
        ['Player'] = player.id, ['Target'] = target.id, ['Player Index'] = player.index}))
end

-- close whatever menu is open (SuperWarp's reset)
local function release_menu(c)
    windower.packets.inject_incoming(0x052, string.char(0, 0, 0, 0, 0, 0, 0, 0))
    windower.packets.inject_incoming(0x052, string.char(0, 0, 0, 0, 1, 0, 0, 0))
    if c and c.menu and c.npc_id then
        windower.packets.inject_incoming(0x052, ('ICHC'):pack(0, 2, c.menu, 0))
        windower.packets.inject_incoming(0x052, string.char(0, 0, 0, 0, 1, 0, 0, 0))
        local pk = packets.new('outgoing', 0x05B)
        pk['Target'] = c.npc_id
        pk['Option Index'] = 0
        pk['_unknown1'] = 16384
        pk['Target Index'] = c.npc_index
        pk['Automated Message'] = false
        pk['_unknown2'] = 0
        pk['Zone'] = zone_id()
        pk['Menu ID'] = c.menu
        packets.inject(pk)
    end
end

local start_device   -- forward

local function fail(c, why)
    if N.cur == c then N.cur = nil end
    if N.pending and N.pending.c == c then N.pending = nil end
    tell_ctx(c.ctx, my_name() .. ': nav failed -- ' .. why)
end

local function retry_or_fail(c, why)
    release_menu(c)
    if N.cur == c then N.cur = nil end
    if (c.retries or 0) < 1 then
        say(why .. ' -- trying once more.')
        coroutine.schedule(function() start_device(c.opt, c.ctx, (c.retries or 0) + 1) end, 2)
    else
        fail(c, why .. '.')
    end
end

local function next_action()
    local c = N.cur
    if not (c and c.running) then return end
    c.step_t = os.clock()   -- v8.53: the menu watchdog
    local a = c.queue[c.i]
    if a == nil then
        dbg('all warp steps sent')
        c.running = false
        N.cur = nil
        if c.on_done then   -- v5.32: a step that doesn't move you (bought a key item)
            if N.pending and N.pending.c == c then N.pending.t = os.clock() end
            return c.on_done()
        end
        if not (c.last and c.last.expecting_zone) then
            if N.pending and N.pending.c == c then N.pending = nil end
            tell_ctx(c.ctx, my_name() .. ': at ' .. c.label .. '.')
            if N.on_same_zone_done then N.on_same_zone_done() end   -- v5.31: then find the NPC
        end
        return
    end
    if a.wait_packet then
        if not a.waiting then
            a.waiting = true
            local i = c.i
            coroutine.schedule(function()
                if N.cur == c and c.i == i and a.wait_packet then
                    dbg(string.format('no answer 0x%03X (step %d %s)', a.wait_packet, i, tostring(a.description)))
                    retry_or_fail(c, 'the warp menu did not answer')
                end
            end, a.timeout or 3)
        end
        return
    end
    if a.delay and a.delay > 0 then
        local d = a.delay
        a.delay = nil
        coroutine.schedule(next_action, d)
        return
    end
    if a.packet then
        dbg('step ' .. c.i .. ': ' .. tostring(a.description))
        packets.inject(a.packet)
        c.i = c.i + 1
        c.last = a
        if a.message then say(a.message) end
        return next_action()
    end
    if a.fn then
        local ok, cont = pcall(a.fn, a.incoming_packet)
        c.i = c.i + 1
        c.last = a
        if ok and cont then return next_action() end
        release_menu(c)
        return fail(c, 'warp step failed' .. (ok and '' or (': ' .. tostring(cont))))
    end
    c.i = c.i + 1
    return next_action()
end

-- v8.53 (Mark, 12-29 01:33: "something stuck in the client.. I can't exit through the
-- maw, can't use warp ring" / "cant even shut down.. will have to kill the client"):
-- the Veridical Conflux #07 warp at 01:27:58 sent "same-zone move request" but never
-- "complete menu" -- the game still had you in its menu. A warp's steps that stop
-- for 6 s now end the menu (0x05B cancel + the release), as does unloading AA with
-- one open; aa unstick ends the last menu AA opened by hand.
function N.menu_release_last(why)
    local L = N.LAST_MENU
    local c = N.cur
    if c and c.menu then release_menu(c)
    elseif L then release_menu({menu = L.menu, npc_id = L.npc_id, npc_index = L.npc_index})
    else release_menu(nil) end
    if c then
        c.running = false
        if N.cur == c then N.cur = nil end
        if N.pending and N.pending.c == c then N.pending = nil end
    end
    dbg('menu released (' .. tostring(why) .. ')')
end
windower.register_event('prerender', function()
    local c = N.cur
    if not (c and c.running and c.step_t) then return end
    if os.clock() - c.step_t > 6 then
        c.step_t = nil
        N.menu_release_last('warp steps stopped 6 s at step ' .. tostring(c.i))
        tell_ctx(c.ctx, my_name() .. ': the warp menu stopped half way -- closed it so you can move (' .. tostring(c.label) .. ').')
    end
end)
windower.register_event('unload', function()
    if N.cur and N.cur.running then pcall(N.menu_release_last, 'unload') end
end)
-- v7.75: AA got there but the warp NPC is still out of reach: walk on to it
-- (once per option), on the mesh when the zone has one
function N.rearm_walk(o, ctx)
    if N.armed or o.rearmed then return false end
    local mob = resolve_dev(o)
    if not (mob and tonumber(mob.x)) then return false end
    o.rearmed = true
    local a = {o = o, ctx = ctx, label = (o.entry and o.entry.label) or dev_name(o), t_end = os.clock() + 90,
               walk = true, best = math.huge, best_t = os.clock()}
    N.armed = a
    tell_ctx(ctx, string.format('%s: %s is farther than it looked -- walking on to it.', my_name(), mob.name))
    if N.mesh and N.mesh() and N.mesh().has(zone_id()) then
        a.mesh_wait = true
        N.mesh_detour({x = mob.x, y = mob.y, z = tonumber(mob.z)}, 'to the ' .. mob.name, nil, function(w)
            if N.armed ~= a then return end
            a.mesh_wait = nil
            a.best, a.best_t = math.huge, os.clock()
            if w and #w > 0 then a.path, a.pi, a.meshw = w, 1, true end
        end)
    end
    return true
end
start_device = function(o, ctx, retries)
    if N.cur then return tell_ctx(ctx, my_name() .. ': a warp is already running.') end
    local mob = windower.ffxi.get_mob_by_index(o.dev.mob.index)
    if not (mob and mob.valid_target and mob.id) then return tell_ctx(ctx, my_name() .. ': the warp NPC is gone.') end
    local d = math.sqrt(mob.distance or 0)
    local me_m = windower.ffxi.get_mob_by_target('me')   -- v7.75: from where you both stand
    if me_m and tonumber(me_m.x) and tonumber(mob.x) and not (mob.x == 0 and mob.y == 0) then
        d = math.sqrt((me_m.x - mob.x) ^ 2 + (me_m.y - mob.y) ^ 2)
    end
    if d > opt('device_range') then
        if not retries and N.rearm_walk and N.rearm_walk(o, ctx) then return end   -- v7.75: walk on to it
        return tell_ctx(ctx, my_name() .. string.format(': %s is %dy away.', mob.name, math.floor(d + 0.5)))
    end
    N.gen = N.gen + 1
    local c = {gen = N.gen, type = o.map, npc = mob, activity_settings = o.entry.data or {}, zone = o.entry.zone_name,
               sub_zone = o.entry.sub, sub_cmd = o.sub_cmd, args = {}, poked_npc_id = mob.id, poked_npc_index = mob.index,
               ctx = ctx, opt = o, retries = retries or 0, label = o.entry.label, running = false}
    N.cur = c
    N.pending = {c = c, ctx = ctx, label = o.entry.label, to = o.to, learn_key = o.learn_key, from = zone_id(), t = os.clock()}
    windower.ffxi.run(false)
    if N.mounted and N.mounted() then N.dismount_wait() end   -- v6.42
    -- v8.67 (Mark, 12-29 03:18: "it wasn't able to interact with the vertical conflux 7 all
    -- the way, so I did it"): Invisible from the walk was still on -- nothing can be talked
    -- to or traded with while invisible. Off before talking to any warp NPC / device
    if N.no_invis then N.no_invis() end
    set_target(mob.index)
    coroutine.sleep(0.2)
    for try = 1, 3 do
        if N.cur ~= c or c.caught then return end
        dbg('talking to ' .. mob.name .. ' (try ' .. try .. ')')
        packets.inject(packets.new('outgoing', 0x01A, {
            ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
        coroutine.sleep(try == 1 and 1.5 or 1.75)
    end
    if N.cur == c and not c.caught then fail(c, mob.name .. ' did not answer.') end
end

-- menus: ours are answered by packets (and never drawn); every warp menu's unlock bits are kept
windower.register_event('incoming chunk', function(id, data, modified, injected, blocked)
    if injected then return end
    local c = N.cur
    if c and c.running then
        local a = c.queue[c.i]
        if a and a.wait_packet == id then
            local okp = (id == 0x05C) or (id == 0x052 and data:unpack('b4', 5) ~= 2)
            if id == 0x05B then
                local pp = packets.parse('incoming', data)
                local my = windower.ffxi.get_mob_by_target('me')
                okp = my and pp['ID'] == my.id
            end
            if okp then
                a.wait_packet = nil
                a.incoming_packet = packets.parse('incoming', data)
                coroutine.schedule(next_action, 0)
            end
        end
        if id == 0x052 and data:unpack('b4', 5) == 2 then   -- event skipped (hit, moved ...)
            coroutine.schedule(function() retry_or_fail(c, 'the warp was interrupted') end, 0)
        end
    end
    if id ~= 0x034 and id ~= 0x032 then return end
    local p = packets.parse('incoming', data)
    pcall(record_params, p)
    if not c then return end
    if c.running then return true end   -- no second menu over ours
    if c.caught then return end
    c.caught = true
    c.menu, c.npc_id, c.npc_index = p['Menu ID'], p['NPC'], p['NPC Index']
    N.LAST_MENU = {menu = c.menu, npc_id = c.npc_id, npc_index = c.npc_index, t = os.clock()}   -- v8.53: aa unstick
    c.step_t = os.clock()
    if c.poked_npc_id ~= p['NPC'] then
        dbg('menu from another NPC (' .. tostring(p['NPC']) .. ') -- stopping')
        coroutine.schedule(function() release_menu(c); fail(c, 'a different NPC answered.') end, 0.5)
        return true
    end
    local zone = zone_id()
    if c.type == 'transport' then
        -- v5.11: a zone-moving NPC: answer with the remembered / scripted choice,
        -- or (first time, conditions in its script) show the menu and learn
        local tr = c.opt.tr
        local L = N.learned[tr_key(tr)]
        if type(L) ~= 'table' and tr.mh then   -- v5.33: the same moogle menu learned in another town
            for k, v in pairs(N.learned) do
                if type(v) == 'table' and v.menu == p['Menu ID'] and tostring(k):match('^npc:%d+:' .. tr.name:gsub('%p', '%%%0') .. ':' .. tostring(tr.to) .. '$') then L = v; break end
            end
        end
        -- v5.32: a key item to buy first (Kupofried's medallion)
        local need = NEED_KI[tr.zone .. ':' .. tr.name]
        local buying = false
        if need and not has_ki(need.id) then
            local Lb, Bb = N.learned[tr_key(tr) .. ':buy'], N.learned['buy:' .. tr.zone .. ':' .. tr.name]
            if type(Lb) == 'table' then L = Lb
            elseif type(Bb) == 'table' then L, buying = Bb, true
            else L = nil end
        end
        local steps = nil
        if type(L) == 'table' and L.menu == p['Menu ID'] then
            steps = (type(L.seq) == 'string' and L.seq ~= '') and seq_parse(L.seq) or {{menu = L.menu, opt = L.opt, unk = L.unk, auto = false}}
        elseif not need and tr.auto and tr.menu == p['Menu ID'] then
            steps = {{menu = tr.menu, opt = tr.option, unk = tr.unk or 0, auto = false}}
        end
        if steps and #steps > 0 then
            c.queue = {}
            for i, st in ipairs(steps) do
                local pk = packets.new('outgoing', 0x05B)
                pk['Target'] = c.npc_id
                pk['Option Index'] = st.opt
                pk['_unknown1'] = st.unk or 0
                pk['Target Index'] = c.npc_index
                pk['Automated Message'] = st.auto and true or false
                pk['_unknown2'] = 0
                pk['Zone'] = zone
                pk['Menu ID'] = st.menu or p['Menu ID']
                c.queue[#c.queue + 1] = {packet = pk, delay = (i == 1) and 0.3 or 1, expecting_zone = (i == #steps) and not buying,
                                         description = 'choose option ' .. tostring(st.opt)}
            end
            if buying then   -- bought, no zone change: wait for the key item, then talk again to go in
                c.on_done = function()
                    coroutine.schedule(function()
                        local t0 = os.clock()
                        while os.clock() - t0 < 8 and not has_ki(need.id) do coroutine.sleep(0.5) end
                        if not has_ki(need.id) then return fail(c, need.name .. ' did not show up after buying') end
                        tell_ctx(c.ctx, my_name() .. ': bought ' .. need.name .. ' -- going in.')
                        start_device(c.opt, c.ctx)
                    end, 1)
                end
            end
            c.i, c.running = 1, true
            coroutine.schedule(next_action, 0)
            return true
        end
        N.cur = nil
        if N.pending then N.pending.t = os.clock() + 120 end   -- the player is choosing
        coroutine.schedule(function()
            if tr.exit then   -- v5.23: a way out: the goal carries on after the zone change
                tell_ctx(c.ctx, string.format('%s: pick where %s should take you; AA remembers it and carries on from there.', my_name(), tr.name))
            elseif need and not has_ki(need.id) then   -- v5.32
                tell_ctx(c.ctx, string.format('%s: first time with %s -- buy %s (%d gil), then pick %s; AA remembers both.',
                    my_name(), tr.name, need.name, need.gil or 0, zname(tr.to)))
            else
                tell_ctx(c.ctx, string.format('%s: first time with %s -- pick %s%s; AA remembers it.',
                    my_name(), tr.name, zname(tr.to), tr.garden and ' (not "return from whence you came")' or ''))
            end
        end, 0)
        return   -- the menu shows
    end
    local map = N.maps[c.type]
    if map.validate then
        local okv, msg = pcall(map.validate, p['Menu ID'], zone, c, p, SW)
        if okv and msg then
            coroutine.schedule(function() release_menu(c); fail(c, tostring(msg)) end, 0)
            return true
        end
    end
    -- Survival Guides: gil first, tabs only when short on gil (or nav.use_tabs = true)
    SW.use_tabs_at_survival_guides = false
    if c.type == 'survivalguides' and type(p['Menu Parameters']) == 'string' then
        local gil = p['Menu Parameters']:unpack('I', 9) or 0
        local valor = p['Menu Parameters']:unpack('H', 7) or 0
        SW.use_tabs_at_survival_guides = (opt('use_tabs') == true) or (gil < 200 and valor >= 10)
        if SW.use_tabs_at_survival_guides then say('using tabs (' .. (opt('use_tabs') == true and 'nav.use_tabs' or 'under 200 gil') .. ').') end
    end
    local build = c.sub_cmd and map.sub_commands and map.sub_commands[c.sub_cmd] or map.build_warp_packets
    -- v8.61 (Mark, 12-29 02:54: "still not teleporting"): Horst's menu is not the one the
    -- warp data was written for -- AA's packets went out (02:54:36) and nothing moved you.
    -- The answers you gave by hand ("mapseq:<map>:<NPC>:<place>") are sent instead; at
    -- Horst with none kept yet, the menu stays open for you to pick once (AA learns them).
    do
        local nm = c.npc and c.npc.name or ''
        local ls = N.learned and N.learned['mapseq:' .. tostring(c.type) .. ':' .. nm .. ':' .. tostring(c.zone)]
        if type(ls) == 'string' and ls ~= '' then
            local steps = seq_parse(ls)
            local qq = {}
            for i, st in ipairs(steps) do
                local pk = packets.new('outgoing', 0x05B)
                pk['Target'], pk['Target Index'] = c.npc_id, c.npc_index
                pk['Option Index'], pk['_unknown1'] = st.opt, st.unk
                pk['Automated Message'], pk['_unknown2'] = st.auto, 0
                pk['Zone'], pk['Menu ID'] = zone, p['Menu ID']
                qq[#qq + 1] = {packet = pk, delay = (i == 1) and 2 or 0.7, expecting_zone = (i == #steps) and not st.auto or nil,
                    description = string.format('your answer %d (option %d)', i, st.opt)}
            end
            dbg(string.format('warp: %s -> %s by your answers %s', nm, tostring(c.zone), ls))
            c.queue, c.i, c.running = qq, 1, true
            coroutine.schedule(next_action, 0)
            return true
        elseif nm == 'Horst' then
            N.cur, N.HORST_PICK = nil, os.clock()
            if N.pending then N.pending.t = os.clock() + 120 end
            coroutine.schedule(function()
                for _ = 1, 3 do windower.add_to_chat(167, string.format('[AA] !!! pick %s in Horst\'s menu by hand once -- AA learns your answers and does it itself after that !!!', tostring(c.zone))) end
            end, 0)
            return   -- the menu shows
        end
    end
    local okb, q = pcall(build, c, zone, p, SW)
    if not okb or type(q) ~= 'table' then
        coroutine.schedule(function() release_menu(c); fail(c, 'could not build the warp: ' .. tostring(q)) end, 0)
        return true
    end
    c.queue, c.i, c.running = q, 1, true
    if #q == 1 and q[1].description == 'cancel menu' then
        -- the map code only cancels (locked / no gil ...): its message says why
        c.label = c.label .. ' (cancelled)'
    end
    coroutine.schedule(next_action, 0)
    return true
end)

-- v5.11: what the player picks at a zone-moving NPC (by nav or by hand) --
-- learned when a zone change follows within 30s
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if id ~= 0x05B or injected then return end
    local p = packets.parse('outgoing', data)
    local mob = p['Target Index'] and windower.ffxi.get_mob_by_index(p['Target Index'])
    if not (mob and type(mob.name) == 'string' and mob.name ~= '') then return end
    if mob.spawn_type == 13 or mob.name == my_name() or (N.pcs and N.pcs[mob.name]) then return end   -- v6.14: a player, not an NPC
    -- v5.22: any NPC / object (Mog House moogle, Mog Dinghy, Adoulin NPCs ...),
    -- except the warp systems nav already drives with their own packets
    local z = zone_id()
    local wm = map_of_npc(mob.name, 'warp')
    if wm == 'abyssea' and mob.name:sub(1, 17) == 'Veridical Conflux' then   -- v5.32: not inside Abyssea = not its warp
        local am = N.maps.abyssea
        if not (am and am.abyssea_zones and am.abyssea_zones:contains(z)) then wm = nil end
    end
    if wm and not injected then   -- v8.33; v8.61: + every answer of that menu, to replay it
        local mc = N.mapchoice
        if not (mc and mc.name == mob.name and mc.zone == z and os.clock() - mc.t < 120) then
            mc = {map = wm, name = mob.name, zone = z, seq = {}}
            N.mapchoice = mc
        end
        mc.t = os.clock()
        mc.seq[#mc.seq + 1] = {menu = p['Menu ID'], opt = p['Option Index'], unk = p['_unknown1'], auto = p['Automated Message'] and true or false}
    end
    if wm or map_of_npc(mob.name, 'enter') or map_of_npc(mob.name, 'exit') then return end
    -- v5.32: every step of this menu (an "update" step like buying, then the
    -- final choice), so a menu of several steps can be replayed
    local ses = N.menu_ses
    if not ses or ses.idx ~= p['Target Index'] or os.clock() - ses.t > 120 then
        local need = NEED_KI[z .. ':' .. mob.name]
        local hk = nil
        if need then hk = has_ki(need.id) end
        ses = {idx = p['Target Index'], seq = {}, t = os.clock(), had_ki = hk}
        N.menu_ses = ses
    end
    ses.seq[#ses.seq + 1] = {menu = p['Menu ID'], opt = p['Option Index'], unk = p['_unknown1'] or 0, auto = p['Automated Message'] and true or false}
    if p['Automated Message'] then return end
    N.choice = {name = mob.name, zone = z, menu = p['Menu ID'], opt = p['Option Index'], unk = p['_unknown1'] or 0,
                x = tonumber(mob.x) and math.floor(mob.x + 0.5), y = tonumber(mob.y) and math.floor(mob.y + 0.5),
                mh = in_mog_house(), t = os.clock(), seq = ses.seq, had_ki = ses.had_ki}

    N.menu_ses = nil   -- a final choice closes the menu
    -- v5.32: a choice that sells the key item (no zone change): learned once it shows up
    local need = NEED_KI[z .. ':' .. mob.name]
    if need and not ses.had_ki then
        N.buy_watch = {key = 'buy:' .. z .. ':' .. mob.name, need = need, seq = ses.seq, t = os.clock()}
    end
end)

-- ---------------------------------------------------------------------------
-- running an option
-- ---------------------------------------------------------------------------
-- v5.09: stop the walk to a warp NPC (only ever stops AA's own walking)
local function walk_stop(a)
    if a and a.running then windower.ffxi.run(false); a.running = false end
end

-- ---------------------------------------------------------------------------
-- v5.12: finding an NPC / object in your zone: where it is, which way to walk,
-- and the cursor on it once it's close enough to target
-- ---------------------------------------------------------------------------
local function seek_find(sk)
    local best, bd = nil, nil
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if name == sk.name then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and (m.id or 0) > 0 and tonumber(m.x) then
                local d = math.sqrt(m.distance or 0)
                if not bd or d < bd then best, bd = m, d end
            end
        end
    end
    return best, bd
end
local function start_seek(name, zone, x, y, ctx, guide)
    N.seek = {name = name, zone = zone, x = x, y = y, ctx = ctx, t_end = os.clock() + opt('seek_timeout'), said = 0, first = true,
              guide = guide}
    -- v7.07: an NM's spawn spot -- AA walks you there (PlayerNav mesh)
    -- v7.08: any NPC, and the way into the next zone (guide) too
    if N.mw_nm_start then pcall(N.mw_nm_start, name, zone, x, y, ctx, guide) end
end
-- v5.16: walking on toward the goal: guide to the way into the next zone (every
-- seek_every s) and keep the goal, so AA carries on after the zone change
local function guide_walk(to, ctx)
    local here = zone_id()
    local near, par = nearby(to, opt('max_hops'))
    local nxt = (near[here] == 1) and to or par[here]   -- the next zone on the way
    local door = nxt and DOORS[here .. '>' .. nxt]
    if N.goal then N.goal.legs = math.max(N.goal.legs, (near[here] or 1) + 1) end
    if door then
        start_seek('the way into ' .. zname(nxt), here, door[1], door[2], ctx, true)
        return true
    end
    return false
end
-- v5.15: ways to put the cursor on an NPC, tried in turn (each logged at level 2)
local TARGET_WAYS = {'packet', 'name', 'first name', 'targetnpc'}
local function seek_tick(now)
    local sk = N.seek
    if not sk then return end
    if zone_id() ~= sk.zone or now > sk.t_end then N.seek = nil; return end
    local m = windower.ffxi.get_mob_by_target('me')
    if not (m and m.x) then return end
    local mob, d = nil, nil
    if not sk.guide then mob, d = seek_find(sk) end
    local cur = windower.ffxi.get_mob_by_target('t')
    if mob and cur and cur.id == mob.id then
        N.seek = nil
        return tell_ctx(sk.ctx, string.format('%s: %s is targeted -- %dy %s of you.', my_name(), sk.name,
            math.floor(d + 0.5), compass(m.x, m.y, mob.x, mob.y)))
    end
    if mob and mob.valid_target and d <= opt('seek_range') and not sk.busy and now >= (sk.retry_at or 0) then
        sk.busy = true
        coroutine.schedule(function()
            local ok = false
            for _, way in ipairs(TARGET_WAYS) do
                local t0 = windower.ffxi.get_mob_by_index(mob.index)
                local me_m = windower.ffxi.get_mob_by_target('me')
                if N.seek ~= sk or not (t0 and t0.valid_target and me_m and me_m.x) then break end
                local skip = false
                if way == 'packet' then
                    set_target(t0.index)
                elseif way == 'name' then
                    send('input /target "' .. t0.name .. '"')
                elseif way == 'first name' then
                    if not t0.name:find(' ') then skip = true else send('input /target ' .. t0.name:match('^(%S+)')) end
                else
                    windower.ffxi.turn(-math.atan2(t0.y - me_m.y, t0.x - me_m.x))
                    send('input /targetnpc')
                end
                if not skip then
                    coroutine.sleep(0.7)
                    local c = windower.ffxi.get_mob_by_target('t')
                    dbg(string.format('target %s (%dy) by %s: cursor on %s', t0.name,
                        math.floor(math.sqrt(t0.distance or 0) + 0.5), way, c and tostring(c.name) or 'nothing'))
                    if c and c.id == t0.id then ok = true; break end
                end
            end
            sk.busy = false
            sk.tries = (sk.tries or 0) + 1
            if N.seek ~= sk then return end
            if ok then
                N.seek = nil
                local me_m = windower.ffxi.get_mob_by_target('me')
                local t1 = windower.ffxi.get_mob_by_index(mob.index)
                local dd = (me_m and t1 and me_m.x) and math.sqrt((t1.x - me_m.x) ^ 2 + (t1.y - me_m.y) ^ 2) or d
                tell_ctx(sk.ctx, string.format('%s: %s is targeted -- %dy %s of you.', my_name(), sk.name, math.floor(dd + 0.5),
                    (me_m and t1 and me_m.x) and compass(me_m.x, me_m.y, t1.x, t1.y) or '?'))
            else
                sk.retry_at = os.clock() + 2   -- keep trying as you get closer
            end
        end, 0)
    end
    if (sk.first or now - sk.said >= opt('seek_every')) and not N.MW then   -- v7.08: not while AA walks you
        sk.first, sk.said = false, now
        local tx, ty = (mob and mob.x) or sk.x, (mob and mob.y) or sk.y
        if not tx then return end
        local dist = math.sqrt((m.x - tx) ^ 2 + (m.y - ty) ^ 2)
        local note = sk.guide and ' -- walk that way'
                     or ((sk.tries or 0) > 0) and ' -- could not put the cursor on it yet, still trying'
                     or string.format(' -- walk that way; AA targets it at %dy', opt('seek_range'))
        tell_ctx(sk.ctx, string.format('%s: %s is %dy %s of you (X %d, Y %d)%s.',
            my_name(), sk.name, math.floor(dist + 0.5), compass(m.x, m.y, tx, ty), math.floor(tx + 0.5), math.floor(ty + 0.5), note))
    end
end

-- v5.12: the goal of a nav (zone, and the NPC when it is one) -- kept over
-- zone changes so a trip with several legs carries on by itself
local function goal_of(code, label, ctx)
    if not code then return nil end
    local g = {code = code, label = label, ctx = ctx, legs = 3, t = os.clock()}
    local z = code:match('^#z(%d+)$')
    if z then g.to = tonumber(z) end
    local nz, nx, ny, nn = code:match('^#n(%d+):(%-?%d+):(%-?%d+):?(.*)$')
    if nz then
        g.to, g.x, g.y = tonumber(nz), tonumber(nx), tonumber(ny)
        g.npc = (nn and nn ~= '') and nn or nil
    end
    local rn = code:match('^#r(.+)$')   -- v6.82: a recorded route: its first zone
    if rn and N.rt_get then
        local r = N.rt_get(rn)
        g.to = r and r.legs and r.legs[1] and r.legs[1].zone or nil
    end
    local l = code:match('^#l(%d+)$')
    if l and LANDMARKS[tonumber(l)] then
        g.to = LANDMARKS[tonumber(l)].zone_id
        g.mh = (LANDMARKS[tonumber(l)].sub == 'Mog House') or nil   -- v5.62: then into the Mog House
    end
    return g.to and g or nil
end

-- v5.34: walking to a warp NPC around things in the way (Mark, 2026-11-23:
-- "there is a BOX obstruction in the way to getting to Dangueubert, so we need
-- to walk wide to the right"). Stuck: turn right (70, then 90 degrees), a little
-- longer each time, then left; still stuck: you walk and AA follows. Every walk that
-- needed a way around is kept as a path (data/nav_learned.lua "path:<zone>:<npc>")
-- and walked point by point next time.
local function path_key(o) return 'path:' .. zone_id() .. ':' .. dev_name(o) end
local function arm_path(a)
    a.crumbs, a.needed = {}, false
    local str = N.learned[path_key(a.o)]
    if type(str) ~= 'string' then return end
    local pts = {}
    for x, y in str:gmatch('(%-?%d+),(%-?%d+)') do pts[#pts + 1] = {x = tonumber(x), y = tonumber(y)} end
    if #pts == 0 then return end
    -- start at the path point nearest to you
    local m = windower.ffxi.get_mob_by_target('me')
    local bi, bd = 1, nil
    if m and tonumber(m.x) then
        for i, pt in ipairs(pts) do
            local d = math.sqrt((m.x - pt.x) ^ 2 + (m.y - pt.y) ^ 2)
            if not bd or d < bd then bi, bd = i, d end
        end
    end
    a.path, a.pi = pts, bi
end
local function crumb(a, m)
    local c = a.crumbs
    if not c then return end   -- v8.39: a walk started again (rearm) keeps no crumbs -- nav.lua:2863 errors every frame
    local last = c[#c]
    if not last or math.sqrt((m.x - last.x) ^ 2 + (m.y - last.y) ^ 2) >= 4 then
        c[#c + 1] = {x = math.floor(m.x + 0.5), y = math.floor(m.y + 0.5)}
    end
end
local function save_path(a)
    if not (a.needed and a.crumbs and #a.crumbs >= 2) then return end
    local t = {}
    for _, pt in ipairs(a.crumbs) do t[#t + 1] = pt.x .. ',' .. pt.y end
    N.learned[path_key(a.o)] = table.concat(t, ';')
    save_learned()
    dbg('learned a walking path to ' .. dev_name(a.o) .. ' (' .. #t .. ' points)')
end
N.save_path = save_path
local DETOURS = {{70, 2}, {90, 3}, {90, 5}, {-70, 3}, {-90, 5}, {-90, 8}}   -- {degrees right (+) / left (-), seconds}
-- v5.43: walks that start at a known spot with something right in front: bear
-- right (deg) for the first yalms (Mark, 2026-11-23: a post / column right
-- outside the Eastern Adoulin Mog House / Mog Garden spawn -- "side stepping to
-- the right a little as they are walking forward for the 1st 5 yalms")
local START_NUDGES = {
    [257] = {{x = -56, y = -136, r = 6, deg = 35, dist = 5}},   -- Eastern Adoulin: out of the Mog House / Mog Garden
}
local function start_nudge(z, x, y)
    for _, n in ipairs(START_NUDGES[z] or {}) do
        if math.sqrt((x - n.x) ^ 2 + (y - n.y) ^ 2) <= n.r then return n end
    end
    return nil
end

-- v5.46: the Mog House door. A menu that opens in your Mog House from anything
-- but the Moogle is the door's ("area you entered from" / other areas); what
-- you pick there followed by leaving the Mog House is learned
-- (data/nav_learned.lua "mhdoor:<zone>" + "mhdoor", with where you stood).
-- With aa nav running (N.mh_exit) AA answers it for you.
windower.register_event('incoming chunk', function(id, data, modified, injected, blocked)
    if injected or (id ~= 0x034 and id ~= 0x032) or not in_mog_house() or zone_id() == 280 then return end
    local p = packets.parse('incoming', data)
    local mob = p['NPC Index'] and windower.ffxi.get_mob_by_index(p['NPC Index'])
    local name = mob and mob.name or ''
    if name == 'Moogle' or SHOP_NPCS_ALL[name] then return end
    local m = windower.ffxi.get_mob_by_target('me')
    N.door_menu = {menu = p['Menu ID'], npc = p['NPC'], idx = p['NPC Index'], t = os.clock(),
                   x = m and tonumber(m.x) and math.floor(m.x * 10 + 0.5) / 10, y = m and tonumber(m.y) and math.floor(m.y * 10 + 0.5) / 10}
    N.door_menu_open = true
    local x = N.mh_exit
    if not (x and os.clock() - x.t < 300) then return end
    local L = N.learned['mhdoor:' .. zone_id()]
    if not (type(L) == 'table' and L.menu == p['Menu ID']) then L = N.learned['mhdoor'] end
    if not (type(L) == 'table' and L.menu == p['Menu ID']) then return end
    N.mh_exit = nil
    coroutine.schedule(function()
        local pk = packets.new('outgoing', 0x05B)
        pk['Target'] = p['NPC']
        pk['Option Index'] = L.opt
        pk['_unknown1'] = L.unk or 0
        pk['Target Index'] = p['NPC Index']
        pk['Automated Message'] = false
        pk['_unknown2'] = 0
        pk['Zone'] = zone_id()
        pk['Menu ID'] = p['Menu ID']
        packets.inject(pk)
        dbg('Mog House door: option ' .. tostring(L.opt))
    end, 0.3)
    return true
end)
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if id ~= 0x05B or injected or not in_mog_house() then return end
    local p = packets.parse('outgoing', data)
    local dm = N.door_menu
    if dm and p['Menu ID'] == dm.menu and not p['Automated Message'] and os.clock() - dm.t < 120 then
        N.door_choice = {menu = dm.menu, opt = p['Option Index'], unk = p['_unknown1'] or 0, x = dm.x, y = dm.y, t = os.clock()}
    end
    N.door_menu_open = nil
end)
N.door_left = function()
    N.door_menu_open = nil
    local c = N.door_choice
    N.door_choice = nil
    if not (c and os.clock() - c.t < 30) then return end
    local z = zone_id()
    local L = {menu = c.menu, opt = c.opt, unk = c.unk, x = c.x and math.floor(c.x + 0.5), y = c.y and math.floor(c.y + 0.5)}
    local old = N.learned['mhdoor:' .. z]
    if type(old) ~= 'table' or old.menu ~= L.menu or old.opt ~= L.opt then
        N.learned['mhdoor:' .. z] = L
        N.learned['mhdoor'] = L
        save_learned()
        dbg(string.format('learned the Mog House door: menu %d option %d', L.menu, L.opt))
    end
end

-- v5.31: an in-zone warp is done (no zone change): find the goal's NPC
-- v5.62: getting INTO your Mog House where you have to press / open something
-- (Mark, 2026-11-25: "add in the step in ru'lude gardens of interacting with
-- Elevator Button to get into the mog house, and similar steps for other
-- places"). Built in: Ru'Lude Gardens Elevator Button, Al Zahbi Gate:
-- Residential Area (Topaz NPC list). Anything else: whatever you talk to /
-- open right before you end up in your Mog House is learned
-- (nav_learned "mhentry:<zone>:<name>", with its menu choice when it has one).
local MH_ENTRY = {
    [243] = {name = 'Elevator Button', x = 49, y = -75},           -- Ru'Lude Gardens
    [48]  = {name = 'Gate: Residential Area', x = 40, y = -68},    -- Al Zahbi
}
local function mh_entry(z)
    for k, v in pairs(N.learned or {}) do
        local lz, name = tostring(k):match('^mhentry:(%d+):(.+)$')
        if lz and tonumber(lz) == z and type(v) == 'table' then return {name = name, x = v.x, y = v.y, L = v} end
    end
    local e = MH_ENTRY[z]
    if e then return {name = e.name, x = e.x, y = e.y, L = N.learned['mhentry:' .. z .. ':' .. e.name]} end
    return nil
end
local function named_mob(name)
    local best, bd = nil, nil
    for idx, n in pairs(windower.ffxi.get_mob_list() or {}) do
        if n == name then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and (m.id or 0) > 0 then
                local d = math.sqrt(m.distance or 0)
                if not bd or d < bd then best, bd = m, d end
            end
        end
    end
    return best, bd
end
local function enter_mh(ctx, label)
    if in_mog_house() then return end
    local z = zone_id()
    local e = mh_entry(z)
    if not e then return tell_ctx(ctx, my_name() .. ': ' .. tostring(label) .. ' -- walk into your Mog House.') end
    local me_m = windower.ffxi.get_mob_by_target('me')
    local mob, d = named_mob(e.name)
    if not d and me_m and e.x then d = math.sqrt((me_m.x - e.x) ^ 2 + (me_m.y - e.y) ^ 2) end
    if not d then return tell_ctx(ctx, my_name() .. ': walk to the ' .. e.name .. ' to get into your Mog House.') end
    if d > (tonumber(opt('walk_range')) or 50) then
        N.mh_enter = {t = os.clock(), name = e.name, L = e.L, ctx = ctx, wait = true}
        return tell_ctx(ctx, string.format('%s: %s -- walk to the %s (%dy); AA presses it when you are close.', my_name(), tostring(label), e.name, math.floor(d + 0.5)))
    end
    tell_ctx(ctx, string.format('%s: %s -- to the %s (%dy), into your Mog House.', my_name(), tostring(label), e.name, math.floor(d + 0.5)))
    local t0 = os.clock()
    while os.clock() - t0 < 30 do
        mob = named_mob(e.name)
        me_m = windower.ffxi.get_mob_by_target('me')
        if not me_m then break end
        local tx, ty = (mob and mob.x) or e.x, (mob and mob.y) or e.y
        local dd = math.sqrt((me_m.x - tx) ^ 2 + (me_m.y - ty) ^ 2)
        if dd <= 3 and mob then break end
        windower.ffxi.run(tx - me_m.x, ty - me_m.y)
        coroutine.sleep(0.1)
    end
    windower.ffxi.run(false)
    mob = named_mob(e.name)
    if not mob or math.sqrt(mob.distance or 999) > 6 then
        N.mh_enter = {t = os.clock(), name = e.name, L = e.L, ctx = ctx, wait = true}
        return tell_ctx(ctx, my_name() .. ': could not reach the ' .. e.name .. ' -- walk to it; AA presses it when you are close.')
    end
    N.mh_enter = {t = os.clock(), name = e.name, L = e.L, ctx = ctx}
    N.last_talk = {name = mob.name, zone = z, x = math.floor(mob.x + 0.5), y = math.floor(mob.y + 0.5), t = os.clock()}
    set_target(mob.index)
    coroutine.sleep(0.2)
    packets.inject(packets.new('outgoing', 0x01A, {
        ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
end
N.enter_mh = function(ctx, label) coroutine.schedule(function() enter_mh(ctx, label) end, 0) end
-- the entry's menu: answered when the choice is known; else you pick and AA learns it
windower.register_event('incoming chunk', function(id, data, modified, injected, blocked)
    if injected or (id ~= 0x034 and id ~= 0x032) then return end
    local x = N.mh_enter
    if not x or os.clock() - x.t > 60 or in_mog_house() then return end
    local p = packets.parse('incoming', data)
    local mob = p['NPC Index'] and windower.ffxi.get_mob_by_index(p['NPC Index'])
    if not (mob and mob.name == x.name) then return end
    local L = x.L
    if type(L) == 'table' and L.menu == p['Menu ID'] and L.opt then
        coroutine.schedule(function()
            local pk = packets.new('outgoing', 0x05B)
            pk['Target'] = p['NPC']
            pk['Option Index'] = L.opt
            pk['_unknown1'] = L.unk or 0
            pk['Target Index'] = p['NPC Index']
            pk['Automated Message'] = false
            pk['_unknown2'] = 0
            pk['Zone'] = zone_id()
            pk['Menu ID'] = p['Menu ID']
            packets.inject(pk)
            dbg('Mog House entry: ' .. x.name .. ' option ' .. tostring(L.opt))
        end, 0.3)
        return true
    end
    tell_ctx(x.ctx, my_name() .. ': pick the way into your Mog House -- AA remembers it.')
end)
-- every talk / open by you (and AA's own press) -- for learning the entry
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if id ~= 0x01A or injected or in_mog_house() then return end
    local p = packets.parse('outgoing', data)
    if p['Category'] ~= 0 then return end
    local mob = p['Target Index'] and windower.ffxi.get_mob_by_index(p['Target Index'])
    if mob and type(mob.name) == 'string' and mob.name ~= '' and tonumber(mob.x) then
        N.last_talk = {name = mob.name, zone = zone_id(), x = math.floor(mob.x + 0.5), y = math.floor(mob.y + 0.5), t = os.clock()}
    end
end)
N.mh_entered = function()
    N.mh_enter = nil
    local t = N.last_talk
    N.last_talk = nil
    if not (t and os.clock() - t.t < 15 and t.zone == zone_id() and t.name ~= 'Moogle') then return end
    local k = 'mhentry:' .. t.zone .. ':' .. t.name
    local ch = N.choice
    local L = {x = t.x, y = t.y}
    if ch and ch.name == t.name and os.clock() - ch.t < 15 then L.menu, L.opt, L.unk = ch.menu, ch.opt, ch.unk end
    local old = N.learned[k]
    if type(old) ~= 'table' or old.x ~= L.x or old.opt ~= L.opt then
        N.learned[k] = L
        save_learned()
        dbg('learned the way into the Mog House: ' .. t.name .. ' (' .. t.x .. ',' .. t.y .. ')')
    end
end

N.on_same_zone_done = function()
    local g = N.goal
    if g and g.mh and g.to == zone_id() then   -- v5.62
        N.goal = nil
        N.enter_mh(g.ctx, g.label)
        return
    end
    if g and g.npc and g.to == zone_id() then
        N.goal = nil
        coroutine.schedule(function() start_seek(g.npc, g.to, g.x, g.y, g.ctx) end, 3)
    end
end

local function run_option(o, ctx, label, code, keep_goal)
    local p = me()
    if not p then return end
    -- v8.10: leaving a town for the field -- stocked up first (then this trip, worked out again)
    -- v8.12: the next leg of a trip that passes through a town counts too (Jeuno on the way back out)
    if o and o.to and code and not N.STOCKING and N.stock_gate and N.stock_gate(o, ctx, label, code) then return end
    -- v8.30: Horst's teleport into Abyssea -- Joachim (next to him) first, for traverser stones
    if o and code and not N.STOCKING and N.joachim_gate and N.joachim_gate(o, ctx, label, code) then return end
    if code and not keep_goal then N.goal = goal_of(code, label, ctx) end
    -- v6.82: "warp to a city, then its Unity warp": the second warp is the one
    -- that was picked (the plan isn't worked out again from the city)
    if N.goal and not keep_goal and o and o.ww_map and o.via then N.goal.prefer, N.goal.via = o.ww_map, o.via end
    N.seek = nil
    if not o then return tell_ctx(ctx, my_name() .. ': no way to ' .. tostring(label) .. ' from here.') end
    if p.status == 1 then return tell_ctx(ctx, my_name() .. ' is fighting -- not travelling.') end
    if N.cur then return tell_ctx(ctx, my_name() .. ': a warp is already running.') end
    walk_stop(N.armed)
    N.armed = nil
    local what = opt_how(o)
    if o.kind == 'none' then return tell_ctx(ctx, my_name() .. ': no known way to ' .. tostring(label) .. ' from here.') end
    if o.kind == 'here' then
        local g = N.goal
        N.goal = nil
        if g and g.mh and g.to == zone_id() then return N.enter_mh(ctx, label) end   -- v5.62
        if g and g.npc and g.to == zone_id() then   -- v5.12: find the NPC
            start_seek(g.npc, g.to, g.x, g.y, ctx)
            return
        end
        return tell_ctx(ctx, my_name() .. ': already in ' .. zname(o.to) .. (o.arrive and string.format(' -- it is %dy from you.', math.floor(o.arrive + 0.5)) or '.'))
    end
    if o.kind == 'leg' then   -- v5.12: first leg now, the rest after the zone change
        if N.goal then N.goal.legs = math.max(N.goal.legs, 2) end
        tell_ctx(ctx, string.format('%s: %s -- %s', my_name(), label, opt_how(o)))
        o = o.first
        label = zname(o.to)
        if o.kind == 'walk' then
            tell_ctx(ctx, my_name() .. ': walk to ' .. label .. '; AA carries on from there.')
            guide_walk(o.to, ctx)
            return
        end
        what = opt_how(o)
    end
    if o.kind == 'mhexit' then   -- v5.46: out the door; AA answers the door's menu and carries on outside
        if N.goal then N.goal.legs = math.max(N.goal.legs, 3) end
        N.mh_exit = {t = os.clock(), ctx = ctx}
        local L = N.learned['mhdoor:' .. zone_id()] or N.learned['mhdoor']
        local spot = type(L) == 'table' and L.x and L.y and {x = L.x, y = L.y} or nil
        if spot then
            N.mh_exit.spot = spot
            return tell_ctx(ctx, string.format('%s: %s -- walking out of your Mog House; AA picks "area you entered from" and carries on.', my_name(), label))
        end
        return tell_ctx(ctx, string.format('%s: %s -- walk out of your Mog House%s; AA carries on outside.', my_name(), label,
            type(L) == 'table' and ' (AA picks "area you entered from")' or ' and pick "area you entered from" (AA remembers it)'))
    end
    if o.kind == 'mh' then   -- v5.22: the player goes in; AA carries on inside
        if N.goal then N.goal.legs = math.max(N.goal.legs, 2) end
        if mh_entry(zone_id()) then return N.enter_mh(ctx, label) end   -- v5.62: AA presses the way in
        return tell_ctx(ctx, string.format('%s: %s -- go into your Mog House; inside AA talks to %s for you.', my_name(), label, o.tr.name))
    end
    if o.kind == 'walk' then
        -- v5.16: walking is the way: keep the goal (an NPC at the end still gets
        -- found) and guide to the way into the next zone
        tell_ctx(ctx, string.format('%s: %s -- walk (%d zone%s); AA carries on from there.', my_name(), label, o.hops, o.hops == 1 and '' or 's'))
        if not guide_walk(o.to, ctx) and not N.goal then
            tell_ctx(ctx, my_name() .. ': (no map spot for the way in -- head for ' .. zname(o.to) .. ')')
        end
        return
    end
    if o.locked then return tell_ctx(ctx, my_name() .. ': ' .. what .. ' -- not unlocked on this character.') end
    if aa_running and aa_running() then N.stop_guard = os.clock(); send('aa stop') end   -- v5.19: not a nav stop
    if p.status == 85 or p.status == 5 then send('input /dismount'); coroutine.sleep(1.5) end
    if o.exit and N.goal then N.goal.legs = math.max(N.goal.legs, 3) end   -- v5.23
    if (o.kind == 'npc' or o.kind == 'device') and not o.dev.mob and not o.dev.spot then
        return tell_ctx(ctx, my_name() .. ': can\'t see ' .. dev_name(o) .. ' -- walk closer and try again.')
    end
    if o.kind == 'npc' and o.tr then   -- v5.32: a key item to buy first: enough gil?
        local need = NEED_KI[o.tr.zone .. ':' .. o.tr.name]
        if need and not has_ki(need.id) and need.gil then
            local g = my_gil()
            if g and g < need.gil then
                return tell_ctx(ctx, string.format('%s: %s costs %d gil -- you have %d.', my_name(), need.name, need.gil, g))
            end
        end
    end
    if o.kind == 'device' or o.kind == 'npc' then
        if o.dev.dist > opt('device_range') or not o.dev.mob then
            local walk = o.dev.dist <= (tonumber(opt('walk_range')) or 0)   -- v5.09: close -- AA walks you there
            N.armed = {o = o, ctx = ctx, label = label, t_end = os.clock() + opt('arm_timeout'),
                       walk = walk, best = o.dev.dist, best_t = os.clock()}
            arm_path(N.armed)   -- v5.34
            -- v7.09 (Mark, 12-27: "nope, still not walking me there" -- the trip to
            -- Oldton began at the Survival Guide in Ru'Lude Gardens, over walk_range
            -- (50y) away, so AA only said where it was): farther than walk_range,
            -- AA walks you there too, on the PlayerNav mesh way (worked out in the
            -- background; the nearer walk_range rule stays for zones without a mesh)
            -- v7.58 (Mark, 12-27: "trying to walk through the fountain when leaving
            -- asrahd"): within walk_range it still ran straight (37y to the Home Point,
            -- the fountain between) -- the mesh way there too, over 12y
            local far = not walk
            if (far or o.dev.dist > 12) and opt('walk_to') ~= false and N.mesh and N.mesh() and N.mesh().has(zone_id()) then
                local a = N.armed
                local dm = resolve_dev(o)
                local tx, ty = dm and dm.x or (o.dev.spot and o.dev.spot.x), dm and dm.y or (o.dev.spot and o.dev.spot.y)
                if tx and ty then
                    a.mesh_wait = true
                    a.t_end = os.clock() + math.max(opt('arm_timeout') or 60, o.dev.dist / 3 + 60)
                    coroutine.schedule(function()
                        -- v7.90: not on the way to a warp -- you leave the zone right after
                        if N.armed ~= a then return end
                        a.t_end = os.clock() + math.max(opt('arm_timeout') or 60, o.dev.dist / 3 + 60)
                        N.mesh_detour({x = tx, y = ty, z = dm and tonumber(dm.z) or nil}, 'to the ' .. dev_name(o), nil, function(w)
                            if N.armed ~= a then return end
                            a.mesh_wait = nil
                            a.walk, a.best, a.best_t = true, math.huge, os.clock()
                            if w and #w > 0 then a.path, a.pi, a.meshw = w, 1, true end
                            tell_ctx(ctx, string.format('%s: %s -- walking to the %s (%dy, %s), then warping.', my_name(), label, dev_name(o),
                                math.floor(o.dev.dist + 0.5), (w and #w > 0) and (#w .. ' leg' .. (#w == 1 and '' or 's') .. ' on the PlayerNav mesh') or 'straight there'))
                        end)
                    end, 0)
                    return tell_ctx(ctx, string.format('%s: %s -- the %s is %dy away; working out the way there.', my_name(), label, dev_name(o), math.floor(o.dev.dist + 0.5)))
                end
            end
            if walk then
                return tell_ctx(ctx, string.format('%s: %s -- walking to the %s (%dy), then warping.',
                    my_name(), label, dev_name(o), math.floor(o.dev.dist + 0.5)))
            end
            return tell_ctx(ctx, string.format('%s: %s -- walk to the %s (%dy); AA warps when you are within %dy.',
                my_name(), label, dev_name(o), math.floor(o.dev.dist + 0.5), opt('device_range')))
        end
        tell_ctx(ctx, my_name() .. ': going to ' .. label .. ' -- ' .. what)
        return start_device(o, ctx)
    end
    N.pending = {ctx = ctx, label = label, to = o.to, home = o.home, from = zone_id(), t = os.clock()}
    tell_ctx(ctx, my_name() .. ': going to ' .. label .. ' -- ' .. what)
    if o.home then AA_NAV_EXPECT_HOME = os.clock() end
    if o.kind == 'ring' then
        if not aa_nav_ring then N.pending = nil; return tell_ctx(ctx, my_name() .. ': rings need aa_party.lua.') end
        local ok, why = aa_nav_ring(o.name, function(msg)
            N.pending = nil
            tell_ctx(ctx, my_name() .. ': ' .. msg)
            N.used[o.name] = N.used[o.name] or os.time()   -- v5.33: on its timer: another way
            if os.time() - N.used[o.name] > 5 then N.used[o.name] = os.time() end
            save_char()
            local g = N.goal
            if g then
                coroutine.schedule(function()
                    if N.goal ~= g then return end
                    tell_ctx(g.ctx, my_name() .. ': trying another way to ' .. g.label .. '.')
                    run_option(best_for(g.code), g.ctx, g.label, g.code, true)
                end, 2)
            end
        end)
        if not ok then N.pending = nil; tell_ctx(ctx, my_name() .. ': ' .. tostring(why)) end
    elseif o.kind == 'item' then
        send('input /item "' .. o.name .. '" <me>')
    elseif o.kind == 'spell' then
        send('input /ma "' .. o.name .. '" <me>')
    end
end

-- ---------------------------------------------------------------------------
-- events
-- ---------------------------------------------------------------------------
local function gui_line_at(y)
    local _, py = N.gui:pos()
    local _, h = N.gui:extents()   -- the text itself (the padding is drawn outside it)
    local n = N.gui_count or 0
    if n == 0 or not h or h <= 0 then return nil end
    return math.floor((y - py) / (h / n)) + 1
end
windower.register_event('mouse', function(typ, x, y, delta, blocked)
    if blocked or not (N.gui and N.rows and N.gui:visible()) then return end
    if typ == 10 then   -- v5.20: mouse wheel over the list: up = previous page, down = next
        if N.gui:hover(x, y) and (N.gui_pages or 1) > 1 then
            gui_page(((delta or 0) > 0) and -1 or 1)
            return true
        end
        return
    end
    if typ == 0 then   -- v5.17: mouse moved: highlight the line under it
        if N.gui:hover(x, y) then
            local li = gui_line_at(y)
            gui_hover((li and N.gui_lines[li]) and li or nil)
        elseif N.hover_li then
            gui_hover(nil)
        end
        return
    end
    if typ ~= 1 and typ ~= 2 and typ ~= 4 and typ ~= 5 then return end
    if not N.gui:hover(x, y) then return end
    if typ == 1 or typ == 4 then return true end   -- the press: keep it from the game
    local li = gui_line_at(y)
    if not li then return true end
    local row = N.gui_lines[li]
    if row and row.close then   -- v5.21: [X] on the title line
        gui_close()
    elseif row and row.pager then   -- v5.20: left half = previous page, right half = next
        local px = N.gui:pos()
        local w = N.gui:extents()
        gui_page((x < px + (w or 0) / 2) and -1 or 1)
    elseif row then
        local party = (typ == 5)
        coroutine.schedule(function() N.pick(row, party) end, 0)
    end
    return true
end)

local next_tick, next_scan = 0, 0
windower.register_event('prerender', function()
    if N.trail_tick then N.trail_tick() end   -- v7.31: the way you came (unstick)
    if N.gate_tick then N.gate_tick() end   -- v7.78: a gate in the way
    if N.move_tick then N.move_tick() end   -- v8.18: aa move target on while walking / farming
    if N.pf_defend_tick then N.pf_defend_tick() end   -- v8.87: fight what attacks you in a pop farm
    if N.pf_opp_tick then N.pf_opp_tick() end   -- v8.92: a timed NM of the plan up nearby: it first
    if N.nmw_tick then N.nmw_tick() end   -- v9.15: NMs in sight: up / claimed / killed
    if os.clock() >= (N.LP_T or 0) then   -- v7.76: where you were last (the zone line you walk through)
        N.LP_T = os.clock() + 0.2   -- v7.82: 5 times a second, not every frame
        local mp = windower.ffxi.get_mob_by_target('me')
        if mp and tonumber(mp.x) then
            local lp = N.last_pos or {}
            lp.z, lp.x, lp.y, lp.t = zone_id(), mp.x, mp.y, os.clock()
            N.last_pos = lp
        end
    end
    if N.rows_layout and N.gui then N.rows_layout() end   -- v5.31
    local bw = N.buy_watch   -- v5.32: the key item showed up after a menu choice: that choice buys it
    if bw then
        if os.clock() - bw.t > 15 then N.buy_watch = nil
        elseif has_ki(bw.need.id) then
            N.buy_watch = nil
            local last = bw.seq[#bw.seq] or {}
            N.learned[bw.key] = {menu = last.menu, opt = last.opt, unk = last.unk, seq = seq_str(bw.seq)}
            save_learned()
            dbg('learned: buying ' .. bw.need.name .. ' = ' .. seq_str(bw.seq))
        end
    end
    local now = os.clock()
    if now < next_tick then return end
    next_tick = now + ((N.armed and N.armed.walk) and 0.1 or N.MW and 0.2 or 0.5)   -- v7.07: N.MW
    if now >= next_scan then   -- v7.61: NPCs and objects near you (a part of the zone's list each time)
        next_scan = now + 2
        pcall(N.np_tick, now)
    end
    if N.seek then pcall(seek_tick, now) end
    if N.MW then pcall(N.mw_tick, now) end   -- v7.07: walking to an NM's spawn spot
    if N.MREC then pcall(N.mrec_tick, now) end   -- v7.64: aa nav mesh rec
    if N.MESH_M and N.MESH_M.tick then   -- v7.08: drop an unused mesh (v7.35: kept while a farm runs)
        local F = N.RF
        local hold = F and F.on and not F.mesh_nohold and opt('farm_keep_mesh') ~= false
        if hold and N.MESH_M.kept() == zone_id() then
            -- v7.35: only while it doesn't grow -- AA's memory (after a full
            -- collect) every 10 min; 6 MB more than the first check: dropped
            if now >= (F.mem_t or 0) then
                local first = not F.mem_t
                F.mem_t = now + (first and 120 or 600)
                if not first then
                    collectgarbage('collect')
                    local kb = math.floor(collectgarbage('count'))
                    if not F.mem_base then F.mem_base = kb
                    elseif kb > F.mem_base + 6144 then
                        F.mesh_nohold = true
                        dbg(string.format('mesh: AA grew %d KB while the farm kept the mesh -- not keeping it any more (dropped after 60 s idle again).', kb - F.mem_base))
                    else dbg(string.format('mesh: kept for the farm -- AA %d KB (%+d KB since the first check).', kb, kb - F.mem_base)) end
                end
            end
        end
        -- v8.03 (Mark, 12-28: "how is memory performance?"): the Voidwalker farm walks
        -- every half minute or so but more than 60 s apart now and then -- the zone's
        -- mesh was dropped and read again (4-5 s, up to ~70 MB passing through Lua
        -- while reading it) on most walks; it is kept while the farm runs here
        local vw = ((N.VW ~= nil and N.VW.on) or (N.PF and N.PF.on)) and opt('farm_keep_mesh') ~= false   -- v8.69: + aa farm <pop item> between steps
        pcall(N.MESH_M.tick, zone_id(), (hold and not F.mesh_nohold) or vw)
    end
    if now >= (N.ML_NEXT or 0) then N.ML_NEXT = now + 3; pcall(N.ml_tick, now) end   -- v7.23: mob learning
    if N.STZ and (now - (N.STZ.t or 0) > 60 or N.STZ.zone ~= zone_id()) then N.STZ = nil end   -- v7.24
    local mh = in_mog_house()   -- v5.22
    if N.mh_exit and N.mh_exit.spot and mh then   -- v5.46: walk to the Mog House door
        local x = N.mh_exit
        local m = windower.ffxi.get_mob_by_target('me')
        if now - x.t > 20 or N.door_menu_open then
            if x.running then windower.ffxi.run(false); x.running = false end
            x.spot = nil
        elseif m and tonumber(m.x) then
            local d = math.sqrt((m.x - x.spot.x) ^ 2 + (m.y - x.spot.y) ^ 2)
            if d > 0.8 then windower.ffxi.run(x.spot.x - m.x, x.spot.y - m.y); x.running = true
            elseif x.running then windower.ffxi.run(false); x.running = false end
        end
    end
    local xw = N.mh_enter   -- v5.62: walked there yourself: press it when close
    if xw and xw.wait and not mh and now - xw.t < 300 then
        local mob = named_mob(xw.name)
        if mob and math.sqrt(mob.distance or 999) <= 5 then
            xw.wait = nil
            local ctx = xw.ctx
            coroutine.schedule(function() enter_mh(ctx, 'Mog House') end, 0)
        end
    end
    if mh ~= N.last_mh then
        local was = N.last_mh
        N.last_mh = mh
        if was and not mh then N.door_left() end   -- v5.46
        if was == false and mh and N.mh_entered then N.mh_entered() end   -- v5.62
        local g = N.goal
        if was and not mh and g and g.npc and zone_id() == g.to and os.clock() - (N.last_zone_t or -99) > 6 then
            N.goal = nil   -- v5.46: out of the Mog House into the NPC's own zone: find it
            coroutine.schedule(function() start_seek(g.npc, g.to, g.x, g.y, g.ctx) end, 4)
        end
        if was ~= nil and g and g.legs > 1 and zone_id() ~= g.to and os.clock() - (N.last_zone_t or -99) > 6 then
            g.legs = g.legs - 1
            coroutine.schedule(function()
                if N.goal ~= g then return end
                N.zone_settle(zone_id())   -- v6.85
                if N.goal ~= g then return end
                tell_ctx(g.ctx, my_name() .. ': carrying on to ' .. g.label .. '.')
                run_option(best_for(g.code), g.ctx, g.label, g.code, true)
            end, 4)
        end
    end
    local a = N.armed
    if a then
        -- v5.13: the NPC may not be loaded yet (just zoned): head for the spot
        -- the data gives and pick the NPC up once it shows
        local mob = resolve_dev(a.o)
        local m = windower.ffxi.get_mob_by_target('me')
        local d, tx, ty
        -- v7.75 (Mark, 12-28: "it took me to Sandy, but didn't get navigated to the
        -- Refiner for the voidwatch warp"): an NPC that has just loaded reads
        -- distance 0 for a moment -- "at the Atmacite Refiner" 49y short of it,
        -- then "is 49y away" and the walk was over. The distance is worked out
        -- from where you and it stand; one not placed yet (0, 0) is waited for.
        if mob and m and tonumber(m.x) and tonumber(mob.x) and not (mob.x == 0 and mob.y == 0) then
            tx, ty = mob.x, mob.y
            d = math.sqrt((m.x - tx) ^ 2 + (m.y - ty) ^ 2)
        elseif a.o.dev.spot and m and tonumber(m.x) then
            mob = nil
            tx, ty = a.o.dev.spot.x, a.o.dev.spot.y
            d = math.sqrt((m.x - tx) ^ 2 + (m.y - ty) ^ 2)
        elseif mob then
            d, tx, ty = math.sqrt(mob.distance or 0), mob.x, mob.y
        elseif a.o.dev.spot and m and tonumber(m.x) then
            tx, ty = a.o.dev.spot.x, a.o.dev.spot.y
            d = math.sqrt((m.x - tx) ^ 2 + (m.y - ty) ^ 2)
        end
        local p = me()
        local range = opt('device_range')
        if now > a.t_end or not d then
            walk_stop(a)
            N.armed = nil
            tell_ctx(a.ctx, my_name() .. ': gave up ' .. (a.walk and 'walking' or 'waiting') .. ' to reach the ' .. dev_name(a.o) .. '.')
        elseif a.walk and p and p.status == 4 then   -- v8.03: still in an NPC's talk / a cutscene: wait for it
            windower.ffxi.run(false)
            a.best_t = now
        elseif a.walk and p and p.status ~= 0 and p.status ~= 5 and p.status ~= 85 and not N.mount_busy() then
            -- fighting / resting: stop walking, leave it to the player (v6.42: mounted is fine)
            walk_stop(a)
            a.walk = false
            tell_ctx(a.ctx, my_name() .. ': stopped walking to the ' .. dev_name(a.o) .. ' -- walk there and AA warps.')
        elseif mob and d <= range - (a.walk and 2 or 0) then
            walk_stop(a)
            N.armed = nil
            a.o.dev.dist = d
            if N.save_path then pcall(N.save_path, a) end   -- v5.34
            coroutine.schedule(function()
                tell_ctx(a.ctx, my_name() .. ': at the ' .. mob.name .. ' -- warping to ' .. a.label .. '.')
                start_device(a.o, a.ctx)
            end, 0.5)
        elseif a.walk and not a.mesh_wait and (function()   -- v7.26: Sneak / Invisible as mobs come up
                a.stj = a.stj or {}
                a.st_r = N.stealth_jit(a.stj, a.ctx, N.nav_force, a.path and N.st_ahead(a.path, a.pi or 1) or nil)
                return a.st_r ~= nil end)() then
            if a.st_r == 'stop' then walk_stop(a); N.armed = nil
            else
                if a.running then windower.ffxi.run(false); a.running = false end
                a.best, a.best_t = math.huge, now
            end
        elseif N.DEFEND or (me() and me().status == 1) then   -- v8.87: fighting what attacked you: wait
            a.best, a.best_t = math.huge, now
            if a.running then windower.ffxi.run(false); a.running = false end
        elseif a.mesh_wait then   -- v7.09: the mesh way is being worked out
            a.best_t = now
            if a.running then windower.ffxi.run(false); a.running = false end
        elseif a.walk and N.mount_wanted(d - range) then   -- v6.42: ride there
            a.best_t = now
            a.running = false
        elseif a.walk then
            if not mob and d <= range - 2 then
                -- on the spot, the NPC hasn't shown yet: wait here
                walk_stop(a)
                a.best_t = now
            elseif m and tonumber(m.x) then
                -- v5.34: a learned path first, point by point
                local gx, gy = tx, ty
                if a.path then
                    local pt = a.path[a.pi]
                    while pt and math.sqrt((m.x - pt.x) ^ 2 + (m.y - pt.y) ^ 2) <= 2.5 do
                        a.pi = a.pi + 1; pt = a.path[a.pi]
                        a.best, a.best_t = math.huge, now
                    end
                    if pt then gx, gy = aa_path_ahead(a.path, a.pi, m.x, m.y, 2.5) else a.path = nil end   -- v7.14: round the bends
                end
                crumb(a, m)
                if not a.start then   -- v5.43
                    a.start = {x = m.x, y = m.y}
                    a.nudge = not a.meshw and start_nudge(zone_id(), m.x, m.y) or nil
                end
                local gd = math.sqrt((m.x - gx) ^ 2 + (m.y - gy) ^ 2)
                if a.det and now < a.det.t_end then
                    -- going around: keep turning that way for a moment
                    local th = math.rad(a.det.deg)
                    local dx, dy = gx - m.x, gy - m.y
                    windower.ffxi.run(dx * math.cos(th) + dy * math.sin(th), -dx * math.sin(th) + dy * math.cos(th))
                    a.running = true
                else
                    if a.det then a.det = nil; a.best, a.best_t = gd, now end
                    if gd < a.best - 1 then a.best, a.best_t = gd, now end
                    local MM = N.mesh and N.mesh()
                    -- v8.87 (Mark, 12-29 12:31: "I am stuck on geometry and its not trying to get out of
                    -- it, walk around it, or try another path"): the mesh was asked once, then 6 angle
                    -- tries from the same spot (12:30:12-12:30:39). Now: mesh, 2 angle tries, mesh again
                    -- from where that left you (4 mesh ways at most), then the rest
                    if now - a.best_t > 1.5 and MM and MM.has(zone_id())
                       and (not a.mesh_re or ((a.tries or 0) >= 2 and (a.mesh_n or 1) < 4)) then
                        -- v7.09: stuck -- the way round on the mesh first (in the background)
                        if m and m.x then N.wedge_note(m.x, m.y, 'walk to the ' .. dev_name(a.o)) end   -- v8.95
                        if a.mesh_re then
                            a.mesh_n, a.tries = (a.mesh_n or 1) + 1, 0
                            dbg(string.format('walk: still stuck %dy from %s -- a new mesh way from here (%d of 4)', math.floor(d + 0.5), dev_name(a.o), a.mesh_n))
                        end
                        a.mesh_re, a.mesh_wait = true, true
                        windower.ffxi.run(false)
                        a.running = false
                        N.mesh_detour({x = tx, y = ty, z = mob and tonumber(mob.z) or nil}, 'stuck on the way to the ' .. dev_name(a.o), nil, function(w)
                            a.mesh_wait = nil
                            a.best, a.best_t = math.huge, os.clock()
                            if N.armed == a and w and #w > 0 then a.path, a.pi, a.meshw = w, 1, true end
                        end)
                    elseif now - a.best_t > 1.5 then
                        -- stuck (not 1y closer in 1.5s): go around, right first
                        a.tries = (a.tries or 0) + 1
                        a.needed = true
                        local dt = DETOURS[a.tries]
                        local deg = dt and dt[1]
                        if deg then
                            a.det = {deg = deg, t_end = now + dt[2]}
                            dbg(string.format('walk: stuck %dy from %s -- going around (%d deg)', math.floor(d + 0.5), dev_name(a.o), deg))
                        else
                            walk_stop(a)
                            a.walk = false
                            tell_ctx(a.ctx, string.format('%s: stuck %dy from the %s -- walk there and AA warps (and remembers the way).', my_name(), math.floor(d + 0.5), dev_name(a.o)))
                        end
                    else
                        local dx, dy = gx - m.x, gy - m.y
                        local nu = a.nudge
                        if nu and math.sqrt((m.x - a.start.x) ^ 2 + (m.y - a.start.y) ^ 2) < nu.dist then
                            local th = math.rad(nu.deg)   -- v5.43: bear right off the spawn spot
                            dx, dy = dx * math.cos(th) + dy * math.sin(th), -dx * math.sin(th) + dy * math.cos(th)
                        end
                        windower.ffxi.run(dx, dy)
                        a.running = true
                    end
                end
            end
        elseif m and tonumber(m.x) and a.crumbs then
            crumb(a, m)   -- v5.34: you walk: AA keeps your way for next time
        end
    end
    local pd = N.pending
    -- v8.36 (Mark, 12-29: "It just teleported to Vertical Conflux #6, and then sayd 'on
    -- the way to next step', but never goes anywhere" / "it is waiting for zone into
    -- Abyssea Tahrongi, but I am already there"): a warp inside this zone (Veridical
    -- Conflux, Eschan Portal) never brings a zone change -- it is done when you've moved
    -- (40y+ from where it started); then the walk on to the NPC, if there is one
    if pd and pd.from == zone_id() and pd.to == zone_id() then
        local mm = windower.ffxi.get_mob_by_target('me')
        if mm and tonumber(mm.x) then
            if not pd.x then pd.x, pd.y = mm.x, mm.y
            elseif not N.cur and math.sqrt((mm.x - pd.x) ^ 2 + (mm.y - pd.y) ^ 2) > 40 then
                N.pending = nil
                local g = N.goal
                if g and g.to == zone_id() then
                    N.goal = nil
                    if g.npc then coroutine.schedule(function() start_seek(g.npc, g.to, g.x, g.y, g.ctx) end, 2) end
                end
                tell_ctx(pd.ctx, my_name() .. ': at ' .. tostring(pd.label) .. '.')
                pd = nil
            end
        end
    end
    do   -- v8.36: the trip's goal is this zone and nothing is under way (the warp in it is done)
        local g = N.goal
        if g and g.to == zone_id() and not pd and not N.cur and not N.seek and not N.armed and not N.MW and now - (g.t or now) > 8 then
            N.goal = nil
            if g.npc then coroutine.schedule(function() start_seek(g.npc, g.to, g.x, g.y, g.ctx) end, 1) end
        end
    end
    if pd and now - pd.t > 90 and not N.cur then
        N.pending = nil
        tell_ctx(pd.ctx, my_name() .. ': no zone change after 90s -- ' .. pd.label .. ' did not happen.')
    end
end)

-- v5.33: an item used by you (ring, Instant Warp -- by nav, aa warp or by hand): its reuse timer starts
windower.register_event('action', function(act)
    if not (act and (act.category == 5 or act.category == 4)) then return end
    local m = windower.ffxi.get_mob_by_target('me')
    if not (m and act.actor_id == m.id) then return end
    N.self_warp_t = os.clock()   -- v7.74: an item / spell of yours: a zone change after it isn't an NPC's
    if act.category ~= 5 then return end
    local it = res.items[act.param]
    if not it then return end
    for _, x in ipairs(ITEMS) do
        if x.name == it.en then
            N.used[x.name] = os.time()
            pcall(save_char)
            dbg(x.name .. ' used -- reuse timer started')
        end
    end
end)

windower.register_event('zone change', function(new_id, old_id)
    N.last_zone_t = os.clock()   -- v5.22
    N.came_from, N.came_t = old_id, os.clock()   -- v5.33
    if N.door_left then N.door_left() end   -- v5.46 (leaving the Mog House may come as a zone change)
    walk_stop(N.armed)
    N.armed = nil
    -- v8.33 (Mark, 12-29: "it says that abyssea tarongi travel is not unlocked with
    -- HORST. It is though. Maybe you need to monitor the conversation while I select
    -- it?"): you picked a destination at a warp NPC by hand (Horst) and it moved you
    -- -- that destination is open from now on ("unlocked:<map>:<place>", kept),
    -- whatever AA read from the menu's unlock bits
    do
        local mc = N.mapchoice
        N.mapchoice = nil
        if mc and os.clock() - mc.t < 30 and new_id ~= mc.zone and N.learned then
            local via = enter_dest(mc.map, 'enter', new_id)   -- an Abyssea Maw zone -> its Abyssea
            for _, e in ipairs(BY_MAP[mc.map] or {}) do
                if e.zone_name and (e.zone_id == new_id or (via and e.zone_id == via)) and not N.unlocked_for_me(mc.map, e.zone_name) then
                    local k0, old = 'unlocked:' .. mc.map .. ':' .. e.zone_name, N.learned['unlocked:' .. mc.map .. ':' .. e.zone_name]
                    N.learned[k0] = (type(old) == 'string' and old ~= '') and (old .. ',' .. my_name()) or my_name()
                    pcall(save_learned)
                    dbg(string.format('learned: %s takes you to %s -- open (taken by hand)', mc.name, e.zone_name))
                end
                if e.zone_name and (e.zone_id == new_id or (via and e.zone_id == via)) and mc.seq and #mc.seq > 0 then   -- v8.61
                    local ks, sv = 'mapseq:' .. mc.map .. ':' .. mc.name .. ':' .. e.zone_name, seq_str(mc.seq)
                    if N.learned[ks] ~= sv then
                        N.learned[ks] = sv
                        pcall(save_learned)
                        dbg(string.format('learned: %s -> %s answers %s (%s)', mc.name, e.zone_name, sv, ks))
                        say(string.format('learned: the menu answers for %s -> %s -- AA sends them itself from now on.', mc.name, e.zone_name))
                    end
                    say(string.format('learned: %s -> %s is unlocked for you; AA uses it from now on.', mc.name, e.zone_name))
                end
            end
        end
    end
    local ch = N.choice
    N.choice = nil
    local fixed = ch and FIXED_ONLY[ch.zone .. ':' .. ch.name]   -- v5.24: "return from whence you came" isn't a route
    if ch and fixed and not fixed[new_id] then ch = nil end
    if ch and N.is_not_zoner(ch.name) then ch = nil end   -- v7.73: a shop never moved you
    -- v7.74: you used an item (Warp Ring, Instant Warp...) or cast (Warp, Teleport)
    -- after that talk: that moved you, not the NPC
    if ch and N.self_warp_t and N.self_warp_t >= ch.t then ch = nil end
    if ch and os.clock() - ch.t < 30 and new_id ~= ch.zone then
        local k = 'npc:' .. ch.zone .. ':' .. ch.name .. ':' .. new_id
        -- v5.32: NPCs that sell a key item: the choice made WITHOUT it (buy and
        -- go in one menu) is kept apart from the one made with it
        if NEED_KI[ch.zone .. ':' .. ch.name] and ch.had_ki == false then k = k .. ':buy' end
        local sq = (ch.seq and #ch.seq > 1) and seq_str(ch.seq) or nil
        local L = N.learned[k]
        if type(L) ~= 'table' or L.menu ~= ch.menu or L.opt ~= ch.opt or L.unk ~= ch.unk or (ch.mh and not L.mh) or L.seq ~= sq then
            N.learned[k] = {menu = ch.menu, opt = ch.opt, unk = ch.unk, x = ch.x, y = ch.y, mh = ch.mh or nil, seq = sq}
            add_route(k, N.learned[k])   -- v5.22: usable right away
            save_learned()
            local Lk = N.learned[k]
            coroutine.schedule(function()   -- v5.23: where it put you (for the walk to the next warp)
                local m = windower.ffxi.get_mob_by_target('me')
                if m and tonumber(m.x) and zone_id() == new_id and N.learned[k] == Lk then
                    Lk.tx, Lk.ty = math.floor(m.x + 0.5), math.floor(m.y + 0.5)
                    for _, tr in ipairs(TR_TO[new_id] or {}) do
                        if tr.name == ch.name and tr.zone == ch.zone then tr.tx, tr.ty = Lk.tx, Lk.ty end
                    end
                    save_learned()
                end
            end, 6)
            dbg('learned: ' .. ch.name .. ' -> ' .. zname(new_id) .. ' = menu ' .. tostring(ch.menu) .. ' option ' .. tostring(ch.opt))
        end
    end
    next_scan = os.clock() + 20   -- NPC spots: once the new zone has loaded
    local pd = N.pending
    -- v7.76: walked through a zone line (no warp / NPC / item of yours): learn it
    local lp = N.last_pos
    if not pd and not (ch and os.clock() - ch.t < 30) and lp and lp.z == old_id and os.clock() - lp.t < 5
       and not (N.self_warp_t and os.clock() - N.self_warp_t < 20) then
        local linked = false
        for _, n in ipairs(ADJ[old_id] or {}) do if n == new_id then linked = true end end
        if linked then
            N.door_learn(old_id, new_id, lp.x, lp.y)
            coroutine.schedule(function()
                local m = windower.ffxi.get_mob_by_target('me')
                if m and tonumber(m.x) and zone_id() == new_id then N.door_learn(new_id, old_id, m.x, m.y) end
            end, 6)
        end
    end
    -- v7.76: a warp that landed in another zone than its name (Voidwatch
    -- "Garlaige Citadel" -> Sauromugue Champaign): learned, planned as that
    if pd and pd.c and pd.c.type and pd.to and new_id ~= pd.to and new_id ~= pd.from then
        local mk, to = pd.c.type, pd.to
        coroutine.schedule(function()
            local m = windower.ffxi.get_mob_by_target('me')
            if m and tonumber(m.x) and zone_id() == new_id and N.learned then
                N.learned['landz:' .. mk .. ':' .. to] = string.format('%d,%d,%d', new_id, math.floor(m.x + 0.5), math.floor(m.y + 0.5))
                save_learned()
                dbg('learned: the ' .. mk .. ' warp to ' .. zname(to) .. ' lands in ' .. zname(new_id) .. ' ' .. N.learned['landz:' .. mk .. ':' .. to])
            end
        end, 6)
    end
    N.pending, N.cur = nil, nil
    -- v6.82: a warp whose landing spot AA doesn't know (Unity ...): remember
    -- where it put you, so the next trip can tell how far that is from the goal
    if pd and pd.c and pd.c.type and new_id == pd.to then
        local mk, en = pd.c.type, pd.c.opt and pd.c.opt.entry
        local known = en and land_spot(mk, en)
        if not known then
            coroutine.schedule(function()
                local m = windower.ffxi.get_mob_by_target('me')
                if m and tonumber(m.x) and zone_id() == new_id then
                    N.learned['land:' .. mk .. ':' .. new_id] = string.format('%d,%d', math.floor(m.x + 0.5), math.floor(m.y + 0.5))
                    save_learned()
                    dbg('learned: ' .. mk .. ' warp to ' .. zname(new_id) .. ' lands at ' .. N.learned['land:' .. mk .. ':' .. new_id])
                end
            end, 6)
        end
    end
    -- v7.78 (Mark, 12-28: "why did it use Instant Warp instead of Warp Ring?"): an
    -- Instant Warp that didn't go off (Trusts being called) left this waiting,
    -- and you walking into Garlaige Citadel made THAT your home -- after which
    -- "Instant Warp -> Garlaige Citadel" beat walking in. Now only a warp of
    -- yours that went off (item / spell in the last 60 s) into a zone with a
    -- Home Point sets it.
    if AA_NAV_EXPECT_HOME and os.clock() - AA_NAV_EXPECT_HOME < 120 and (not pd or pd.home)
       and N.self_warp_t and os.clock() - N.self_warp_t < 60 and N.hp_zone(new_id) then
        AA_NAV_EXPECT_HOME = nil
        if N.home ~= new_id then N.home = new_id; save_char() end
    elseif AA_NAV_EXPECT_HOME and not (N.self_warp_t and os.clock() - N.self_warp_t < 60) then
        AA_NAV_EXPECT_HOME = nil
    end
    -- v5.12: a trip with more legs / an NPC to find at the end
    local g = N.goal
    if g then
        if new_id == g.to then
            -- v5.31: in the NPC's zone: an in-zone warp that lands closer
            -- (Reisenjima: Eschan Portal #8 by Emporox) when that is faster
            -- than walking, then find the NPC
            if g.mh then   -- v5.62: a Mog House: get in
                N.goal = nil
                coroutine.schedule(function() if zone_id() == g.to then N.enter_mh(g.ctx, g.label) end end, 6)
            elseif not g.npc then N.goal = nil
            else
                coroutine.schedule(function()
                    if N.goal ~= g then return end
                    if zone_id() ~= g.to then N.goal = nil; return end
                    local o = best_for(g.code)
                    if o and o.kind == 'device' and not o.locked and o.to == g.to then
                        tell_ctx(g.ctx, my_name() .. ': ' .. g.label .. ' -- ' .. opt_how(o) .. ' first.')
                        run_option(o, g.ctx, g.label, g.code, true)
                    else
                        N.goal = nil
                        start_seek(g.npc, g.to, g.x, g.y, g.ctx)
                    end
                end, 8)
            end
        elseif g.legs > 1 and os.clock() - g.t < 900 then
            g.legs = g.legs - 1
            coroutine.schedule(function()
                if N.goal ~= g or zone_id() ~= new_id then return end
                N.zone_settle(new_id)   -- v6.85
                if N.goal ~= g or zone_id() ~= new_id then return end
                local o2 = best_for(g.code)
                if g.prefer and new_id == g.via and g.to then   -- v6.82: the warp that was picked
                    for _, oo in ipairs(route(g.to)) do
                        if oo.kind == 'device' and oo.map == g.prefer and oo.entry and oo.entry.zone_id == g.to and not oo.locked then o2 = oo; break end
                    end
                end
                tell_ctx(g.ctx, my_name() .. ': carrying on to ' .. g.label .. '.')
                run_option(o2, g.ctx, g.label, g.code, true)
            end, 8)
        else
            N.goal = nil
        end
    end
    if pd then
        if pd.learn_key and N.learned[pd.learn_key] ~= new_id then
            N.learned[pd.learn_key] = new_id
            save_learned()
        end
        coroutine.schedule(function() tell_ctx(pd.ctx, my_name() .. ': arrived in ' .. zname(new_id) .. '.') end, 6)
    end
end)

windower.register_event('login', function() coroutine.schedule(load_char, 3) end)

-- ---------------------------------------------------------------------------
-- commands (called by aa_party.lua for //aa nav ..., /tell and /p "aa nav ...")
-- ---------------------------------------------------------------------------
function N.pick(row, party)
    gui_close()
    if row.trade then return row.trade(party) end   -- v5.49: aa trade list
    if party or N.gui_party then   -- v5.19: a list opened by your own "/p aa nav ..." picks for the whole party
        if aa_party_run then aa_party_run('aa nav ' .. row.code) else say('party commands are not loaded.') end
        return
    end
    run_option(row.opt, {reply = function(t) windower.add_to_chat(207, '[AA] ' .. t) end}, row.label, row.code)
end

local function show_unlocks()
    for _, m in ipairs(MAPS) do
        local set = N.locked[m.key]
        local total = #(BY_MAP[m.key] or {})
        if set then
            local n = 0
            for _ in pairs(set) do n = n + 1 end
            say(string.format('%-15s %d of %d unlocked', m.label, math.max(total - n, 0), total))
        else
            say(string.format('%-15s not read yet (touch any %s once)', m.label, m.label))
        end
    end
    say('Home Point (Warp Ring / Warp): ' .. (N.home and zname(N.home) or 'not known yet (warp home once)'))
end

-- v5.19: aa stop (typed, /p or /tell) also stops nav: walking, waiting, a
-- warp in progress, a trip with more legs, looking for an NPC. Not the
-- "aa stop" nav itself sends to stop AutoAttack's loop before travelling.
-- v5.31: true while the "aa stop" nav sent itself (before a warp) is going through
function aa_nav_guarded() return N.stop_guard ~= nil and os.clock() - N.stop_guard < 3 end
function aa_nav_stop()
    if N.stop_guard and os.clock() - N.stop_guard < 3 then return false end
    local busy = N.armed or N.cur or N.goal or N.seek or N.pending
    walk_stop(N.armed)
    N.armed = nil
    if N.cur then release_menu(N.cur); N.cur = nil end
    N.pending, N.goal, N.seek = nil, nil, nil
    if N.MW then windower.ffxi.run(false); N.MW = nil; busy = true end   -- v7.07
    gui_close()
    if aa_trade_stop and aa_trade_stop() then busy = true end   -- v5.49
    if N.rt_stop and N.rt_stop() then busy = true end   -- v6.11: a route walk
    if N.fb_stop and N.fb_stop() then busy = true end   -- v6.44: aa farm beads
    if N.vw_stop and N.vw_stop('aa stop') then busy = true end   -- v7.83: a Voidwalker farm
    if busy then windower.add_to_chat(207, '[AA] nav stopped.') end
    return busy and true or false
end

-- ctx = {src = 'local' | 'party' | 'tell', sender}; reply(text) answers the sender
function aa_nav_command(ctx, words, reply)
    if opt('enabled') == false then return reply(my_name() .. ': nav is off (nav.enabled = false).') end
    if tostring(words and words[1] or ''):lower() == 'unstick' then   -- v8.53: aa nav unstick
        N.menu_release_last('aa nav unstick')
        return reply(my_name() .. ': sent the menu close / release -- try moving now (if still stuck: zone or /logout).')
    end
    -- v7.25: "aa nav <place> force" -- go on without Sneak / Invisible whatever is on the way
    do
        local keep, force = {}, false
        for _, w in ipairs(words or {}) do if tostring(w):lower() == 'force' then force = true else keep[#keep + 1] = w end end
        if force or #keep > 0 then N.nav_force = force end
        words = keep
    end
    if not N.char then load_char() end
    ctx = {src = ctx.src, sender = ctx.sender, self = ctx.self, reply = reply}
    local q = table.concat(words or {}, ' ')
    local low = q:lower()
    if low == 'cancel' or low == 'stop' then
        gui_close()
        walk_stop(N.armed)
        N.armed = nil
        if N.cur then release_menu(N.cur); N.cur = nil end
        N.pending, N.goal, N.seek = nil, nil, nil
        if N.MW then windower.ffxi.run(false); N.MW = nil end   -- v7.07
        N.FG = nil   -- v7.33
        if N.rt_stop then N.rt_stop() end   -- v6.11
        return reply(my_name() .. ': nav cancelled.')
    end
    -- v7.33: aa nav <friend> -- ask where they are, go there, follow as they move
    do
        local fr = aa_friend_resolve and aa_friend_resolve(q)
        if fr then
            if fr == my_name() then return reply(my_name() .. ': that is you.') end
            return N.friend_go(ctx, fr, reply, N.nav_force)
        end
    end
    if N.rt_cmd and N.rt_cmd(ctx, q, low, reply) then return end   -- v6.11: aa nav rec / pt / <your route>
    local is_code = q:match('^#[zl]%d+$') or q:match('^#n%d+:')
    if ctx.src == 'party' and not is_code and q ~= '' then
        -- v5.19: a name in party chat. The one who said it gets the list and
        -- picks (the pick goes to everyone as "aa nav #<code>"); the others go
        -- only when the name is clear (one match, or an exact name), else they
        -- wait for that pick.
        local rows = search(q)
        if #rows == 0 then return reply('nav: nothing matches "' .. q .. '".') end
        if ctx.self then
            gui_show(q, rows)
            N.gui_party = true
            return
        end
        local exact = nil
        for _, r in ipairs(rows) do
            local n = r.label:lower():gsub(' %[.*$', ''):gsub(' %(.*%)$', '')
            if n == low then exact = r; break end
        end
        local r = exact or (#rows == 1 and rows[1]) or nil
        if not r then return reply(string.format('nav "%s": %d matches -- waiting for %s to pick one.', q, #rows, tostring(ctx.sender))) end
        return run_option(r.opt, ctx, r.label, r.code)
    end
    if ctx.src ~= 'local' then
        -- a code from a party pick, or a /tell: this character goes there its own fastest way
        if q == '' then return reply(my_name() .. ': aa nav <zone or place>') end
        local o, label = best_for(q)
        return run_option(o, ctx, label, code_for(q))
    end
    if low == '' or low == 'help' then
        return reply('aa nav <name> | <n> | p<n> | party <name> | next | prev | close | cancel | unlocks | routes | forget <name> | pos <x> <y> | rec <name> | pt | rec done | rec cancel | <your route>')
    end
    if low:find('^mesh rec') or low == 'mesh stop' or low == 'mesh walks' or low:find('^mesh forget') then   -- v7.64
        return N.mrec_cmd(low, reply)
    end
    if low == 'mesh check' or low == 'mesh validate' then   -- v7.69: every mesh file against GitHub's index
        local M = N.mesh()
        if not M or not M.validate then return reply('nav: mesh is off (nav.mesh = false) or nav_mesh.lua is missing.') end
        return coroutine.schedule(function() M.validate(function(t) reply(my_name() .. ': ' .. t) end) end, 0)
    end
    if low == 'mesh all' or low == 'mesh get' or low == 'mesh get all' then   -- v7.54: every zone's mesh now
        local M = N.mesh()
        if not M or not M.get_all then return reply('nav: mesh is off (nav.mesh = false) or nav_mesh.lua is missing.') end
        return coroutine.schedule(function() M.get_all(function(t) reply(my_name() .. ': ' .. t) end) end, 0)
    end
    if low == 'mesh' then return N.mesh_cmd(reply) end   -- v7.02
    if low == 'npcs' then return N.np_info(nil, reply) end   -- v7.61
    local nq = low:match('^npc%s+(.+)$')
    if nq then return N.np_info(nq, reply) end
    local mq = low:match('^mob%s+(.+)$')   -- v7.23: aa nav mob <name>
    if mq then return N.mob_info(mq, reply) end
    if low == 'close' then return gui_close() end
    if low == 'next' or low == 'prev' or low == 'previous' then   -- v5.20
        if not gui_page(low == 'next' and 1 or -1) then reply('nav: no other page.') end
        return
    end
    if low == 'unlocks' then return show_unlocks() end
    if low == 'routes' then   -- v5.22: routes learned by hand
        local n = 0
        for k, v in pairs(N.learned) do
            local z, name, to = tostring(k):match('^npc:(%d+):(.-):(%d+)$')
            if z and type(v) == 'table' then
                n = n + 1
                reply(string.format('%s (%s%s) -> %s', name, zname(tonumber(z)), v.mh and ', Mog House' or '', zname(tonumber(to))))
            end
        end
        if n == 0 then reply('nav: no routes learned yet -- use an NPC by hand once and AA remembers it.') end
        return
    end
    local fq = q:match('^[Ff]orget%s+(.+)$')
    if fq then   -- v5.22: drop a learned route that is wrong (a quest cutscene that moved you ...)
        local n, fl = 0, fq:lower()
        for k, v in pairs(N.learned) do
            local z, name, to = tostring(k):match('^npc:(%d+):(.-):(%d+)$')
            if z and type(v) == 'table' and name:lower():find(fl, 1, true) then
                N.learned[k] = nil
                n = n + 1
                for _, list in ipairs({TR_FROM[tonumber(z)] or {}, TR_TO[tonumber(to)] or {}}) do
                    for i = #list, 1, -1 do
                        if list[i].learned and list[i].name == name and list[i].to == tonumber(to) then table.remove(list, i) end
                    end
                end
            end
        end
        if n > 0 then save_learned() end
        return reply(string.format('nav: forgot %d learned route%s matching "%s".', n, n == 1 and '' or 's', fq))
    end
    local px, py = low:match('^pos%s+(%-?%d+)%s+(%-?%d+)$')
    if px then
        if N.gui then N.gui:pos(tonumber(px), tonumber(py)) end
        return reply('nav list moved to ' .. px .. ', ' .. py .. ' (nav.gui.x / y in aa_config.lua keeps it there).')
    end
    local pq = q:match('^[Pp][Aa][Rr][Tt][Yy]%s+(.+)$')
    if pq then
        if aa_party_run then return aa_party_run('aa nav ' .. pq) end
        return reply('party commands are not loaded.')
    end
    local pn, n = low:match('^(p?)(%d+)$')
    if n then
        local row = N.rows and N.rows[tonumber(n)]
        if not row then return reply('no line ' .. n .. ' -- search first: aa nav <name>') end
        return N.pick(row, pn == 'p')
    end
    if q:match('^#[zl]%d+$') or q:match('^#n%d+:') or q:match('^#r.+$') then
        local o, label = best_for(q)
        return run_option(o, ctx, label, q)
    end
    do   -- v7.85: a Voidwalker NM -- to the zone it is hunted in (aa farm <name> hunts it)
        local vt = N.VW_T and N.VW_T[low]
        if vt then
            local z = vt.g.zones[1]
            for _, zz in ipairs(vt.g.zones) do if zz == zone_id() then z = zz end end
            reply(string.format('nav: %s is a Voidwalker NM (%s, tier %d, %s Abyssite: no fixed spot) -- to %s; aa farm %s hunts it.',
                vt.name, vt.g.key, vt.tier, N.vw_kiname(vt.g, vt.tier), zname(z), vt.name))
            if z == zone_id() then return end
            local o, label = best_for('#z' .. z)
            return run_option(o, ctx, label, '#z' .. z)
        end
    end
    local rows = search(q)
    if #rows == 0 then
        gui_close()
        return reply('nav: nothing matches "' .. q .. '".')
    end
    -- v7.81 (Mark, 12-28: "if there is only one match/route, then use it right away
    -- instead of opening the gui"): one match -- off by its fastest way now
    if #rows == 1 and not rows[1].trade and rows[1].opt then
        gui_close()
        N.gui_party = false
        reply(string.format('nav: one match -- %s.', tostring(rows[1].label)))
        return run_option(rows[1].opt, ctx, rows[1].label, rows[1].code)
    end
    gui_show(q, rows)
    N.gui_party = false
end

-- ---------------------------------------------------------------------------
-- start
-- ---------------------------------------------------------------------------
do
    local ok, err = load_maps()
    if not ok then
        windower.add_to_chat(167, '[AA] nav: nav_maps.lua did not load (' .. tostring(err) .. ') -- aa nav is off.')
        function aa_nav_command(ctx, words, reply) reply('nav: warp data missing (nav_maps.lua) -- try "aa update force".') end
        return N
    end
    build_index()
    if windower.ffxi.get_info().logged_in then load_char() end
end

-- ===========================================================================
-- v5.45: aa buy <item or part of its name> [qty] (Mark, 2026-11-23: "This will
-- be most handy for the curio vendor moogle, and green thumb moogle, where there
-- are many sub menus of items and it's sometimes hard to know what menu to go
-- into to find which item"). AA knows what each moogle sells and in which of
-- its menus because it watched the shop lists come in -- "aa buy scan" at a
-- Curio Vendor Moogle opens every menu once by itself; menus you open by hand
-- (Green Thumb Moogle too) are learned the same way. Per character (Rhapsodies
-- unlock different items): data/shops_<name>.lua. Buying: talk to the moogle,
-- open that menu with packets (nothing shows), buy (0x083, a stack at a time),
-- close the menu.
-- ===========================================================================
local SHOP_NPCS = {['Curio Vendor Moogle'] = true, ['Green Thumb Moogle'] = true, ['Asrahd'] = true, ['Gate Guard'] = true,   -- v6.03: + Gate Guard
    ['Greeter Moogle'] = true}   -- v6.29: login campaign prizes
-- v5.61 (Mark, 2026-11-25: "for aa buy, lets include the items such as
-- reraise III scroll from Asrahd"): Asrahd (Aht Urhgan Whitegate I-8, the
-- Sanction guard) sells for Imperial Standing through his talk menu -- no shop
-- list comes in, the item is the menu answer. AA learns an item the first time
-- you buy it from him by hand (the menu answers you sent, and the item that
-- turned up in your inventory) and repeats those answers to buy it again, one
-- talk per item. The IS price is learned from his talk (your IS before/after).
local EV = {}   -- v5.61 (one local: nav.lua is at Lua's 200-locals limit)
EV.npcs = {['Asrahd'] = 'IS'}
EV.wares = {'instant reraise', 'reraise iii', 'instant warp', 'lambent', 'katana strap', 'axe grip', 'staff strap',
    'heat capacitor', 'power cooler', 'barrage turbine', 'galvanizer', 'ephramadian throne', 'glyph', 'evanessence',
    'dathaba', 'perdu', 'lieutenant', 'volunteer', 'mercenary', 'imperial dart', 'mamoolbane', 'lamiabane',
    'trollbane', 'luzaf', 'sneaking boots', 'trooper', 'sentinel shield', 'shark gun', 'puppet claws', 'singh kilij',
    'multiple ring', 'haten', 'priest', 'chaotic earring'}
EV.hint = {['Green Thumb Moogle'] = 'mog garden', ['Curio Vendor Moogle'] = "port san d'oria", ['Asrahd'] = 'asrahd'}
-- v6.03 (Mark, 2026-12-12: "aa buy warp, will it buy warp scrolls from gate
-- guards? ... yes please"): the conquest gate guards (city gates and outposts:
-- names ending ", T.K." San d'Oria, ", I.M." Bastok, ", W.W." Windurst) sell
-- for conquest points through their talk menu, like Asrahd. They count as one
-- shop, "Gate Guard": an item bought from any of them by hand once is learned
-- (the menu answers) and "aa buy" repeats it at the nearest guard (the live
-- menu ID is used, so the answers carry from one guard to the next).
EV.GUARD = 'Gate Guard'
EV.npcs[EV.GUARD] = 'CP'
EV.hint[EV.GUARD] = 'a conquest gate guard of your nation'
EV.guard_wares = {'instant warp', 'instant reraise', 'warp ring', 'signet'}
function EV.is_guard(name)
    return type(name) == 'string' and (name:find(', T%.K%.$') or name:find(', I%.M%.$') or name:find(', W%.W%.$')) and true or false
end
function EV.canon(name) return EV.is_guard(name) and EV.GUARD or name end
-- v6.29 (Mark, 2026-12-18: "I just bought a savory shank from greeter moogle
-- with FishVF. Can you please add that to the //aa buy shank or //aa buy
-- savory commands"): the Greeter Moogle (Windurst Walls, Port Jeuno, ...)
-- trades login campaign points for prizes through its talk menu, like
-- Asrahd: buy a prize by hand once and AA learns the menu answers. The
-- prizes change with each campaign, so a learned answer is tied to the
-- campaign it was learned in (kind = "event:December 2026", from the
-- moogle's greeting "... for the December 2026 login campaign ..."), and
-- AA won't replay it in another campaign (it could pick a different prize).
-- The price comes from its line "Savory shank costs 1000 points."
EV.GREETER = 'Greeter Moogle'
EV.npcs[EV.GREETER] = 'login points'
EV.hint[EV.GREETER] = 'greeter moogle'
EV.greeter_wares = {'savory shank', 'shank', 'savory'}
EV.camp = nil      -- {name = 'December 2026', t = os.clock()}: the campaign the moogle last named
EV.gprice = nil    -- {item = 'savory shank', price = 1000, t = os.clock()}
EV.GMON = {january = 1, february = 2, march = 3, april = 4, may = 5, june = 6, july = 7, august = 8,
    september = 9, october = 10, november = 11, december = 12}
function EV.is_event(e) return type(e) == 'table' and type(e.kind) == 'string' and e.kind:sub(1, 5) == 'event' end
function EV.camp_of(e) return type(e) == 'table' and type(e.kind) == 'string' and e.kind:match('^event:(.+)$') or nil end
-- the campaign now: what the moogle said last (this session), else this month
function EV.camp_now()
    if EV.camp then return EV.camp.name, true end
    return os.date('%B %Y'), false
end
windower.register_event('incoming text', function(original)
    if type(original) ~= 'string' or not original:find('Greeter Moogle', 1, true) then return end
    local t = original:gsub('[%c\127-\255]', ' ')
    local camp = t:match('for the (%a+ %d%d%d%d) login campaign')
    if camp and EV.GMON[camp:match('^(%a+)'):lower()] then EV.camp = {name = camp, t = os.clock()} end
    local item, price = t:match('Greeter Moogle : (.-) costs (%d+) points')
    if item then EV.gprice = {item = item:gsub('%s+', ' '):gsub('^ ', ''):gsub(' $', ''):lower(), price = tonumber(price), t = os.clock()} end
end)
-- v6.06 (Mark, 12-13: "please double check and fix buying 'instant warp' from
-- gate guards such as Achantere, T.K."): v6.03 only knew what you had bought
-- from a guard by hand, so "aa buy instant warp" still sent him to the Curio
-- Vendor Moogle. The guards' common stock is built in now: their menu answer
-- for an item is its stock number (an "update" answer, then the final one, as
-- the client sends when you pick it). No CP check before buying: the number
-- in the guard's talk is not your CP.
EV.guard_stock = {
    [4181] = {opt = 32929, price = 10},   -- Scroll of Instant Warp
    [4182] = {opt = 32928, price = 7},    -- Scroll of Instant Reraise
}
local SCAN_NPCS = {['Curio Vendor Moogle'] = true}   -- Green Thumb's menu also moves you out of the garden: learned by hand only
local B = {char = nil, cat = nil, ses = nil, run = nil, menu = {}}
local function shop_file() return data_file('shops_' .. my_name() .. '.lua') end
local function shop_cat()
    local n = my_name()
    if B.char ~= n then
        B.char = n
        B.cat = read_table(shop_file()) or {}
        -- v5.87 (Mark, 2026-11-30: "shops that are included / databased, are
        -- included and shipped with releases. They should not have to be
        -- researched again by other characters / players / mules"): aa_shops.lua
        -- (built by make_release.py from every data/shops_*.lua, shipped by aa
        -- update) fills in what this character hasn't learned itself. Safe for
        -- any character: a buy opens the menu and checks the live list (slot,
        -- price) first, so an item this character hasn't unlocked is refused.
        B.base = read_table(windower.addon_path .. 'aa_shops.lua')
        if not B.base and not B.fetching and aa_shops_fetch then   -- updated from v5.86 or older
            B.fetching = true
            coroutine.schedule(function()
                local ok, got = pcall(aa_shops_fetch)
                if ok and got then B.char = nil end   -- next aa buy reloads with it
            end, 0)
        end
        B.base = B.base or {}
        for npc, items in pairs(B.base) do
            if type(items) == 'table' then
                B.cat[npc] = B.cat[npc] or {}
                for id, e in pairs(items) do
                    if type(e) == 'table' and B.cat[npc][id] == nil then
                        B.cat[npc][id] = {slot = e.slot, price = e.price, seq = e.seq, kind = e.kind, per = e.per}
                    end
                end
            end
        end
        -- v5.54: slots learned before v5.54 could carry junk in the high byte
        -- (Grain Seeds 1027 = slot 3): the shop slot is one byte
        local fixed = false
        for _, items in pairs(B.cat) do
            for _, e in pairs(items) do
                if type(e) == 'table' and (e.slot or 0) > 255 then e.slot = e.slot % 256; fixed = true end
            end
        end
        if fixed then B.fix_save = true end
        -- v6.06: the gate guards' built-in stock (a learned entry wins)
        B.cat[EV.GUARD] = B.cat[EV.GUARD] or {}
        for id, g in pairs(EV.guard_stock) do
            if B.cat[EV.GUARD][id] == nil then
                B.cat[EV.GUARD][id] = {slot = 0, price = g.price, kind = 'event', per = 1,
                    seq = string.format('0,%d,0,1;0,%d,0,0', g.opt, g.opt)}
            end
        end
    end
    return B.cat
end
local function shop_save()
    local cat = shop_cat()
    local f = io.open(shop_file(), 'w')
    if not f then return end
    f:write('-- AutoAttack aa buy: what the moogles sell to ' .. B.char .. ' ([npc] = {[item id] = {slot, price, seq = menu steps}})\n')
    f:write('-- v5.87: only what differs from the shipped aa_shops.lua (the next release adds it there)\nreturn {\n')
    local npcs = {}
    for k in pairs(cat) do npcs[#npcs + 1] = k end
    table.sort(npcs)
    for _, npc in ipairs(npcs) do
        local ids = {}
        local bn = B.base and B.base[npc] or {}
        for id, e in pairs(cat[npc]) do
            local b = bn[id]
            if not (type(b) == 'table' and b.slot == e.slot and b.price == e.price and b.seq == e.seq and b.kind == e.kind
                and (b.per or 1) == (e.per or 1)) then ids[#ids + 1] = id end
        end
        table.sort(ids)
        if #ids > 0 then f:write(string.format('    [%q] = {\n', npc)) end
        for _, id in ipairs(ids) do
            local e = cat[npc][id]
            local it = res.items[id]
            local extra = ''
            if e.kind then extra = string.format(', kind = %q, per = %d', e.kind, e.per or 1) end   -- v5.61 (Asrahd)
            f:write(string.format('        [%d] = {slot = %d, price = %d, seq = %q%s},   -- %s\n', id, e.slot or 0, e.price or 0, e.seq or '',
                extra, it and it.en or '?'))
        end
        if #ids > 0 then f:write('    },\n') end
    end
    f:write('}\n')
    f:close()
end
local function parse_shop(data)
    local out = {}
    for p = 9, #data - 11, 12 do
        local price, item, slot = data:unpack('I', p), data:unpack('H', p + 4), data:byte(p + 6)   -- v5.54: slot is one byte (the next is junk)
        if item and item > 0 then out[#out + 1] = {item = item, slot = slot, price = price} end
    end
    return out
end
local function learn_list(npc, seq, list)
    local cat = shop_cat()
    cat[npc] = cat[npc] or {}
    local n = 0
    for _, e in ipairs(list) do
        cat[npc][e.item] = {slot = e.slot, price = e.price, seq = seq}
        n = n + 1
    end
    if n > 0 then shop_save() end
    return n
end

-- v5.61: Asrahd -- what is in the inventory (item id -> count)
function EV.inv_counts()
    local t = {}
    local b = windower.ffxi.get_items(0)
    if type(b) ~= 'table' then return t end
    for i = 1, (tonumber(b.max) or 80) do
        local x = b[i]
        if type(x) == 'table' and (x.id or 0) > 0 and x.id ~= 65535 then t[x.id] = (t[x.id] or 0) + (x.count or 0) end
    end
    return t
end
function EV.inv_count(id) return EV.inv_counts()[id] or 0 end
function EV.price_str(npc, e)
    local cur = EV.npcs[npc]
    if cur then return ((e.price or 0) > 0 and tostring(e.price) or '?') .. ' ' .. cur end
    return tostring(e.price or 0) .. ' gil'
end
-- a menu answer you sent Asrahd by hand: did an item turn up? (the answers
-- since the last item that turned up = how to buy it)
function EV.check(s, upto)
    if B.ses ~= s or not s.inv or #s.seq > upto then return end   -- a later answer checks instead
    local now = EV.inv_counts()
    for id, c in pairs(now) do
        local d = c - (s.inv[id] or 0)
        if d > 0 then
            local steps = {}
            for i = (s.last or 0) + 1, upto do steps[#steps + 1] = s.seq[i] end
            if #steps > 0 then
                local cat = shop_cat()
                cat[s.npc] = cat[s.npc] or {}
                local old = cat[s.npc][id]
                local kind, price = 'event', old and old.price or 0
                if s.npc == EV.GREETER then   -- v6.29: tied to this campaign; price from "X costs N points."
                    kind = 'event:' .. (EV.camp_now())
                    local g, nm = EV.gprice, (res.items[id] and res.items[id].en or ''):lower()
                    if g and os.clock() - g.t < 120 and (g.item == nm or g.item == (res.items[id] and res.items[id].enl or ''):lower()) then
                        price = g.price
                    end
                end
                cat[s.npc][id] = {slot = 0, price = price, seq = seq_str(steps), kind = kind, per = d}
                shop_save()
                local pp = B.pend
                if pp and pp.npc == s.npc and pp.id == id and pp.bal == s.bal then pp.n = pp.n + d
                else B.pend = {npc = s.npc, id = id, n = d, bal = s.bal} end
                windower.add_to_chat(207, string.format('[AA] buy: learned %s from %s -- next time "aa buy %s [qty]".',
                    res.items[id] and res.items[id].en or tostring(id), s.npc, (res.items[id] and res.items[id].en or ''):lower()))
                dbg(string.format('buy: learned %d (x%d) from %s (%s)', id, d, s.npc, seq_str(steps)))
            end
        end
    end
    s.inv, s.last = now, upto
end

-- watch what the player opens by hand (and catch our own runs' packets)
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if id ~= 0x05B or injected then return end
    local p = packets.parse('outgoing', data)
    local mob = p['Target Index'] and windower.ffxi.get_mob_by_index(p['Target Index'])
    local sname = mob and EV.canon(mob.name)   -- v6.03: every gate guard = "Gate Guard"
    if not (mob and SHOP_NPCS[sname]) then return end
    local s = B.ses
    if not s or s.idx ~= p['Target Index'] or os.clock() - s.t > 60 then
        s = {npc = sname, idx = p['Target Index'], seq = {}, t = os.clock()}
        B.ses = s
    end
    s.seq[#s.seq + 1] = {menu = p['Menu ID'], opt = p['Option Index'], unk = p['_unknown1'] or 0, auto = p['Automated Message'] and true or false}
    s.t = os.clock()
    if EV.npcs[sname] and not B.run then   -- v5.61
        local upto = #s.seq
        coroutine.schedule(function() EV.check(s, upto) end, sname == EV.GREETER and 4 or 2.5)   -- v6.29
    end
end)
windower.register_event('incoming chunk', function(id, data, modified, injected, blocked)
    if injected then return end
    local r = B.run
    if id == 0x034 or id == 0x032 then
        local p = packets.parse('incoming', data)
        local mob = p['NPC Index'] and windower.ffxi.get_mob_by_index(p['NPC Index'])
        local sname = mob and EV.canon(mob.name)   -- v6.03
        if mob and SHOP_NPCS[sname] then
            B.menu[sname] = p['Menu ID']
            if not r then
                B.ses = {npc = sname, idx = p['NPC Index'], seq = {}, t = os.clock()}   -- a new talk: new steps
                if EV.npcs[sname] then   -- v5.61: what you have now + your IS (his menu's first number)
                    local bal = id == 0x034 and data:unpack('I', 9) or nil
                    if sname == EV.GREETER then bal = nil end   -- v6.29: price comes from its chat line
                    B.ses.inv, B.ses.last, B.ses.bal = EV.inv_counts(), 0, bal
                    local pp = B.pend   -- bought by hand last talk: the IS it took
                    if pp and pp.npc == sname and pp.bal and bal and bal < pp.bal and (pp.bal - bal) % pp.n == 0 then
                        local e = shop_cat()[pp.npc] and shop_cat()[pp.npc][pp.id]
                        if e then e.price = (pp.bal - bal) / pp.n; shop_save() end
                    end
                    B.pend = nil
                end
            end
        end
        if r and r.stage == 'menu' and p['NPC'] == r.npc_id then
            if id == 0x034 then r.bal = data:unpack('I', 9) end   -- v5.61 (Asrahd: your IS)
            r.menu, r.stage = p['Menu ID'], 'shop'
            return true   -- our menu: never drawn
        end
        return
    end
    if id == 0x03C then
        local list = parse_shop(data)
        if r and r.stage == 'shop' then
            for _, e in ipairs(list) do r.items[e.item] = e end
            r.got_shop = os.clock()
            return true   -- no buy window
        end
        local s = B.ses
        if s and os.clock() - s.t < 15 and #s.seq > 0 then
            local n = learn_list(s.npc, seq_str(s.seq), list)
            if n > 0 then dbg(string.format('buy: learned %d items from %s (%s)', n, s.npc, seq_str(s.seq))) end
        end
        return
    end
    if id == 0x03F and r and r.stage == 'buying' then
        local cnt = data:unpack('I', 9) or 0
        r.ack = (r.ack or 0) + cnt
        r.ack_t = os.clock()
    end
end)

local function shop_mob(names)
    local best, bd = nil, nil
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if names[name] or (names[EV.GUARD] and EV.is_guard(name)) then   -- v6.03: any gate guard
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and (m.id or 0) > 0 then
                local d = math.sqrt(m.distance or 0)
                if not bd or d < bd then best, bd = m, d end
            end
        end
    end
    return best, bd
end
local function wait_for(cond, secs)
    local t0 = os.clock()
    while not cond() and os.clock() - t0 < secs do coroutine.sleep(0.1) end
    return cond()
end
-- walk to a moogle 6-50y away (the nav walk is for warps; this one is short)
local function walk_to(mob, reply)
    local t0 = os.clock()
    while os.clock() - t0 < 25 do
        local m = windower.ffxi.get_mob_by_index(mob.index)
        local me_m = windower.ffxi.get_mob_by_target('me')
        if not (m and me_m) then break end
        local d = math.sqrt(m.distance or 0)
        if d <= 4 then windower.ffxi.run(false); return true end
        windower.ffxi.run(m.x - me_m.x, m.y - me_m.y)
        coroutine.sleep(0.1)
    end
    windower.ffxi.run(false)
    return false
end
local function poke(mob)
    windower.ffxi.run(false)
    set_target(mob.index)
    coroutine.sleep(0.2)
    packets.inject(packets.new('outgoing', 0x01A, {
        ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
end
local function send_steps(r, steps)
    for i, st in ipairs(steps) do
        local pk = packets.new('outgoing', 0x05B)
        pk['Target'] = r.npc_id
        pk['Option Index'] = st.opt
        pk['_unknown1'] = st.unk or 0
        pk['Target Index'] = r.npc_index
        pk['Automated Message'] = st.auto and true or false
        pk['_unknown2'] = 0
        pk['Zone'] = zone_id()
        pk['Menu ID'] = r.menu or st.menu
        packets.inject(pk)
        coroutine.sleep(i < #steps and 0.6 or 0.2)
    end
end
local function close_run(r)
    release_menu({menu = r.menu, npc_id = r.npc_id, npc_index = r.npc_index})
    if B.run == r then B.run = nil end
end
local function free_slots()
    local b = windower.ffxi.get_items(0)
    if type(b) ~= 'table' then return 0 end
    return (tonumber(b.max) or 80) - (tonumber(b.count) or 0)
end
local function gil_now()
    local it = windower.ffxi.get_items()
    return type(it) == 'table' and tonumber(it.gil) or nil
end
local function item_name(id) local it = res.items[id]; return it and it.en or ('item ' .. tostring(id)) end

-- one menu of a moogle: talk, open it with the remembered steps, catch the list
local function open_shop(mob, steps)
    local r = {npc_id = mob.id, npc_index = mob.index, npc = mob.name, stage = 'menu', items = {}}
    B.run = r
    poke(mob)
    if not wait_for(function() return r.stage ~= 'menu' end, 3) then
        poke(mob)
        if not wait_for(function() return r.stage ~= 'menu' end, 3) then
            if B.run == r then B.run = nil end
            return nil, mob.name .. ' did not answer'
        end
    end
    send_steps(r, steps)
    wait_for(function() return r.got_shop ~= nil end, 3)
    if r.got_shop then wait_for(function() return os.clock() - r.got_shop > 0.6 end, 1.5) end   -- big shops: several packets
    return r
end

-- v5.61: Asrahd: one talk per item -- talk (menu hidden), the learned
-- answers, wait for the item, close
function EV.talk(mob, steps)
    local r = {npc_id = mob.id, npc_index = mob.index, npc = mob.name, stage = 'menu', items = {}}
    B.run = r
    poke(mob)
    if not wait_for(function() return r.stage ~= 'menu' end, 3) then
        poke(mob)
        if not wait_for(function() return r.stage ~= 'menu' end, 3) then
            if B.run == r then B.run = nil end
            return nil
        end
    end
    return r
end
function EV.close(r, steps)
    local last = steps[#steps]
    if last and last.auto then release_menu({menu = r.menu, npc_id = r.npc_id, npc_index = r.npc_index})
    else release_menu(nil) end   -- his talk already ended with your answer
    if B.run == r then B.run = nil end
end
function EV.buy_run(ctx, npc, id, qty, reply, mob)
    local e = shop_cat()[npc][id]
    local steps = seq_parse(e.seq)
    if #steps == 0 then return reply(my_name() .. ': AA has no menu answers for ' .. item_name(id) .. ' -- buy one from ' .. npc .. ' by hand once.') end
    if npc == EV.GREETER then   -- v6.29: only in the campaign it was learned in
        local was, now, heard = EV.camp_of(e), EV.camp_now()
        if was and was ~= now then
            if heard then
                return reply(string.format('%s: %s was learned in the %s login campaign; this is the %s one -- buy one from the Greeter Moogle by hand once so AA relearns it.',
                    my_name(), item_name(id), was, now))
            end
            return reply(string.format('%s: %s was learned in the %s login campaign -- talk to the Greeter Moogle once (open its menu and close it) so AA hears which campaign is on, then aa buy again.',
                my_name(), item_name(id), was))
        end
    end
    local it = res.items[id]
    local stack = (it and tonumber(it.stack)) or 1
    local per = math.max(1, e.per or 1)
    local free = free_slots()
    if free < 1 then return reply(my_name() .. ': no free inventory slot.') end
    local have = EV.inv_count(id)
    local room = free * stack + ((have > 0 and stack > 1) and (stack - have % stack) % stack or 0)
    if qty > room then
        qty = room
        reply(string.format('%s: room for %d only -- buying %d.', my_name(), room, qty))
    end
    local bought, prev_bal, why = 0, nil, nil
    while bought < qty do
        local before = EV.inv_count(id)
        local r = EV.talk(mob, steps)
        if not r then why = npc .. ' did not answer'; break end
        if npc == EV.GUARD or npc == EV.GREETER then r.bal = nil end   -- v6.06: the guard's talk number is not your CP (v6.29: nor the Greeter's points)
        if prev_bal and r.bal and r.bal < prev_bal and (prev_bal - r.bal) % per == 0 and e.price ~= (prev_bal - r.bal) / per then
            e.price = (prev_bal - r.bal) / per; shop_save()
        end
        if e.price and e.price > 0 and r.bal and r.bal < e.price then
            EV.close(r, {{auto = true}})
            why = string.format('not enough %s (%d, one costs %d)', EV.npcs[npc] or 'points', r.bal, e.price)
            break
        end
        prev_bal = r.bal
        send_steps(r, steps)
        local got = wait_for(function() return EV.inv_count(id) > before end, npc == EV.GREETER and 6 or 4)
        EV.close(r, steps)
        if not got then
            why = (npc == EV.GUARD) and 'nothing came (enough conquest points? a guard of your own nation?)'
                or (npc == EV.GREETER) and 'nothing came (enough login points? already took your limit this campaign?)'
                or ('nothing came (' .. (EV.npcs[npc] or 'points') .. ', rank, or not unlocked on this character?)')
            break
        end
        bought = bought + (EV.inv_count(id) - before)
        coroutine.sleep(1.0)
    end
    -- price not known yet: one more talk shows what the last one took
    if bought > 0 and (e.price or 0) == 0 and prev_bal then
        coroutine.sleep(0.5)
        local r = EV.talk(mob, steps)
        if r then
            if r.bal and r.bal < prev_bal then e.price = math.floor((prev_bal - r.bal) / per + 0.5); shop_save() end
            EV.close(r, {{auto = true}})
        end
    end
    if bought > 0 then
        reply(string.format('%s: bought %d %s from %s%s%s.', my_name(), bought, item_name(id), npc,
            (e.price or 0) > 0 and string.format(' for %d %s', math.floor(bought / per) * e.price, EV.npcs[npc] or '') or '',
            why and (' -- stopped: ' .. why) or ''))
    else
        reply(string.format('%s: %s did not sell %s -- %s.', my_name(), npc, item_name(id), why or '?'))
    end
end

local function buy_run(ctx, npc, id, qty, reply)
    local e = shop_cat()[npc][id]
    local mob, d = shop_mob({[npc] = true})
    if not mob then return reply(my_name() .. ': no ' .. npc .. ' here.') end
    if d > 6 then
        if d > (tonumber(opt('walk_range')) or 50) then
            return reply(string.format('%s: %s is %dy away -- walk closer (aa nav %s).', my_name(), npc, math.floor(d + 0.5), npc:lower()))
        end
        if not walk_to(mob, reply) then return reply(my_name() .. ': could not get to ' .. npc .. '.') end
    end
    if EV.is_event(e) then return EV.buy_run(ctx, npc, id, qty, reply, mob) end   -- v5.61 (Asrahd), v6.29 event:<campaign>
    local it = res.items[id]
    local stack = (it and tonumber(it.stack)) or 1
    local cost = (e.price or 0) * qty
    local gil = gil_now()
    if gil and cost > gil then
        return reply(string.format('%s: %d %s cost %d gil -- you have %d.', my_name(), qty, item_name(id), cost, gil))
    end
    local need = math.ceil(qty / math.max(1, stack))
    local free = free_slots()
    if free < 1 then return reply(my_name() .. ': no free inventory slot.') end
    if need > free then
        qty = free * stack
        reply(string.format('%s: room for %d stack(s) only -- buying %d.', my_name(), free, qty))
    end
    local r, why = open_shop(mob, seq_parse(e.seq))
    if not r then return reply(my_name() .. ': ' .. why .. '.') end
    local fresh = r.items[id]
    if not fresh then
        close_run(r)
        return reply(string.format('%s: %s is not in that menu any more -- "aa buy scan" (or open its menu once by hand).', my_name(), item_name(id)))
    end
    if fresh.slot ~= e.slot or fresh.price ~= e.price then
        e.slot, e.price = fresh.slot, fresh.price
        shop_save()
    end
    r.stage, r.ack = 'buying', 0
    local left, bought = qty, 0
    while left > 0 do
        local n = math.min(left, stack)
        local before = r.ack
        packets.inject(packets.new('outgoing', 0x083, {['Count'] = n, ['_unknown2'] = 0, ['Shop Slot'] = fresh.slot, ['_unknown3'] = 0, ['_unknown4'] = 0}))
        if not wait_for(function() return r.ack > before end, 3) then break end
        bought = bought + (r.ack - before)
        left = qty - bought
        coroutine.sleep(0.4)
    end
    close_run(r)
    if bought > 0 then
        reply(string.format('%s: bought %d %s for %d gil.', my_name(), bought, item_name(id), bought * (fresh.price or 0)))
    else
        reply(string.format('%s: %s did not sell %s (gil, inventory, or not unlocked on this character?).', my_name(), npc, item_name(id)))
    end
end

local function buy_scan(reply)
    local mob, d = shop_mob(SCAN_NPCS)
    if not mob then return reply(my_name() .. ': no Curio Vendor Moogle here (Port San d\'Oria / Port Bastok / Port Windurst). Green Thumb Moogle: open its shop menus once by hand.') end
    if d > 6 then
        if d > (tonumber(opt('walk_range')) or 50) or not walk_to(mob, reply) then
            return reply(string.format('%s: walk to the %s (%dy) and try again.', my_name(), mob.name, math.floor(d + 0.5)))
        end
    end
    reply(my_name() .. ': looking through every menu of the ' .. mob.name .. ' (a few seconds each)...')
    local found, menus, z0 = 0, 0, zone_id()
    for o = 1, 12 do
        if zone_id() ~= z0 then break end
        local r, why = open_shop(mob, {{opt = o, unk = 0, auto = false}})
        if not r then reply(my_name() .. ': scan stopped -- ' .. why .. '.'); break end
        local list = {}
        for _, e in pairs(r.items) do list[#list + 1] = e end
        close_run(r)
        if #list > 0 then
            menus = menus + 1
            found = found + learn_list(mob.name, seq_str({{menu = r.menu, opt = o, unk = 0, auto = false}}), list)
        end
        coroutine.sleep(1.5)
    end
    reply(string.format('%s: %s -- %d menus, %d items seen (new ones in data/shops_%s.lua; the next release ships them).', my_name(), mob.name, menus, found, my_name()))
end

-- aa buy [scan | list [text] | <item> [qty]]
-- v8.02 (Mark, 12-28: "as needed, plan should include buying warp scroll from curio
-- moogle"): Instant Warp scrolls topped up to nav.warp_scrolls (2) when a Curio
-- Vendor Moogle is within reach (50y: Port San d'Oria / Bastok / Windurst --
-- where Home Point / Instant Warp land you) -- at aa farm, and before a farm
-- trip leaves the zone. Blocks (call it in a coroutine).
-- v8.11 (Mark, 12-28: "Instant warp and Instant Reraise III are EX RARE.. you can
-- only have 1"): a Rare item is never wanted more than once
function N.keep_n(id, want)
    local it = res.items[id]
    if it and math.floor((tonumber(it.flags) or 0) / 32768) % 2 == 1 then return math.min(want, 1) end
    return want
end
function N.warp_restock(ctx, reply)
    local npc = 'Curio Vendor Moogle'
    local cat = shop_cat()
    if not cat[npc] then return false end
    local mob, d = shop_mob({[npc] = true})
    if not mob or d > (tonumber(opt('walk_range')) or 50) then return false end
    local did = false
    local want = N.keep_n(4181, tonumber(opt('warp_scrolls')) or 1)
    local have = EV.inv_count(4181)
    if want > 0 and have < want and cat[npc][4181] then
        reply(string.format('%s: %d Instant Warp scroll%s -- buying %d at the %s first.', my_name(), have, have == 1 and '' or 's', want - have, npc))
        buy_run(ctx, npc, 4181, want - have, reply)
        coroutine.sleep(1)
        did = true
    end
    -- v8.07: Sneak / Invisible tools too (nav.pots_keep)
    local keep = tonumber(opt('pots_keep')) or 12
    for _, id in ipairs({4164, 4165}) do   -- Prism Powder, Silent Oil
        local h = EV.inv_count(id)
        if keep > 0 and h < keep and cat[npc][id] then
            reply(string.format('%s: %d %s -- buying %d at the %s.', my_name(), h, item_name(id), keep - h, npc))
            buy_run(ctx, npc, id, keep - h, reply)
            coroutine.sleep(1.5)
            did = true
        end
    end
    return did
end
-- v8.09 (Mark, 12-28: "it jus tried to leave Jeuno town without getting a new
-- Instant Warp scroll. We need to ensure that is stocked up before leaving. Lets
-- also include stocking up on pots (36 silent oils, and 36 prism powders)"): the
-- Curio Vendor Moogles AA knows (Port San d'Oria, Port Bastok, Port Windurst)
N.CURIO = {{232, 52, -114}, {236, 82, -241}, {240, 214, 217}}
function N.restock_need()
    local low = tonumber(opt('pots_low')) or 12
    return (N.keep_n(4181, tonumber(opt('warp_scrolls')) or 1)) > EV.inv_count(4181)
        or (low > 0 and (EV.inv_count(4164) < low or EV.inv_count(4165) < low))
end
-- in a coroutine: to the quickest Curio Vendor Moogle and top up (alive(): go on waiting)
function N.restock_trip(ctx, reply, alive)
    if opt('restock_trip') == false or not N.restock_need() then return false end
    if N.warp_restock(ctx, reply) then return true end   -- one right here
    local best, bl, bq
    for _, c in ipairs(N.CURIO) do
        local q = string.format('#n%d:%d:%d:Curio Vendor Moogle', c[1], c[2], c[3])
        local o, label = best_for(q)
        if o and (not best or (o.time or 1e9) < (best.time or 1e9)) then best, bl, bq = o, label, q end
    end
    if not best then return false end
    reply(string.format('%s: %d Instant Warp, %d Prism Powder, %d Silent Oil -- to the Curio Vendor Moogle first (%s).', my_name(),
        EV.inv_count(4181), EV.inv_count(4164), EV.inv_count(4165), tostring(bl)))
    run_option(best, ctx, bl, bq)
    local t0 = os.clock()
    while os.clock() - t0 < 600 and (not alive or alive()) do
        coroutine.sleep(2)
        local mob, d = shop_mob({['Curio Vendor Moogle'] = true})
        if mob and d <= 8 then break end
    end
    if alive and not alive() then return false end
    coroutine.sleep(1)
    return N.warp_restock(ctx, reply)
end
-- v8.10 (Mark, 12-28: "anytime a //aa nav, //aa farm, takes the player away from
-- towns to somewhere that adventuring and fighting and stealth is needed, lets
-- make sure we stock up on Instant Warp, Instant Reraise III, 36 Pots, 36 Red
-- Curry Bun, .. these as a minumum"): a trip from a town to a zone that isn't
-- one tops these up first (the Curio Vendor Moogle's, then Asrahd's), at most
-- once per 10 min; then the trip goes on from where you are
N.TOWN = {}
for _, z in ipairs({26, 48, 50, 53, 80, 87, 94, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246,
                    247, 248, 249, 250, 252, 256, 257, 280, 284}) do N.TOWN[z] = true end
N.STOCK = {
    {id = 4181, key = 'warp_scrolls', def = 1},    -- Instant Warp (Rare / Ex: 1)
    {id = 6697, key = 'reraise_keep', def = 1},    -- Instant Reraise III (Rare / Ex: 1)
    {id = 4164, key = 'pots_keep', def = 72},      -- Prism Powder (v9.06: 72)
    {id = 4165, key = 'pots_keep', def = 72},      -- Silent Oil (v9.06: 72)
    {id = 5759, key = 'food_keep', def = 36},      -- Red Curry Bun
}
N.SELLER_AT = {['Curio Vendor Moogle'] = N.CURIO, ['Asrahd'] = {{50, 0, 11}}}
function N.stock_short()
    local out = {}
    for _, s in ipairs(N.STOCK) do
        local want = N.keep_n(s.id, tonumber(opt(s.key)) or s.def)
        local have = EV.inv_count(s.id)
        if want > 0 and have < want then out[#out + 1] = {id = s.id, want = want} end
    end
    return out
end
function N.stock_gate(o, ctx, label, code)
    if opt('stock_up') == false then return false end
    if not N.TOWN[zone_id()] or N.TOWN[o.to] then return false end
    if os.clock() - (N.STOCK_T or -9999) < 600 then return false end
    local short = N.stock_short()
    if #short == 0 then return false end
    N.STOCK_T = os.clock()
    N.goal = nil   -- v8.12: the trip is planned again after the stock-up (no leg carried on meanwhile)
    coroutine.schedule(function()
        N.STOCKING = true
        N.stock_up(ctx, function(s) tell_ctx(ctx, s) end, short)
        N.STOCKING = nil
        coroutine.sleep(1)
        local o2 = best_for(code)
        tell_ctx(ctx, string.format('%s: stocked -- on to %s.', my_name(), tostring(label)))
        run_option(o2, ctx, label, code)
    end, 0)
    return true
end
-- in a coroutine: within reach of npc (the quickest of its spots), true when there
function N.go_to_npc(ctx, npc)
    local mob, d = shop_mob({[npc] = true})
    if mob and d <= (tonumber(opt('walk_range')) or 50) then return true end
    local best, bl, bq
    for _, c in ipairs(N.SELLER_AT[npc] or {}) do
        local q = string.format('#n%d:%d:%d:%s', c[1], c[2], c[3], npc)
        local o, label = best_for(q)
        if o and o.kind ~= 'none' and (not best or (o.time or 1e9) < (best.time or 1e9)) then best, bl, bq = o, label, q end
    end
    if not best then return false end
    run_option(best, ctx, bl, bq)
    local t0 = os.clock()
    while os.clock() - t0 < 600 do
        coroutine.sleep(2)
        mob, d = shop_mob({[npc] = true})
        if mob and d <= 8 then return true end
    end
    return false
end
function N.stock_up(ctx, reply, short)
    short = short or N.stock_short()
    local cat = shop_cat()
    local by, list = {}, {}
    for _, s in ipairs(short) do
        local npc = nil
        if cat['Curio Vendor Moogle'] and cat['Curio Vendor Moogle'][s.id] then npc = 'Curio Vendor Moogle'
        else
            for n, items in pairs(cat) do if N.SELLER_AT[n] and type(items) == 'table' and items[s.id] then npc = n end end
        end
        list[#list + 1] = string.format('%s %d/%d', item_name(s.id), EV.inv_count(s.id), s.want)
        if npc then by[npc] = by[npc] or {}; table.insert(by[npc], s)
        else reply(string.format('%s: no known seller of %s -- buy it by hand once (AA learns the shop).', my_name(), item_name(s.id))) end
    end
    reply(string.format('%s: stocking up before heading out -- %s.', my_name(), table.concat(list, ', ')))
    for _, npc in ipairs({'Curio Vendor Moogle', 'Asrahd'}) do
        if by[npc] then
            if N.go_to_npc(ctx, npc) then
                coroutine.sleep(1)
                for _, s in ipairs(by[npc]) do
                    local need = s.want - EV.inv_count(s.id)
                    if need > 0 then buy_run(ctx, npc, s.id, need, reply); coroutine.sleep(1.5) end
                end
            else
                reply(string.format('%s: could not get to the %s -- going on without.', my_name(), npc))
            end
        end
    end
end
function N.restock_due()
    local keep = tonumber(opt('pots_keep')) or 12
    return (N.keep_n(4181, tonumber(opt('warp_scrolls')) or 1)) > EV.inv_count(4181)
        or (keep > 0 and (EV.inv_count(4164) < keep or EV.inv_count(4165) < keep))
end
function aa_buy_command(ctx, words, reply)
    local w = {}
    for _, x in ipairs(words or {}) do w[#w + 1] = x end
    local first = (w[1] or ''):lower()
    if first == '' then
        return reply('aa buy <item or part of its name> [qty] | aa buy pots [n] (Prism Powder + Silent Oil up to n each) | aa buy list [text] | aa buy scan (at a Curio Vendor Moogle) | Asrahd: buy an item from him by hand once')
    end
    if B.run then return reply(my_name() .. ': a purchase is already running.') end
    if first == 'scan' then return coroutine.schedule(function() buy_scan(reply) end, 0) end
    if first == 'empring' or first == 'emporox' then return aa_getempring_command(ctx, w, reply) end   -- v8.23
    -- v6.08 (Mark, 2026-12-14: "aa buy pots 36 ... buy up silent oils and prism
    -- powders until you have 36 of each. So if I have 0 powders and 10 oils, it
    -- will buy 36 powders and then 26 oils"): tops both up to N in your
    -- inventory, Prism Powder first, from the closest shop that sells each.
    if first == 'pots' or first == 'pot' then
        local want = math.max(1, math.floor(tonumber(w[2]) or 12))
        return coroutine.schedule(function()
            local done_any = false
            for _, id in ipairs({4164, 4165}) do   -- Prism Powder, Silent Oil
                local need = want - EV.inv_count(id)
                if need <= 0 then
                    reply(string.format('%s: %s -- already have %d.', my_name(), item_name(id), EV.inv_count(id)))
                else
                    local npc, near = nil, false
                    for n, items in pairs(shop_cat()) do
                        if type(items) == 'table' and items[id] then
                            local here = shop_mob({[n] = true}) ~= nil
                            if not npc or (here and not near) then npc, near = n, here end
                        end
                    end
                    if not npc then
                        reply(string.format('%s: no known shop sells %s.', my_name(), item_name(id)))
                    elseif not near then
                        reply(string.format('%s: %s is sold by the %s -- go there first (aa nav %s).', my_name(), item_name(id), npc, EV.hint[npc] or npc:lower()))
                    else
                        reply(string.format('%s: %s -- have %d, buying %d.', my_name(), item_name(id), want - need, need))
                        buy_run(ctx, npc, id, need, reply)
                        done_any = true
                        coroutine.sleep(1.5)
                    end
                end
            end
            if done_any then
                reply(string.format('%s: now %d Prism Powder, %d Silent Oil.', my_name(), EV.inv_count(4164), EV.inv_count(4165)))
            end
        end, 0)
    end
    local qty = 1
    if #w > 1 and tonumber(w[#w]) then qty = math.max(1, math.floor(tonumber(w[#w]))); table.remove(w) end
    local listing = (first == 'list')
    if listing then table.remove(w, 1) end
    local q = table.concat(w, ' '):lower():gsub('^%s+', ''):gsub('%s+$', '')
    if B.fix_save then B.fix_save = nil; shop_save() end   -- v5.54
    -- v5.54: every word of the text starts a word of the name, in order
    -- ("sar cot" = Saruta Cotton, "w tea" = Win. Tea Leaves)
    local qw = {}
    for x in q:gmatch('%S+') do qw[#qw + 1] = x end
    local function word_starts(name)
        if #qw == 0 then return false end
        local nw = {}
        for x in name:gmatch("[%w']+") do nw[#nw + 1] = x end
        local j = 1
        for _, x in ipairs(qw) do
            x = x:gsub('[^%w\']', '')
            while j <= #nw and nw[j]:sub(1, #x) ~= x do j = j + 1 end
            if j > #nw then return false end
            j = j + 1
        end
        return true
    end
    -- matches: the moogles here first, then by name
    local here = {}
    for name in pairs(SHOP_NPCS) do if shop_mob({[name] = true}) then here[name] = true end end
    local hits = {}
    for npc, items in pairs(shop_cat()) do
        for id, e in pairs(items) do
            local it = res.items[id]
            if it then
                local n, nl = it.en:lower(), (it.enl or ''):lower()
                if q == '' or n:find(q, 1, true) or nl:find(q, 1, true) or word_starts(n) or word_starts(nl) then
                    hits[#hits + 1] = {npc = npc, id = id, e = e, name = it.en, exact = (n == q or nl == q), here = here[npc] and true or false}
                end
            end
        end
    end
    table.sort(hits, function(a, b)
        if a.exact ~= b.exact then return a.exact end
        if a.here ~= b.here then return a.here end
        if a.name ~= b.name then return a.name < b.name end
        return a.npc < b.npc
    end)
    if next(shop_cat()) == nil then
        return reply(my_name() .. ': AA does not know any moogle shop yet -- "aa buy scan" at a Curio Vendor Moogle, or open the moogle\'s menus once by hand (Asrahd: buy the item from him by hand once).')
    end
    if #hits == 0 then
        for _, wname in ipairs(EV.guard_wares) do   -- v6.03: a gate guard's, not learned yet
            if q ~= '' and (wname:find(q, 1, true) or q:find(wname, 1, true)) then
                return reply(my_name() .. ': "' .. q .. '" -- AA has not learned it from a gate guard yet (conquest points): buy one by hand once from a gate guard of your nation (", T.K." / ", I.M." / ", W.W."); then aa buy does the rest at any of them.')
            end
        end
        for _, wname in ipairs(EV.greeter_wares) do   -- v6.29: a login campaign prize, not learned yet
            if q ~= '' and (wname:find(q, 1, true) or q:find(wname, 1, true)) then
                return reply(my_name() .. ': "' .. q .. '" -- AA has not learned it from the Greeter Moogle yet (login points): buy one from it by hand once; then aa buy does the rest at any Greeter Moogle this campaign.')
            end
        end
        for _, wname in ipairs(EV.wares) do   -- v5.61: one of Asrahd's, not learned yet
            if q ~= '' and (wname:find(q, 1, true) or q:find(wname, 1, true)) then
                return reply(my_name() .. ': "' .. q .. '" sounds like Asrahd\'s (Imperial Standing, Aht Urhgan Whitegate I-8) -- AA learns it when you buy one from him by hand once; then aa buy does the rest.')
            end
        end
        return reply(my_name() .. ': no shop item matches "' .. q .. '" (aa buy list shows them all; a login campaign prize: buy one from the Greeter Moogle by hand once).')
    end
    -- v6.71 (Mark, 12-23: "for aa buy, such as aa buy reraise, or aa buy
    -- potion, lets only show results for items that are in the shop near you
    -- for now. If there is only one match, then buy it so user does no have to
    -- see gui or click options") + v6.74 (Mark, 12-23: "I want '//aa buy
    -- potion' to show in the gui with all the potion options, but in a section
    -- that says 'available elswhere' ... if there is reraise nearby it will be
    -- the 1st section, while instant raise or other matches that are not
    -- available here will be in a section for 'available elsewhere'"):
    -- every match is listed, the shop next to you first ("Available here"),
    -- the rest under "Available elsewhere". Only one match in all, and sold
    -- here = bought straight away.
    local near = {}
    for _, h in ipairs(hits) do
        if near[h.npc] == nil then near[h.npc] = shop_mob({[h.npc] = true}) ~= nil end
        h.here = near[h.npc]
    end
    table.sort(hits, function(a, b)
        if a.here ~= b.here then return a.here end
        if a.exact ~= b.exact then return a.exact end
        if a.name ~= b.name then return a.name < b.name end
        return a.npc < b.npc
    end)
    local n_ids, n_here = 0, 0
    do
        local ids = {}
        for _, h in ipairs(hits) do
            if not ids[h.id] then ids[h.id] = true; n_ids = n_ids + 1; if h.here then n_here = n_here + 1 end end
        end
    end
    if listing then
        for i, h in ipairs(hits) do
            if i > 30 then reply(string.format('... %d more', #hits - 30)); break end
            reply(string.format('%s -- %s (%s)%s', h.name, EV.price_str(h.npc, h.e), h.npc, h.here and ' [here]' or ''))
        end
        return
    end
    -- v6.75 (Mark, 12-23: "I want the function to actually just buy the item
    -- if there is only one match nearby.. //aa buy warp, //aa buy red cur ...
    -- '//aa buy red cur 36' would buy 36 red curry buns if near the seller
    -- npc"): one match here = bought (qty or 1), whatever matches elsewhere.
    local pick = (n_here == 1) and hits[1] or nil
    if pick and n_ids > 1 then
        reply(string.format('%s: buying %s here (%d other match%s elsewhere -- aa buy list %s).', my_name(), pick.name,
            n_ids - 1, n_ids - 1 == 1 and '' or 'es', q))
    end
    local function go(h)
        if B.run then return reply(my_name() .. ': a purchase is already running.') end
        if not h.here and not shop_mob({[h.npc] = true}) then
            if h.npc == EV.GUARD then   -- v6.03
                return reply(string.format('%s: %s is sold by the gate guards (conquest points) -- go to one of your nation\'s guards first.', my_name(), h.name))
            end
            return reply(string.format('%s: %s is sold by %s%s -- go there first (aa nav %s).', my_name(), h.name,
                EV.npcs[h.npc] and '' or 'the ', h.npc, EV.hint[h.npc] or h.npc:lower()))
        end
        coroutine.schedule(function() buy_run(ctx, h.npc, h.id, qty, reply) end, 0)
    end
    if not pick then
        -- v5.54: several items match -- a list to click (left-click buys that one)
        if n_here > 0 then
            reply(string.format('%s: "%s" -- %d here%s -- click one in the list (or type more of the name):', my_name(), q, n_here,
                n_ids > n_here and string.format(', %d more elsewhere', n_ids - n_here) or ''))
        else
            reply(string.format('%s: nothing matching "%s" is sold near you -- %d item%s elsewhere (in the list).', my_name(), q, n_ids, n_ids == 1 and '' or 's'))
        end
        local shown, rows, n, sec = {}, {}, 0, nil
        -- v6.76 (Mark, 12-23: "when it brings up a the GUI, it should show if
        -- the user already has inventory of those items, and QTY"): "have" =
        -- in the inventory, + what is in the other bags (satchel, sack, case,
        -- safe, wardrobes ...); "-" = none.
        local have_inv, have_bag = EV.inv_counts(), {}
        for bag, b in pairs(windower.ffxi.get_items() or {}) do
            if type(b) == 'table' and bag ~= 'inventory' and bag ~= 'temporary' and bag ~= 'treasure' then
                for i = 1, (tonumber(b.max) or 80) do
                    local x = b[i]
                    if type(x) == 'table' and (x.id or 0) > 0 and x.id ~= 65535 then have_bag[x.id] = (have_bag[x.id] or 0) + (x.count or 0) end
                end
            end
        end
        local function have(id)
            local a, b = have_inv[id] or 0, have_bag[id] or 0
            if a == 0 and b == 0 then return '-' end
            return b > 0 and (a .. '+' .. b) or tostring(a)
        end
        rows.title = string.format(' AA buy "%s"  x%d   have = inventory+bags   left-click: buy   [X] close ', q, qty)
        for _, h in ipairs(hits) do
            if not shown[h.id] then
                shown[h.id] = true
                n = n + 1
                if h.here and n <= 8 then
                    reply(string.format('  aa buy %s %d  -- %s each (%s), have %s', h.name:lower(), qty, EV.price_str(h.npc, h.e), h.npc, have(h.id)))
                end
                if n <= 40 then
                    if sec ~= h.here then
                        sec = h.here
                        rows[#rows + 1] = {text = h.here and ' Available here' or ' Available elsewhere (aa nav there first)', info = true, head = true}
                    end
                    local hh = h
                    rows[#rows + 1] = {
                        text = string.format('  %-24s %8s  x%-3d %9s   have %-8s %s ', h.name, EV.price_str(h.npc, h.e), qty,
                            (h.e.price or 0) > 0 and EV.price_str(h.npc, {price = (h.e.price or 0) * qty}) or '?', have(h.id), h.npc),
                        trade = function() go(hh) end,
                    }
                end
            end
        end
        gui_show('buy', rows)
        N.gui_party = false
        return
    end
    go(pick)
end

-- ===========================================================================
-- v5.49: aa trade seals | crests | rems (Mark, 2026-11-23: "let's add a new
-- feature 'aa trade [type]'. For this round is focused on trading items to
-- store at stuff npcs"). Takes every beastmen's seal / Kindred's seal (seals)
-- or Kindred's / High / Sacred Kindred's crest (crests) out of the inventory,
-- satchel, sack and case and trades them to Shami (Port Jeuno H-8) for
-- storage, 8 stacks per trade; Rem's Tale Ch.1-10 the same to Monisette
-- (Port Jeuno I-8). Shami holds 9999 of each kind, Monisette 255 of each
-- chapter. A kind that is full stays with you and AA says so; for seals and
-- crests a list opens with what Shami holds and an exchange at Shemo (Shami's
-- brother, next to him), who swaps STORED seals/crests 3:1 (2:1 during a
-- campaign -- AA reads the rate from Shemo's own words): the suggestion is
-- 3000 (2000) of the full kind for 1000 of the kind you have least of.
-- Shami's / Shemo's lines in chat give AA the stored counts
-- (data/trade_<name>.lua). The Shemo exchange: AA walks you to him, opens
-- his menu and tells you exactly what to pick and the number to enter (his
-- offer / balances are drawn by the game from the menu itself, so AA can't
-- check them with the menu hidden); it reads the result and records your
-- menu answers for a later version to do it alone.
-- ===========================================================================
do
local SEAL = {   -- order = Shemo's list; key = Shami's / Shemo's plural words
    {id = 1126, key = "beastmen's seals",        short = "Beastmen's Seal"},
    {id = 1127, key = "kindred's seals",         short = "Kindred's Seal"},
    {id = 2955, key = "kindred's crests",        short = "Kindred's Crest"},
    {id = 2956, key = "high kindred's crests",   short = "H. Kindred Crest"},
    {id = 2957, key = "sacred kindred's crests", short = "S. Kindred Crest"},
}
local BYKEY, BYID = {}, {}
for i, e in ipairs(SEAL) do e.n = i; BYKEY[e.key] = e; BYID[e.id] = e end
local KINDS = {
    -- v5.50: seals and crests both take every kind (Mark: "aa trade seals and aa trade crests
    -- (with trade both seals and crests)")
    seals  = {npcs = {'Shami', 'Shemo'}, ids = {1126, 1127, 2955, 2956, 2957}, cap = 9999, label = 'seals & crests'},
    rems   = {npcs = {'Monisette'}, ids = {4064, 4065, 4066, 4067, 4068, 4069, 4070, 4071, 4072, 4073}, cap = 255, label = "Rem's Tales"},
    -- v6.34 (Mark, 12-19: "is there an //aa trade copper, for trading copper
    -- vouchers? If not, please create one trading them to the closest sparks
    -- NPC that recieves the copper vouchers"): the Records of Eminence (Sparks)
    -- NPCs keep up to 999 Copper Vouchers for the A.M.A.N. exchange
    copper = {npcs = {'Rolandienne', 'Isakoth', 'Fhelm Jobeizat', 'Eternal Flame'}, ids = {8711}, cap = 999, label = 'Copper Vouchers'},
}
local FROM_BAGS = {5, 6, 7}   -- satchel, sack, case (wherever you are)
local SEAL_NPC = {Shami = true, Shemo = true}
local T = {char = nil, d = nil, run = nil, ex = nil, stop = false}
AA_TRADE = T

local function tfile() return data_file('trade_' .. my_name() .. '.lua') end
local function tdata()
    local n = my_name()
    if T.char ~= n then
        T.char = n
        T.d = read_table(tfile()) or {}
        T.d.counts = T.d.counts or {}
        T.d.learned = T.d.learned or {}
        T.d.learned.copper = nil   -- v6.35's learned voucher menu: not used (v6.36)
        T.lbase = {}   -- v6.36: the shipped Shemo exchanges (aa_navdata.lua), yours win
        for k, v in pairs(N.nd_base().trade or {}) do
            if T.d.learned[k] == nil then T.d.learned[k], T.lbase[k] = v, v end
        end
    end
    return T.d
end
local function tsave()
    local d = tdata()
    local f = io.open(tfile(), 'w')
    if not f then return end
    f:write('-- AutoAttack aa trade: what Shami holds for ' .. T.char .. ' (from his / Shemo\'s words) + the learned Shemo exchange\nreturn {\n')
    f:write('    counts = {')
    for _, e in ipairs(SEAL) do
        if d.counts[e.id] then f:write(string.format(' [%d] = %d,', e.id, d.counts[e.id])) end
    end
    f:write(' },\n')
    f:write(string.format('    counts_t = %d,\n', d.counts_t or 0))
    if d.rate then f:write(string.format('    rate = %d, rate_t = %d,   -- Shemo: %d for 1\n', d.rate, d.rate_t or 0, d.rate)) end
    if d.rate_set then f:write(string.format('    rate_set = %d,   -- aa trade rate\n', d.rate_set)) end
    f:write('    learned = {\n')
    for k, l in pairs(d.learned) do
        if not (T.lbase and T.lbase[k] == l) then f:write(string.format('        [%q] = {menu = %d, qty = %d, seq = %q},\n', k, l.menu or 0, l.qty or 0, l.seq or '')) end
    end
    f:write('    },\n}\n')
    f:close()
end
local function tname(id) local it = res.items[id]; return it and it.en or ('item ' .. tostring(id)) end

-- Shemo's rate: aa trade rate 2|3 wins; a rate he said in the last 3 days next; else 3:1
local function rate_now()
    local d = tdata()
    if d.rate_set then return d.rate_set, 'set by you' end
    if d.rate and os.time() - (d.rate_t or 0) < 3 * 86400 then
        return d.rate, (d.rate == 2 and 'campaign, Shemo said so ' or 'Shemo said so ') .. os.date('%m/%d %H:%M', d.rate_t)
    end
    return 3, 'normal rate'
end
local function set_rate(r, why)
    if r ~= 2 and r ~= 3 then return end
    local d = tdata()
    if d.rate ~= r then dbg('trade: Shemo rate ' .. r .. ':1 (' .. why .. ')') end
    d.rate, d.rate_t = r, os.time()
    tsave()
end
local function set_count(key, n)
    local e = BYKEY[(key or ''):lower()]
    if not (e and n) then return end
    local d = tdata()
    d.counts[e.id], d.counts_t = n, os.time()
    T.dirty = true
end

-- ---------------------------------------------------------------------------
-- what Shami / Shemo / Monisette say
-- ---------------------------------------------------------------------------
windower.register_event('incoming text', function(original, modified, mode)
    if type(original) ~= 'string' then return end
    -- v5.65: this sees every chat line; NPC talk ("Shami : ...") and the
    -- exchange window are all it needs, so skip the rest before copying
    if not original:find(':', 1, true) and not original:find('balance of', 1, true) then return end
    local t = original:gsub('[%c\127-\255]', ''):gsub('^%s+', '')
    local who, msg = t:match('^(%a+) : (.+)$')
    if not who then
        -- the exchange window line (no speaker)
        local a, an, b, bn, want, mx = t:match('balance of (%d+) (.-) and (%d+) (.-)%.Enter the number of (.-) you wish to obtain: %(Maximum: (%d+)%)')
        if a then
            a, b, mx = tonumber(a), tonumber(b), tonumber(mx)
            set_count(an, a); set_count(bn, b)
            local give = (want:lower() == an:lower()) and b or a
            if mx and mx > 0 then set_rate(math.floor(give / mx + 0.001), 'Maximum ' .. mx .. ' of ' .. give) end
            if T.ex then T.ex.window = true end
            tsave()
        end
        return
    end
    if T.run then T.run.heard = os.clock() end
    if who == 'Monisette' then return end
    if not SEAL_NPC[who] then return end
    local n, key = msg:match('^(%d+) (.-)%.$')
    if n then set_count(key, tonumber(n)) end
    local k2, n2 = msg:match('total balance of (.-) to (%d+)%.')
    if k2 then set_count(k2, tonumber(n2)) end
    local n3, k3, n4, k4 = msg:match('total balance to (%d+) (.-) and (%d+) (.-)%.')
    if n3 then set_count(k3, tonumber(n3)); set_count(k4, tonumber(n4)) end
    local n5, k5 = msg:match('got a balance of (%d+) (.-)%.$')
    if n5 then set_count(k5, tonumber(n5)) end
    local r = msg:match('of your choice for (%w+) of yours')
    if r then set_rate(tonumber(r) or (r == 'two' and 2) or (r == 'three' and 3), 'Shemo: for ' .. r .. ' of yours') end
    local tk, tkey, gkey = msg:match("takin' (%d+) (.-) off your hands to give as many (.-) as ya")
    if tk and T.ex then T.ex.quote = {n = tonumber(tk), give = BYKEY[tkey:lower()], get = BYKEY[gkey:lower()], t = os.clock()} end
    if msg:find('Another satisfied customer', 1, true) and T.ex then T.ex.done = os.clock() end
    if T.dirty then T.dirty = false; tsave() end
end)

-- ---------------------------------------------------------------------------
-- items: count, pull out of satchel / sack / case, trade
-- ---------------------------------------------------------------------------
local function carried(ids, bags)
    local set = {}
    for _, id in ipairs(ids) do set[id] = true end
    local out, stacks = {}, {}
    for _, bag in ipairs(bags) do
        local b = windower.ffxi.get_items(bag)
        if type(b) == 'table' and b.enabled ~= false then
            for slot, it in ipairs(b) do
                if type(it) == 'table' and set[it.id] and (it.count or 0) > 0 then
                    out[it.id] = (out[it.id] or 0) + it.count
                    stacks[#stacks + 1] = {bag = bag, slot = slot, id = it.id, count = it.count, status = it.status or 0}
                end
            end
        end
    end
    return out, stacks
end
local function trade_npc(mob, stacks)
    local q, ix = {}, {}
    for i = 1, 9 do q[i], ix[i] = 0, 0 end
    for i, st in ipairs(stacks) do q[i], ix[i] = st.count, st.slot end
    local pk = ('C4I11C10HI'):pack(0x36, 0x20, 0, 0, mob.id,
        q[1], q[2], q[3], q[4], q[5], q[6], q[7], q[8], q[9], 0,
        ix[1], ix[2], ix[3], ix[4], ix[5], ix[6], ix[7], ix[8], ix[9], 0,
        mob.index, #stacks)
    windower.packets.inject_outgoing(0x36, pk)
end
local function in_event()
    local p = me()
    return p and p.status == 4
end
local function find_npc(names)
    local best, bd
    for _, n in ipairs(names) do
        local m, d = shop_mob({[n] = true})
        if m and (not bd or d < bd) then best, bd = m, d end
    end
    return best, bd
end
local function get_there(names, reply)
    local mob, d = find_npc(names)
    if not mob then
        return nil, string.format('no %s here -- %s is in Port Jeuno (aa nav %s).', names[1], names[1], names[1]:lower())
    end
    if d > 5.5 then
        if d > (tonumber(opt('walk_range')) or 50) then
            return nil, string.format('%s is %dy away -- walk closer (aa nav %s).', mob.name, math.floor(d + 0.5), mob.name:lower())
        end
        if not walk_to(mob, reply) then return nil, 'could not get to ' .. mob.name end
        mob = windower.ffxi.get_mob_by_index(mob.index) or mob
    end
    return mob
end
T.find_npc, T.get_there, T.in_event = find_npc, get_there, in_event   -- v6.44: for aa farm beads

local show_list   -- forward

local function store_run(kind, reply)
    local K = KINDS[kind]
    local r = {kind = kind, t0 = os.clock()}
    T.run, T.stop = r, false
    local function done(msg)
        if T.run == r then T.run = nil end
        if msg then reply(my_name() .. ': ' .. msg) end
    end
    local p = me()
    if not p then return done() end
    if p.status ~= 0 then return done('stand still first (not fighting, resting or in a menu).') end
    local all, _ = carried(K.ids, {0, 5, 6, 7})
    local total = 0
    for _, n in pairs(all) do total = total + n end
    local far, _ = carried(K.ids, {1, 2, 4, 9})   -- Mog House only
    local farn = 0
    for _, n in pairs(far) do farn = farn + n end
    if total == 0 then
        return done(string.format('no %s in your inventory, satchel, sack or case%s.', K.label,
            farn > 0 and string.format(' (%d in your Mog Safe / Storage / Locker -- move them to your inventory first)', farn) or ''))
    end
    local mob, why = get_there(K.npcs, reply)
    if not mob then return done(why) end
    reply(string.format('%s: trading %d %s to %s...', my_name(), total, K.label, mob.name))
    local stored, full, notified = {}, {}, false
    -- never hand over more than fits: Shami's count (his own words) + what we gave
    local d = tdata()
    local known = {}
    -- v5.50: Shami refuses what doesn't fit and nothing is lost (Mark, 2026-11-23: "Shami
    -- will not accept past 9999, and extra traded will not be lost"); v5.51: Monisette
    -- the same ("rems tales traded over 255 are not lost") -- no cap for either
    local function room(id) return nil end
    local function counts_fresh()
        if kind == 'rems' or kind == 'copper' then return true end
        if os.time() - (d.counts_t or 0) > 86400 then return false end
        for _, id in ipairs(K.ids) do if (all[id] or 0) > 0 and not d.counts[id] then return false end end
        return true
    end
    local probe = false   -- v5.50: no 1-item first trade any more
    for round = 1, 80 do
        if T.stop then return done('trade stopped.') end
        -- 1. top up the inventory from satchel / sack / case
        local _, inv = carried(K.ids, {0})
        local ready = {}
        for _, st in ipairs(inv) do if st.status == 0 and not full[st.id] then ready[#ready + 1] = st end end
        if #ready < 8 then
            local _, other = carried(K.ids, FROM_BAGS)
            local moved = 0
            for _, st in ipairs(other) do
                if #ready + moved >= 8 or free_slots() - moved < 1 then break end
                if not full[st.id] then
                    windower.ffxi.get_item(st.bag, st.slot, st.count)
                    moved = moved + 1
                    coroutine.sleep(0.3)
                end
            end
            if moved > 0 then
                local want = #ready + moved
                wait_for(function()
                    local _, s2 = carried(K.ids, {0})
                    local n = 0
                    for _, st in ipairs(s2) do if st.status == 0 and not full[st.id] then n = n + 1 end end
                    return n >= want
                end, 4)
                _, inv = carried(K.ids, {0})
                ready = {}
                for _, st in ipairs(inv) do if st.status == 0 and not full[st.id] then ready[#ready + 1] = st end end
            end
        end
        if #ready == 0 then break end
        while #ready > 8 do table.remove(ready) end
        -- what still fits (seals / crests: 9999 each)
        local fit, left = {}, {}
        for _, st in ipairs(ready) do
            local rm = left[st.id]
            if rm == nil then rm = room(st.id) or math.huge end
            if probe then rm = (fit[1] and 0) or 1 end   -- first trade: 1 item, Shami tells us what he holds
            if rm <= 0 then
                if not probe then full[st.id] = true end
            else
                local take = math.min(st.count, rm)
                fit[#fit + 1] = {bag = st.bag, slot = st.slot, id = st.id, count = take, status = st.status}
                left[st.id] = rm - take
            end
        end
        ready = fit
        if #ready == 0 then
            local any = false
            for _, st in ipairs(inv) do if st.status == 0 and not full[st.id] then any = true end end
            if not any then
                local _, other = carried(K.ids, FROM_BAGS)
                for _, st in ipairs(other) do if not full[st.id] then any = true end end
            end
            if not any then break end
        end
        -- 2. trade (one kind at a time once something was refused: finds the full one)
        if r.single then
            local id = ready[1].id
            local one = {}
            for _, st in ipairs(ready) do if st.id == id then one[#one + 1] = st end end
            ready = one
        end
        mob = windower.ffxi.get_mob_by_index(mob.index) or mob
        if math.sqrt(mob.distance or 0) > 6 then return done(mob.name .. ' is too far away now -- trade stopped.') end
        local before = carried(K.ids, {0})
        local cb, backup = {}, nil
        for _, id in ipairs(K.ids) do cb[id] = d.counts[id] end
        if probe then   -- Shami lists only the kinds he holds: clear ours, a kind he doesn't name is 0
            backup = cb
            for _, id in ipairs(K.ids) do d.counts[id] = nil end
        end
        local said_t = os.clock()
        local ids_in = {}
        for _, st in ipairs(ready) do ids_in[st.id] = (ids_in[st.id] or 0) + st.count end
        dbg(string.format('trade: round %d, %d stacks to %s', round, #ready, mob.name))
        trade_npc(mob, ready)
        local took = wait_for(function()
            local now = carried(K.ids, {0})
            for id in pairs(ids_in) do if (now[id] or 0) < (before[id] or 0) then return true end end
            return false
        end, 6)
        -- 3. let the NPC finish talking
        -- v5.55 (Mark, 2026-11-24: "can we streamline the trading process so we
        -- don't have to confirm on our side?"): the talk can open ~1s after the
        -- items leave (11-24 15:43:57 AA gave up before it started) -- wait for
        -- it, then press Enter through it: one press once a line has been up
        -- 0.5s (the words still show, so Shami's counts are still read)
        wait_for(function() return in_event() end, took and 3 or 1.5)
        local t1 = os.clock()
        local auto = opt('trade_auto_talk') ~= false
        local presses, last_press = 0, 0
        while in_event() and os.clock() - t1 < 30 do
            if T.stop then break end
            local nowc = os.clock()
            if auto and presses < 25 and nowc - math.max(r.heard or 0, t1) > 0.5 and nowc - last_press > 0.7 then
                presses, last_press = presses + 1, nowc
                windower.send_command('setkey enter down; wait 0.1; setkey enter up')
            end
            if not notified and nowc - t1 > (auto and 20 or 8) then
                notified = true
                reply(my_name() .. ': click through ' .. mob.name .. '\'s talk -- AA carries on after it.')
            end
            coroutine.sleep(0.1)
        end
        if presses > 0 then dbg(string.format('trade: pressed Enter %d time(s) through %s\'s talk (%.1fs)', presses, mob.name, os.clock() - t1)) end
        coroutine.sleep(0.8)
        local now = carried(K.ids, {0})
        local refused = {}
        local heard = (r.heard or 0) >= said_t
        if backup then
            if heard then
                for _, id in ipairs(K.ids) do if d.counts[id] == nil then d.counts[id] = 0 end end
                d.counts_t = os.time()
                tsave()
            else
                for id, v in pairs(backup) do d.counts[id] = v end
            end
        end
        for id, n in pairs(ids_in) do
            local gone = (before[id] or 0) - (now[id] or 0)
            if gone > 0 then
                stored[id] = (stored[id] or 0) + gone
                if d.counts[id] ~= cb[id] and heard then known[id] = d.counts[id]   -- his new total
                else known[id] = math.max(known[id] or 0, cb[id] or 0) + gone end
            end
            if gone < n then refused[#refused + 1] = id end
        end
        if not took then
            if #refused > 1 and not r.single then
                r.single = true   -- mixed trade refused: try one kind at a time
            elseif #refused >= 1 then
                for _, id in ipairs(refused) do full[id] = true end
            else
                return done(mob.name .. ' did not take the trade.')
            end
        else
            for _, id in ipairs(refused) do full[id] = true end
        end
        if in_event() then return done(mob.name .. '\'s talk is still open -- finish it and "aa trade ' .. kind .. '" again.') end
        if probe then
            probe = not counts_fresh()
            if probe and took then
                return done(mob.name .. ' did not say what he holds -- AA stopped to be safe (1 item traded, nothing lost; "aa trade ' .. kind .. '" tries again).')
            end
        end
    end
    -- summary
    local parts = {}
    for _, id in ipairs(K.ids) do
        if stored[id] then parts[#parts + 1] = string.format('%d %s', stored[id], tname(id)) end
    end
    reply(string.format('%s: stored %s with %s.', my_name(), #parts > 0 and table.concat(parts, ', ') or 'nothing', mob.name))
    for _, id in ipairs(K.ids) do
        local e = BYID[id]
        if e and d.counts[id] and d.counts[id] >= K.cap then full[id] = true end
    end
    local fl = {}
    for _, id in ipairs(K.ids) do
        if full[id] then
            local left = carried({id}, {0, 5, 6, 7})[id] or 0
            fl[#fl + 1] = string.format('%s (%d still with you)', tname(id), left)
        end
    end
    if #fl > 0 then
        reply(string.format('%s: %s is FULL on %s (%d each).', my_name(), mob.name, table.concat(fl, ', '), K.cap))
    end
    if farn > 0 then reply(string.format('%s: %d more %s are in your Mog House storage -- not traded.', my_name(), farn, K.label)) end
    done()
    if kind ~= 'rems' then
        local fid = nil
        for _, id in ipairs(K.ids) do if full[id] then fid = id; break end end
        if fid then show_list(fid, reply) end
    end
end

-- ---------------------------------------------------------------------------
-- the list: what Shami holds + exchanges at Shemo
-- ---------------------------------------------------------------------------
local exch_run   -- forward
local function count_str(n) return n and tostring(n) or '?' end
local function plan(fid)
    local d = tdata()
    local rate = rate_now()
    local rows = {}
    for _, e in ipairs(SEAL) do
        if e.id ~= fid then
            local have = d.counts[e.id]
            local room = 9999 - (have or 0)
            local get = math.min(1000, room)
            local from_have = d.counts[fid] or 9999
            get = math.min(get, math.floor(from_have / rate))
            if get > 0 then rows[#rows + 1] = {e = e, have = have, get = get, give = get * rate} end
        end
    end
    table.sort(rows, function(a, b)
        local ha, hb = a.have or 1e9, b.have or 1e9
        if ha ~= hb then return ha < hb end
        return a.e.n < b.e.n
    end)
    return rows, rate
end
show_list = function(fid, reply)
    local d = tdata()
    local rate, rwhy = rate_now()
    local carry = carried({1126, 1127, 2955, 2956, 2957}, {0, 5, 6, 7})
    local rows = {}
    local fe = fid and BYID[fid]
    rows.title = fe and string.format(' AA trade -- Shami is FULL on %s   left-click: exchange at Shemo   [X] close ', fe.short)
                     or ' AA trade -- seals & crests   left-click: exchange at Shemo   [X] close '
    rows[#rows + 1] = {info = true, head = true, text = string.format(' Stored with Shami%s (+ carried)', d.counts_t and d.counts_t > 0 and (' as of ' .. os.date('%m/%d %H:%M', d.counts_t)) or '')}
    for _, e in ipairs(SEAL) do
        local c = d.counts[e.id]
        rows[#rows + 1] = {info = true, text = string.format('   %-18s %5s%s%s', e.short, count_str(c),
            (carry[e.id] or 0) > 0 and string.format('  (+%d)', carry[e.id]) or '',
            (c and c >= 9999) and '  FULL' or '')}
    end
    if not next(d.counts) then
        rows[#rows + 1] = {info = true, text = '   (counts unknown -- trade one seal to Shami / talk to Shemo and AA reads them)'}
    end
    if fe then
        local opts = plan(fid)
        rows[#rows + 1] = {info = true, head = true, text = string.format(' Exchange at Shemo: %d for 1 (%s)', rate, rwhy)}
        for i, o in ipairs(opts) do
            rows[#rows + 1] = {
                text = string.format('   %4d %-17s -> %4d %-17s  you have %s%s', o.give, fe.short, o.get, o.e.short, count_str(o.have),
                    i == 1 and '  << least' or ''),
                hot = (i == 1),
                trade = function() coroutine.schedule(function() exch_run(fid, o.e.id, o.get, reply) end, 0) end,
            }
        end
        if #opts == 0 then rows[#rows + 1] = {info = true, text = '   nothing to exchange into (all others full?)'} end
    end
    gui_show('trade', rows)
    N.gui_party = false
    -- the suggested (lowest) exchange starts highlighted
    for li, r in pairs(N.gui_lines or {}) do
        if r and r.hot then N.hover_li = li end
    end
    N.rows_dirty = true
end

-- ---------------------------------------------------------------------------
-- Shemo's exchange: learn it once (by hand), then answer his menu ourselves
-- ---------------------------------------------------------------------------
-- watch the menu answers sent to Shemo (by hand: learning; ours are injected)
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if id ~= 0x05B or injected then return end
    local x = T.ex
    if not x then return end
    local p = packets.parse('outgoing', data)
    if p['Target'] ~= x.npc_id then return end
    x.seq[#x.seq + 1] = {menu = p['Menu ID'], opt = p['Option Index'], unk = p['_unknown1'] or 0, auto = p['Automated Message'] and true or false}
end)
windower.register_event('incoming chunk', function(id, data, modified, injected, blocked)
    if injected or (id ~= 0x034 and id ~= 0x032) then return end
    local x = T.ex
    if not x then return end
    local p = packets.parse('incoming', data)
    if p['NPC'] ~= x.npc_id then return end
    x.menu = x.menu or p['Menu ID']
end)

exch_run = function(fid, tid, get, reply)
    if T.ex or T.run then return reply(my_name() .. ': a trade is already running.') end
    local d = tdata()
    local rate = rate_now()
    local fe, te = BYID[fid], BYID[tid]
    local mob, why = get_there({'Shemo'}, reply)
    if not mob then return reply(my_name() .. ': ' .. why) end
    -- Shemo's words (his offer, the balances) are drawn by the game from his
    -- menu, so AA can only check an exchange with the menu on screen: AA
    -- talks to him, you pick, AA reads the result (and keeps your menu
    -- answers in data/trade_<name>.lua for a later version to do it itself)
    local x = {npc_id = mob.id, npc_index = mob.index, seq = {}, t = os.clock(), fid = fid, tid = tid, get = get}
    T.ex, T.stop = x, false
    poke(mob)
    reply(string.format("%s: Shemo's menu: trade -> %s -> %s -> enter %d -> yes  (%d for 1 = %d %s)",
        my_name(), fe.short, te.short, get, rate, get * rate, fe.short))
    wait_for(function() return x.done ~= nil or T.stop or T.ex ~= x end, 180)
    if T.ex == x then T.ex = nil end
    local q = x.quote
    if x.done and q then
        local r2 = rate_now()
        local ob = math.floor(q.n / r2 + 0.5)
        if q.give == fe and q.get == te and #x.seq > 0 then
            d.learned[fid .. '>' .. tid] = {menu = x.menu or 0, qty = ob, seq = seq_str(x.seq)}
            tsave()
        end
        reply(string.format('%s: exchanged %d %s for %d %s (%d:1). aa trade list shows the new counts.', my_name(), q.n,
            q.give and q.give.short or '?', ob, q.get and q.get.short or '?', r2))
        if q.give ~= fe or q.get ~= te then reply(my_name() .. ': (not the exchange AA suggested -- fine, counts updated)') end
    elseif not x.done then
        reply(my_name() .. ': no exchange seen with Shemo (cancelled or timed out).')
    end
end

local ALIAS = {
    bs = 1126, beast = 1126, beastmen = 1126, ["beastmen's"] = 1126, beastmens = 1126,
    ks = 1127, kseal = 1127, kindredseal = 1127,
    kc = 2955, kcrest = 2955, kindredcrest = 2955,
    hkc = 2956, high = 2956, hk = 2956,
    skc = 2957, sacred = 2957, sk = 2957,
}
local function seal_arg(w)
    w = (w or ''):lower():gsub("[%s%.']", '')
    if ALIAS[w] then return ALIAS[w] end
    for _, e in ipairs(SEAL) do
        local s = e.short:lower():gsub("[%s%.']", '')
        if s == w or e.key:gsub("[%s%.']", '') == w or e.key:gsub("[%s%.']", ''):gsub('s$', '') == w then return e.id end
    end
end

-- ===========================================================================
-- v6.33: TRADE TO A PLAYER (Mark, 12-19: "I need an automated trade command
-- so that I can trade pots and other items to another client, and they will
-- click receive. Something like //aa trade pots 24 vayne, and it will trade 2
-- stacks of silent oils and prism powders. It should pull from other bags as
-- needed ... //aa trade imperial br 5 myth"). aa trade <item words|pots>
-- <how many> <player>: items from inventory, satchel, sack and case (moved
-- to the inventory first), 8 slots a trade (more trades when needed).
-- The other side: an AA that gets a trade from a friend accepts it and
-- confirms once the sender has confirmed (party.auto_trade = false = off).
-- Everything here hangs off T (nav.lua is at the 200-locals limit).
-- ===========================================================================
T.PT_BAGS = {0, 5, 6, 7}
T.POTS = {4165, 4164}   -- Silent Oil, Prism Powder
function T.pt_player(word)
    local w = (word or ''):lower()
    if w == '' then return nil end
    local pty = windower.ffxi.get_party() or {}
    for i = 1, 5 do
        local m = pty['p' .. i]
        if type(m) == 'table' and m.name and m.name:lower():sub(1, #w) == w and not (m.mob and (m.mob.id or 0) >= 0x1000000) then return m.name end
    end
    local pc = AA_CFG and AA_CFG.party
    for _, f in ipairs(type(pc) == 'table' and type(pc.friends) == 'table' and pc.friends or {}) do
        local name = type(f) == 'table' and f.name or f
        local nick = type(f) == 'table' and f.nick or nil
        if type(name) == 'string' and (name:lower() == w or (type(nick) == 'string' and nick:lower() == w) or name:lower():sub(1, #w) == w) then
            return name
        end
    end
    -- a player in sight with that name
    for _, nm in pairs(windower.ffxi.get_mob_list() or {}) do
        if type(nm) == 'string' and nm:lower() == w then return nm end
    end
    return nil
end
-- item ids you carry (inventory, satchel, sack, case) whose name matches every word
function T.pt_items(words)
    local have = {}
    for _, bag in ipairs(T.PT_BAGS) do
        local b = windower.ffxi.get_items(bag)
        if type(b) == 'table' and b.enabled ~= false then
            for _, it in ipairs(b) do
                if type(it) == 'table' and (it.id or 0) > 0 and (it.count or 0) > 0 then have[it.id] = (have[it.id] or 0) + it.count end
            end
        end
    end
    local out = {}
    for id, n in pairs(have) do
        local r = res.items[id]
        local nm = r and (r.en or ''):lower()
        local lg = r and (r.enl or ''):lower()
        if nm then
            local ok = true
            for _, wd in ipairs(words) do
                local hit = false
                for part in (nm .. ' ' .. lg):gmatch("[%w']+") do
                    if part:sub(1, #wd) == wd then hit = true; break end
                end
                if not hit then ok = false; break end
            end
            if ok then out[#out + 1] = {id = id, have = n, name = r.en} end
        end
    end
    table.sort(out, function(a, b) return a.name < b.name end)
    return out
end
-- one trade: up to 8 stacks {id, count}; true when done
function T.pt_one(target, offer, reply)
    local tm = windower.ffxi.get_mob_by_name(target)
    if not tm then return false, target .. ' is not in sight.' end
    -- close enough (6y): walk up to 15s
    local t0 = os.clock()
    while math.sqrt(tm.distance or 0) > 5 and os.clock() - t0 < 15 do
        local me_m = windower.ffxi.get_mob_by_target('me')
        if not (me_m and tonumber(me_m.x)) then break end
        windower.ffxi.run(tm.x - me_m.x, tm.y - me_m.y)
        coroutine.sleep(0.2)
        tm = windower.ffxi.get_mob_by_name(target)
        if not tm then windower.ffxi.run(false); return false, target .. ' went out of sight.' end
    end
    windower.ffxi.run(false)
    if math.sqrt(tm.distance or 0) > 6 then return false, string.format('%s is %dy away -- come closer.', target, math.floor(math.sqrt(tm.distance or 0))) end
    T.ptx = {target = tm.id, state = 'asked', t = os.clock()}
    packets.inject(packets.new('outgoing', 0x032, {['Target'] = tm.id, ['Target Index'] = tm.index}))
    if not wait_for(function() return T.ptx and T.ptx.state ~= 'asked' end, 20) or T.ptx.state ~= 'open' then
        local st = T.ptx and T.ptx.state
        T.ptx = nil
        return false, target .. (st == 'cancel' and ' cancelled the trade.' or ' did not accept the trade (20s) -- is their AA v6.33+, or did they click accept?')
    end
    -- offer: inventory stacks, slot 1..8
    local inv = windower.ffxi.get_items(0) or {}
    local slot = 0
    for _, o in ipairs(offer) do
        local left = o.count
        for idx, it in ipairs(inv) do
            if left <= 0 or slot >= 8 then break end
            if type(it) == 'table' and it.id == o.id and (it.status or 0) == 0 and (it.count or 0) > 0 then
                local n = math.min(left, it.count)
                slot = slot + 1
                packets.inject(packets.new('outgoing', 0x034, {['Count'] = n, ['Item'] = o.id, ['Inventory Index'] = idx, ['Slot'] = slot}))
                left = left - n
                coroutine.sleep(0.6)
            end
        end
    end
    coroutine.sleep(1)
    T.ptx.state = 'offered'
    packets.inject(packets.new('outgoing', 0x033, {['Type'] = 2, ['Trade Count'] = 0}))   -- confirm
    local done = wait_for(function() return T.ptx and (T.ptx.state == 'ok' or T.ptx.state == 'cancel') end, 30)
    local st = T.ptx and T.ptx.state
    T.ptx = nil
    if st == 'ok' then return true end
    if not done then packets.inject(packets.new('outgoing', 0x033, {['Type'] = 1, ['Trade Count'] = 0})) end
    return false, target .. (st == 'cancel' and ' cancelled the trade.' or ' did not confirm the trade (30s) -- cancelled.')
end
function T.pt_run(ids, want, target, reply)
    T.run = 'player'
    local sent = {}
    local function fin(text) T.run = nil; reply(my_name() .. ': ' .. text) end
    for round = 1, 20 do
        if T.stop then return fin('trade stopped.') end
        -- what is still to give, and what we carry
        local all, stacks = carried(ids, T.PT_BAGS)
        local offer, slots = {}, 0
        for _, id in ipairs(ids) do
            local need = math.min(want - (sent[id] or 0), all[id] or 0)
            if need > 0 then
                local per = (res.items[id] and res.items[id].stack) or 1
                local can = math.min(need, (8 - slots) * per)
                if can > 0 then
                    offer[#offer + 1] = {id = id, count = can}
                    slots = slots + math.ceil(can / per)
                end
            end
        end
        if #offer == 0 then break end
        -- into the inventory from satchel / sack / case
        for _, o in ipairs(offer) do
            local inv = carried({o.id}, {0})
            local missing = o.count - (inv[o.id] or 0)
            for _, st in ipairs(stacks) do
                if missing <= 0 then break end
                if st.id == o.id and st.bag ~= 0 then
                    if free_slots() < 1 then return fin('inventory full -- make room to move ' .. tname(o.id) .. ' out of your bags.') end
                    local n = math.min(missing, st.count)
                    windower.ffxi.get_item(st.bag, st.slot, n)
                    missing = missing - n
                    coroutine.sleep(0.5)
                end
            end
            wait_for(function() return (carried({o.id}, {0})[o.id] or 0) >= o.count end, 5)
        end
        local parts = {}
        for _, o in ipairs(offer) do parts[#parts + 1] = o.count .. ' ' .. tname(o.id) end
        reply(string.format('%s: trading %s to %s...', my_name(), table.concat(parts, ' + '), target))
        local ok, why = T.pt_one(target, offer, reply)
        if not ok then return fin(why) end
        for _, o in ipairs(offer) do sent[o.id] = (sent[o.id] or 0) + o.count end
        coroutine.sleep(2)
    end
    local parts = {}
    for _, id in ipairs(ids) do parts[#parts + 1] = (sent[id] or 0) .. ' ' .. tname(id) end
    fin('traded ' .. table.concat(parts, ' + ') .. ' to ' .. target .. '.')
end
-- true when the words are "<items> <how many> <player>"
function T.pt_try(ctx, w, reply)
    if #w < 3 then return false end
    -- a party line: only the one who typed it trades (everyone else ignores it)
    if ctx and ctx.src == 'party' and not ctx.self then
        local tw = T.pt_player(w[#w])
        if tw and tonumber(w[#w - 1]) then return true end
        return false
    end
    local n = tonumber(w[#w - 1])
    local target = T.pt_player(w[#w])
    if not n or not target then return false end
    if target == my_name() then reply(my_name() .. ': that is me.'); return true end
    n = math.floor(n)
    if n < 1 then reply('aa trade <item> <how many> <player>'); return true end
    if T.run or T.ex then reply(my_name() .. ': a trade is already running (aa stop stops it).'); return true end
    local words = {}
    for i = 1, #w - 2 do words[#words + 1] = w[i]:lower():gsub('[^%w\']', '') end
    local ids
    if #words == 1 and (words[1] == 'pots' or words[1] == 'pot') then
        ids = T.POTS
    else
        local hits = T.pt_items(words)
        if #hits == 0 then reply(my_name() .. ': no item matching "' .. table.concat(words, ' ') .. '" in your inventory, satchel, sack or case.'); return true end
        if #hits > 1 then
            local exact = nil
            for _, h in ipairs(hits) do if h.name:lower() == table.concat(words, ' ') then exact = h end end
            if not exact then
                local names = {}
                for i, h in ipairs(hits) do if i <= 6 then names[#names + 1] = h.name .. ' (' .. h.have .. ')' end end
                reply(my_name() .. ': which one? ' .. table.concat(names, ', ') .. (#hits > 6 and ' ...' or '') .. ' -- add a word.')
                return true
            end
            hits = {exact}
        end
        ids = {hits[1].id}
    end
    T.stop = false
    coroutine.schedule(function() T.pt_run(ids, n, target, reply) end, 0)
    return true
end
-- both sides: the trade window's packets
windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x021 and id ~= 0x022 and id ~= 0x023 then return end
    local p = packets.parse('incoming', data)
    if id == 0x022 then
        local ty = p['Type']
        local x = T.ptx
        if x then   -- I am sending
            if ty == 0 then x.state = 'open'
            elseif ty == 1 then x.state = 'cancel'
            elseif ty == 9 then x.state = 'ok' end
        end
        local r = T.rx
        if r then   -- I am receiving
            if ty == 2 and not r.confirmed then   -- the sender confirmed: confirm too
                r.confirmed = true
                coroutine.schedule(function()
                    packets.inject(packets.new('outgoing', 0x033, {['Type'] = 2, ['Trade Count'] = r.tc or 0}))
                end, 1)
            elseif ty == 9 or ty == 1 then
                windower.add_to_chat(207, '[AA] trade from ' .. tostring(r.name) .. (ty == 9 and ' received.' or ' cancelled.'))
                T.rx = nil
            end
        end
    elseif id == 0x023 then
        if T.rx then T.rx.tc = p['Trade Count'] or T.rx.tc end
    else   -- 0x021: someone asks to trade with me
        local pc = AA_CFG and AA_CFG.party
        if type(pc) == 'table' and pc.auto_trade == false then return end
        local mob = windower.ffxi.get_mob_by_id(p['Player'] or 0)
        local name = mob and mob.name
        if not (name and aa_is_friend and aa_is_friend(name)) then return end
        T.rx = {name = name, tc = 0, t = os.clock()}
        coroutine.schedule(function()
            packets.inject(packets.new('outgoing', 0x033, {['Type'] = 0, ['Trade Count'] = 0}))   -- accept
            windower.add_to_chat(207, '[AA] trade from ' .. name .. ' -- accepted, confirming when they do.')
        end, 1)
    end
end)

-- ===========================================================================
-- v6.37: aa trade copper -- room first, the NPC's words, the exchange popup
-- (Mark, 12-19: "I think its not working because I have 947 stored, and so
-- the amount I am trying to trade would put me over the max. We need to see
-- that message that comes back from the NPC, and then open a options menu on
-- trading 100 or so copper vouchers to another currency, thinking about what
-- is most usefull for endgame, and based on how much of those other
-- currencies the player has").
-- * The Sparks NPC keeps at most 999 vouchers. AA asks the game how many are
--   stored (the currency packets 0x113 / 0x118, "A.M.A.N. Vouchers Stored")
--   and trades only what fits (a part stack when needed).
-- * Everything the NPC says while AA trades is sent back to you.
-- * Vouchers left over (or storage full): the Copper Voucher exchange popup.
--   Provisions first (Pluton / Beitetsu / Riftborn Boulder, 2 vouchers
--   each -- the reforge materials; the one you hold least is marked), then
--   the currencies (1 voucher = 1000) by endgame use, each with how much you
--   have. Click a row: AA talks to the NPC; the first time, you pick that
--   line in its menu and AA keeps your answers (data/trade_<name>.lua
--   "cuex:<row>", shipped to the other PCs in aa_navdata.lua); after that AA
--   answers the menu by itself until about 100 vouchers are spent, then
--   stores the vouchers still with you. aa trade copper menu opens it.
-- ===========================================================================
T.CU_NPCS = {'Rolandienne', 'Isakoth', 'Fhelm Jobeizat', 'Eternal Flame'}
T.CU_ID = 8711
T.CU_MAX = 999
T.CU_SPEND = 100   -- about this many vouchers per exchange click (currencies)
T.CU_PROV_MAX = 30   -- v6.38 (Mark, 12-19: "30 plutons (thats the max you can do at a time)"): one provisions click = 30 items, 60 vouchers
T.CU_ALLBAGS = {0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16}
T.CUR = {}
-- the exchange rows: provisions (2 vouchers an item), currencies (1 voucher = 1000), endgame order
T.CU_PROV = {{key = 'beitetsu', id = 4060, name = 'Beitetsu'}, {key = 'pluton', id = 4059, name = 'Pluton'},
             {key = 'boulder', id = 4061, name = 'Riftborn Boulder'}}
T.CU_CURR = {
    {key = 'accolades', f = 'Unity Accolades', name = 'Unity Accolades', cap = 99999},
    {key = 'silt', f = 'Escha Silt', name = 'Escha Silt'},
    {key = 'sparks', f = 'Sparks of Eminence', name = 'Sparks of Eminence', cap = 99999},
    {key = 'plasm', f = 'Mweya Plasm Corpuscles', name = 'Mweya Plasm'},
    {key = 'kinetic', f = 'Kinetic Units', name = 'Kinetic Units', cap = 65535},
    {key = 'cruor', f = 'Cruor', name = 'Cruor'},
    {key = 'bayld', f = 'Bayld', name = 'Bayld'},
    {key = 'notes', f = 'Allied Notes', name = 'Allied Notes'},
    {key = 'imperial', f = 'Imperial Standing', name = 'Imperial Standing'},
    {key = 'conquest', f = 'conquest', name = 'Conquest Points'},
}
windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x113 and id ~= 0x118 then return end
    local ok, p = pcall(packets.parse, 'incoming', data)
    if not ok or type(p) ~= 'table' then return end
    for k, v in pairs(p) do
        if type(k) == 'string' and type(v) == 'number' and k:sub(1, 1) ~= '_' then T.CUR[k] = v end
    end
    T.CUR['t' .. id] = os.clock()
end)
-- ask the game for both currency lists; true when they came
function T.cur_get()
    T.CUR.t275, T.CUR.t280 = nil, nil   -- 0x113, 0x118
    packets.inject(packets.new('outgoing', 0x10F))
    packets.inject(packets.new('outgoing', 0x115))
    wait_for(function() return T.CUR.t275 and T.CUR.t280 end, 4)
    return T.CUR.t275 ~= nil
end
function T.cu_stored() return T.CUR['A.M.A.N. Vouchers Stored'] end
function T.cur_have(c)
    if c.f == 'conquest' then
        local pl = windower.ffxi.get_player() or {}
        local nat = pl.nation or 0
        return T.CUR[({[0] = "Conquest Points (San d'Oria)", "Conquest Points (Bastok)", "Conquest Points (Windurst)"})[nat] or "Conquest Points (San d'Oria)"]
    end
    return T.CUR[c.f]
end
function T.cu_near()
    local mob, d = find_npc(T.CU_NPCS)
    if mob and d <= (tonumber(opt('walk_range')) or 50) then return mob, d end
    return nil, d
end
-- to a Sparks NPC (aa nav to the nearest one first when none is close); mob or nil, why
function T.cu_goto(ctx, reply)
    local mob = T.cu_near()
    if not mob then
        local best, bl, bc = nil, nil, nil
        for _, nm in ipairs(T.CU_NPCS) do
            local o, label = best_for(nm)
            if o and o.kind ~= 'none' and not o.locked and (not best or (o.time or 1e9) < (best.time or 1e9)) then
                best, bl, bc = o, label, code_for(nm)
            end
        end
        if not best then return nil, 'no way to a Sparks NPC (Rolandienne, Isakoth, Fhelm Jobeizat, Eternal Flame) known from here.' end
        reply(string.format('%s: going to %s for the Copper Vouchers...', my_name(), tostring(bl)))
        run_option(best, ctx, bl, bc)
        local t0 = os.clock()
        while os.clock() - t0 < 300 do
            coroutine.sleep(2)
            if T.stop then return nil, 'trade stopped.' end
            if not (N.cur or N.pending or N.armed) then
                mob = T.cu_near()
                if mob then break end
            end
        end
        if not mob then return nil, 'did not get to a Sparks NPC -- "aa trade copper" again when you are there.' end
        coroutine.sleep(1)
    end
    return get_there({mob.name}, reply)
end
-- what the NPC says while AA trades / exchanges: sent back to you
windower.register_event('incoming text', function(original)
    local s = T.cu_say
    if not s or type(original) ~= 'string' then return end
    if os.clock() > s.till then T.cu_say = nil; return end
    local t = original:gsub('[%c\127-\255]', ''):gsub('^%s+', ''):gsub('%s+$', '')
    if t == '' or s.n >= 10 then return end
    local who, msg = t:match('^(.-) : (.+)$')
    if (who and who == s.npc) or (not who and t:lower():find('voucher', 1, true)) then
        s.n = s.n + 1
        s.reply(string.format('%s: [%s] %s', my_name(), s.npc, who and msg or t))
    end
end)
function T.cu_listen(mob, reply, secs)
    T.cu_say = {npc = mob.name, reply = reply, till = os.clock() + (secs or 15), n = 0}
end

function T.cu_run(ctx, reply, quiet)
    local r = {kind = 'copper', t0 = os.clock()}
    T.run, T.stop = r, false
    local function done(msg)
        if T.run == r then T.run = nil end
        if msg then reply(my_name() .. ': ' .. msg) end
    end
    local p = me()
    if not p then return done() end
    if p.status ~= 0 then return done('stand still first (not fighting, resting or in a menu).') end
    local total = carried({T.CU_ID}, {0, 5, 6, 7})[T.CU_ID] or 0
    local far = (carried({T.CU_ID}, {1, 2, 4, 9})[T.CU_ID]) or 0
    if total == 0 then
        if quiet then return done() end
        return done('no Copper Vouchers in your inventory, satchel, sack or case' ..
            (far > 0 and string.format(' (%d in your Mog Safe / Storage / Locker -- move them out first)', far) or '') ..
            ' -- "aa trade copper menu" spends the stored ones.')
    end
    local mob, why = T.cu_goto(ctx, reply)
    if not mob then return done(why) end
    T.cur_get()
    local stored = T.cu_stored()
    local room = stored and math.max(0, T.CU_MAX - stored) or T.CU_MAX
    dbg(string.format('copper: %d carried, %s stored, room %d', total, tostring(stored), room))
    local gave = 0
    for round = 1, 12 do
        if T.stop then return done('trade stopped.') end
        if room <= 0 then break end
        -- into the inventory (8 stacks a trade)
        local _, inv = carried({T.CU_ID}, {0})
        if #inv < 8 then
            local _, other = carried({T.CU_ID}, FROM_BAGS)
            local moved = 0
            for _, st in ipairs(other) do
                if #inv + moved >= 8 or free_slots() - moved < 1 then break end
                windower.ffxi.get_item(st.bag, st.slot, st.count)
                moved = moved + 1
                coroutine.sleep(0.4)
            end
            if moved > 0 then
                wait_for(function() return #select(2, carried({T.CU_ID}, {0})) >= #inv + moved end, 5)
                _, inv = carried({T.CU_ID}, {0})
            end
        end
        -- only what fits: the last stack can go in part
        local ready, n = {}, 0
        for _, st in ipairs(inv) do
            if st.status == 0 and #ready < 8 and n < room then
                local c = math.min(st.count, room - n)
                ready[#ready + 1] = {slot = st.slot, count = c}
                n = n + c
            end
        end
        if #ready == 0 then break end
        local before = carried({T.CU_ID}, {0})[T.CU_ID] or 0
        mob = windower.ffxi.get_mob_by_index(mob.index) or mob
        if math.sqrt(mob.distance or 0) > 6 then return done(mob.name .. ' is too far away now -- trade stopped.') end
        T.cu_listen(mob, reply, 12)
        trade_npc(mob, ready)
        wait_for(function() return (carried({T.CU_ID}, {0})[T.CU_ID] or 0) < before or in_event() end, 6)
        -- a window of its own: yours (nothing pressed) -- wait up to a minute for it to close
        local t1 = os.clock()
        while in_event() and os.clock() - t1 < 60 and not T.stop do coroutine.sleep(0.2) end
        coroutine.sleep(1)
        local now = carried({T.CU_ID}, {0})[T.CU_ID] or 0
        local took = before - now
        gave = gave + math.max(0, took)
        room = room - math.max(0, took)
        dbg(string.format('copper: round %d, %d offered, %d taken', round, n, took))
        if in_event() then return done(mob.name .. '\'s window is still open -- close it and "aa trade copper" again.') end
        if took <= 0 then
            done(string.format('%s did not take the Copper Vouchers (%d still with you; %s stored).', mob.name,
                now + ((carried({T.CU_ID}, FROM_BAGS)[T.CU_ID]) or 0), tostring(stored or '?')))
            return T.cu_menu(reply, ctx)
        end
        if (carried({T.CU_ID}, {0, 5, 6, 7})[T.CU_ID] or 0) == 0 then break end
        coroutine.sleep(1.5)
    end
    T.cur_get()
    local left = carried({T.CU_ID}, {0, 5, 6, 7})[T.CU_ID] or 0
    done(string.format('gave %d Copper Voucher%s to %s -- %s stored (max %d)%s.', gave, gave == 1 and '' or 's', mob.name,
        tostring(T.cu_stored() or '?'), T.CU_MAX, left > 0 and string.format('; %d still with you: storage is full', left) or ''))
    if left > 0 then T.cu_menu(reply, ctx) end
end

-- the Copper Voucher exchange popup
function T.cu_rows()
    local held = carried({4059, 4060, 4061}, T.CU_ALLBAGS)
    local prov, curr = {}, {}
    for _, e in ipairs(T.CU_PROV) do prov[#prov + 1] = {e = e, have = held[e.id] or 0, cost = 2} end
    table.sort(prov, function(a, b) return a.have < b.have end)   -- the one you hold least first
    for i, c in ipairs(T.CU_CURR) do
        local have = T.cur_have(c)
        curr[#curr + 1] = {e = c, have = have, cost = 1, full = c.cap and have and have + 1000 > c.cap, rank = i}
    end
    return prov, curr
end
function T.cu_menu(reply, ctx)
    if not T.CUR.t275 then T.cur_get() end
    local stored = T.cu_stored()
    local prov, curr = T.cu_rows()
    local d = tdata()
    local rows = {}
    rows.title = string.format(' AA trade -- Copper Vouchers: %s stored (max %d)   left-click: exchange ~%d   [X] close ',
        tostring(stored or '?'), T.CU_MAX, T.CU_SPEND)
    rows[#rows + 1] = {info = true, head = true, text = ' Provisions: 2 vouchers an item (reforge materials, tradeable)'}
    for i, o in ipairs(prov) do
        local n = math.floor(math.min(T.CU_PROV_MAX * 2, stored or T.CU_PROV_MAX * 2) / 2)   -- v6.38: 30 a time (60 vouchers), the game's max
        rows[#rows + 1] = {
            text = string.format('   %3d %-17s for %3d vouchers   you have %d%s%s', n, o.e.name, n * 2, o.have,
                i == 1 and '  << best' or '', d.learned['cuex:' .. o.e.key] and '' or '  (pick once)'),
            hot = (i == 1),
            trade = function() coroutine.schedule(function() T.cu_ex_run(o, n * 2, reply, ctx) end, 0) end,
        }
    end
    rows[#rows + 1] = {info = true, head = true, text = ' Currencies: 1 voucher = 1000 (endgame use first)'}
    for _, o in ipairs(curr) do
        local n = math.min(T.CU_SPEND, stored or T.CU_SPEND)
        if o.e.cap and o.have then n = math.min(n, math.floor((o.e.cap - o.have) / 1000)) end
        if o.full or n <= 0 then
            rows[#rows + 1] = {info = true, text = string.format('   %-19s you have %s  FULL', o.e.name, count_str(o.have))}
        else
            rows[#rows + 1] = {
                text = string.format('   %7d %-19s for %3d vouchers   you have %s%s', n * 1000, o.e.name, n, count_str(o.have),
                    d.learned['cuex:' .. o.e.key] and '' or '  (pick once)'),
                trade = function() coroutine.schedule(function() T.cu_ex_run(o, n, reply, ctx) end, 0) end,
            }
        end
    end
    if not stored then rows[#rows + 1] = {info = true, text = '   (stored count unknown -- the game did not answer)'} end
    gui_show('trade', rows)
    N.gui_party = false
    for li, r in pairs(N.gui_lines or {}) do
        if r and r.hot then N.hover_li = li end
    end
    N.rows_dirty = true
    reply(string.format('%s: Copper Vouchers: %s stored -- exchange popup open (best now: %d %s for %d vouchers; you have %d).',
        my_name(), tostring(stored or '?'), math.floor(math.min(T.CU_PROV_MAX * 2, stored or 60) / 2), prov[1].e.name,
        math.floor(math.min(T.CU_PROV_MAX * 2, stored or 60) / 2) * 2, prov[1].have))
end

-- the NPC's menu: answered with what you picked (learned), or watched while you pick
windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x032 and id ~= 0x034 then return end
    local c = T.cux
    if not c or c.menu then return end
    local p = packets.parse('incoming', data)
    if p['NPC'] ~= c.npc_id then return end
    c.menu = p['Menu ID']
    if c.L then
        local steps = seq_parse(c.L.seq)
        coroutine.schedule(function()
            send_steps({npc_id = c.npc_id, npc_index = c.npc_index, menu = c.menu}, steps)
            c.sent = os.clock()
        end, 0.5)
        return true   -- answered by AA: not drawn
    end
end)
windower.register_event('outgoing chunk', function(id, data, modified, injected)
    if id ~= 0x05B or injected then return end
    local c = T.cux
    if not (c and c.menu and not c.L) then return end
    local p = packets.parse('outgoing', data)
    if p['Target Index'] ~= c.npc_index then return end
    c.seq[#c.seq + 1] = {menu = p['Menu ID'] or 0, opt = p['Option Index'] or 0, unk = p['_unknown1'] or 0, auto = p['Automated Message'] and true or false}
end)
-- one exchange row: spend about <want> stored vouchers on o
function T.cu_ex_run(o, want, reply, ctx)
    if T.run or T.ex then return reply(my_name() .. ': a trade is already running (aa stop stops it).') end
    local r = {kind = 'copper-ex', t0 = os.clock()}
    T.run, T.stop = r, false
    local function done(msg)
        if T.run == r then T.run = nil end
        T.cux = nil
        if msg then reply(my_name() .. ': ' .. msg) end
    end
    local mob, why = T.cu_goto(ctx, reply)
    if not mob then return done(why) end
    local key = 'cuex:' .. o.e.key
    local d = tdata()
    local function have_now()
        if o.e.id then return carried({o.e.id}, T.CU_ALLBAGS)[o.e.id] or 0 end
        return T.cur_have(o.e) or 0
    end
    T.cur_get()
    local spent, got0 = 0, have_now()
    for pass = 1, 60 do
        if T.stop then return done('exchange stopped.') end
        local s0 = T.cu_stored()
        if s0 and s0 < (o.cost or 1) then break end
        local L = d.learned[key]
        T.cux = {npc_id = mob.id, npc_index = mob.index, seq = {}, L = L}
        T.cu_listen(mob, reply, L and 8 or 200)
        poke(mob)
        if not L then
            reply(string.format('%s: in %s\'s menu pick the Copper Voucher exchange -> %s%s -- AA remembers it and does the rest itself.',
                my_name(), mob.name, o.e.name, o.e.id and ' (30 -- the most at a time)' or ''))
            wait_for(function() return T.cux and T.cux.menu end, 8)
            coroutine.sleep(1)
            local t1 = os.clock()
            while in_event() and os.clock() - t1 < 180 and not T.stop do coroutine.sleep(0.2) end
        else
            wait_for(function() return T.cux and T.cux.sent end, 8)
            coroutine.sleep(1.5)
            local t1 = os.clock()
            while in_event() and os.clock() - t1 < 10 do coroutine.sleep(0.2) end
        end
        coroutine.sleep(1)
        T.cur_get()
        local s1 = T.cu_stored()
        local used = (s0 and s1) and (s0 - s1) or 0
        if used <= 0 then
            return done(string.format('no vouchers were spent that time (%s stored)%s.', tostring(s1 or '?'),
                L and ' -- the remembered answers did not work; "aa trade copper forget ' .. o.e.key .. '" and pick it again' or ''))
        end
        spent = spent + used
        if not L then
            local c = T.cux
            if c and #c.seq > 0 then
                d.learned[key] = {menu = c.menu or 0, qty = used, seq = seq_str(c.seq)}
                tsave()
                reply(string.format('%s: remembered the %s exchange (%d vouchers a time) -- AA does it by itself from now on.', my_name(), o.e.name, used))
            else
                return done(string.format('spent %d vouchers, but AA did not see your menu answers -- nothing remembered.', used))
            end
        end
        if spent >= want - (used / 2) then break end
        coroutine.sleep(1)
    end
    local got = have_now() - got0
    T.cu_say = nil
    done(string.format('spent %d Copper Vouchers: +%d %s (you have %d) -- %s stored.', spent, got, o.e.name, have_now(), tostring(T.cu_stored() or '?')))
    -- the vouchers still with you go into the room just made
    if (carried({T.CU_ID}, {0, 5, 6, 7})[T.CU_ID] or 0) > 0 then
        coroutine.sleep(1.5)
        T.cu_run(ctx, reply, true)
    end
end

function aa_trade_stop()
    local busy = T.run or T.ex
    T.stop = true
    if T.ex then T.ex = nil end
    return busy and true or false
end

-- aa trade seals | crests | rems | list | swap <from> <to> [n] | rate 2|3|auto | forget <from> <to>
function aa_trade_command(ctx, words, reply)
    local w = {}
    for _, x in ipairs(words or {}) do w[#w + 1] = x end
    if T.pt_try and T.pt_try(ctx, w, reply) then return end   -- v6.33: aa trade <item> <n> <player>
    local first = (w[1] or ''):lower():gsub("'", '')
    if first == '' or first == 'help' then
        return reply("aa trade <item words|pots> <how many> <player> (v6.33) | copper (Copper Vouchers to the nearest Sparks NPC, only what fits under 999 stored; then the exchange popup) | copper menu (the exchange popup) | copper forget <row> | seals (or crests: every seal and crest to Shami) | rem / rems (Rem's Tales to Monisette) | aa trade list | aa trade swap <from> <to> [how many you get] | aa trade rate 2|3|auto")
    end
    if first == 'copper' or first == 'coppers' or first == 'voucher' or first == 'vouchers' then   -- v6.35: its own runner (v6.37: room + exchange popup)
        if T.run or T.ex then return reply(my_name() .. ': a trade is already running (aa stop stops it).') end
        local sub = (w[2] or ''):lower()
        if sub == 'menu' or sub == 'ex' or sub == 'exchange' or sub == 'list' then
            return coroutine.schedule(function() T.cu_menu(reply, ctx) end, 0)
        end
        if sub == 'forget' then
            local k = (w[3] or ''):lower()
            local d = tdata()
            if d.learned['cuex:' .. k] then
                d.learned['cuex:' .. k] = nil
                if T.lbase then T.lbase['cuex:' .. k] = nil end
                tsave()
                return reply(my_name() .. ': forgot the ' .. k .. ' voucher exchange -- pick it in the menu next time.')
            end
            return reply(my_name() .. ': no remembered voucher exchange "' .. k .. '" (beitetsu pluton boulder accolades silt sparks plasm kinetic cruor bayld notes imperial conquest).')
        end
        return coroutine.schedule(function() T.cu_run(ctx, reply) end, 0)
    end
    if (first == 'seals' or first == 'seal' or first == 'crests' or first == 'crest' or first == 'rem' or first == 'rems' or first == 'tales') then
        if T.run or T.ex then return reply(my_name() .. ': a trade is already running (aa stop stops it).') end
        local kind = (first:sub(1, 4) == 'seal' or first:sub(1, 5) == 'crest') and 'seals'
            or ((first:sub(1, 6) == 'copper' or first:sub(1, 7) == 'voucher') and 'copper') or 'rems'
        return coroutine.schedule(function() store_run(kind, reply) end, 0)
    end
    if first == 'list' or first == 'status' or first == 'counts' then
        local d = tdata()
        local fid = nil
        for _, e in ipairs(SEAL) do if (d.counts[e.id] or 0) >= 9999 then fid = e.id; break end end
        if w[2] then fid = seal_arg(table.concat(w, '', 2)) or fid end
        return show_list(fid, reply)
    end
    if first == 'rate' then
        local d = tdata()
        local v = (w[2] or ''):lower():gsub(':1$', '')
        if v == '2' or v == '3' then d.rate_set = tonumber(v)
        elseif v == 'auto' or v == 'off' then d.rate_set = nil
        else
            local r, why = rate_now()
            return reply(string.format('%s: Shemo exchange %d for 1 (%s). aa trade rate 2|3|auto', my_name(), r, why))
        end
        tsave()
        local r, why = rate_now()
        return reply(string.format('%s: Shemo exchange now %d for 1 (%s).', my_name(), r, why))
    end
    if first == 'swap' or first == 'exchange' or first == 'forget' then
        local a, b = seal_arg(w[2]), seal_arg(w[3])
        if not (a and b) or a == b then
            return reply('aa trade ' .. first .. ' <from> <to> -- bs, ks, kc, hkc, skc (beastmen\'s seal, Kindred\'s seal, Kindred\'s / High / Sacred Kindred\'s crest)')
        end
        if first == 'forget' then
            tdata().learned[a .. '>' .. b] = nil
            tsave()
            return reply(string.format('%s: forgot the learned %s -> %s exchange.', my_name(), BYID[a].short, BYID[b].short))
        end
        local get = tonumber(w[4]) or 1000
        get = math.max(1, math.floor(get))
        return coroutine.schedule(function() exch_run(a, b, get, reply) end, 0)
    end
    reply(my_name() .. ': aa trade -- unknown "' .. first .. '" (aa trade help).')
end
end   -- v5.49 aa trade


-- ===========================================================================
-- v6.11: routes you record yourself (Mark, 2026-12-15: "i want a special
-- '//aa nav king1' function that navigates me from the book in King Ranperre's
-- tomb to the 1st Master Level Farming spot. I will run along and do a command
-- to specify navigation points to use").
--   aa nav rec <name>    start recording where you stand (the book)
--   aa nav pt            a point here (corners, doorways) -- AA also keeps a
--                        trail every 1.5y and keeps its corners when you finish
--   aa nav rec done      save (your spot now = the end); rec cancel = throw away
--   aa nav <name>        walk it (from the nearest point on; from another zone:
--                        aa nav to its first zone, then the walk)
--   aa nav routes / forget <name>
-- Doors and menus (Mark, 12-15: "this needs to include clicking on doors, and
-- accessing popup menus to select entry"): whatever you click while recording
-- (a door, a ??? , an NPC) is kept at the spot you clicked it from, with every
-- menu choice you make in its popup. Walking the route, AA stops there, clicks
-- it itself and answers its menu with the same choices (the menu is not shown),
-- waits for the door to open, then walks on.
-- Zone lines on the way are fine: each zone is a leg of the same route.
-- Saved in data/nav_routes.lua (every character on this PC can walk it; a
-- /p "aa nav king1" walks the whole party there).
-- Everything here hangs off N (nav.lua is at Lua's 200-locals limit).
-- ===========================================================================
N.RT = {file = 'nav_routes.lua'}
function N.rt_load()
    local R = N.RT
    if not R.all then R.all = read_table(data_file(R.file)) or {} end
    return R.all
end
-- v6.19 (Mark, 12-16: "please save the routes for other players on other
-- computers... save with shop data for aa buy ... Please update the
-- github"): aa_routes.lua = every route recorded on the release PC, shipped
-- by aa update like aa_shops.lua. Your own data/nav_routes.lua wins by name.
-- v6.70 (Mark, 12-22: "why doesn't '//aa nav king1' work on another PC?"):
-- a missing / unreadable aa_routes.lua is no longer kept as "no routes" for
-- the whole session -- read again every 30 s, fetched from GitHub (every 5 min
-- at most) until it is there.
function N.rt_base()
    local R = N.RT
    if R.base and (R.base_ok or os.clock() < (R.base_t or 0)) then return R.base end
    local got = read_table(windower.addon_path .. 'aa_routes.lua')
    if got then R.base, R.base_ok = got, true; return got end
    R.base, R.base_t = R.base or {}, os.clock() + 30
    if not R.fetching and aa_routes_fetch and os.clock() >= (R.fetch_t or 0) then
        R.fetching, R.fetch_t = true, os.clock() + 300
        coroutine.schedule(function()
            local ok, done = pcall(aa_routes_fetch)
            R.fetching = nil
            if ok and done then R.base, R.base_ok, R.base_t = nil, nil, nil end   -- read again next time
        end, 0)
    end
    return R.base
end
-- v6.70: "shipped with vX, N routes" (or why there are none) for aa nav routes
function N.rt_base_info()
    local b, n = N.rt_base(), 0
    for _ in pairs(b) do n = n + 1 end
    local f = io.open(windower.addon_path .. 'aa_routes.lua', 'r')
    local head = f and f:read('*l') or nil
    if f then f:close() end
    local v = head and head:match('shipped with v([%d%.]+)')
    if not f then return n, 'aa_routes.lua is missing on this PC' .. (N.RT.fetching and ' -- fetching it from GitHub' or ' -- aa update brings it') end
    if not N.RT.base_ok then return n, 'aa_routes.lua does not load on this PC -- aa update fixes it' end
    return n, string.format('aa_routes.lua (shipped with v%s): %d routes', tostring(v or '?'), n)
end
N.RT_VIRT = {}   -- v7.07: routes made on the fly (aa farm <NM name>)
function N.rt_get(name)
    return N.RT_VIRT[name] or N.rt_load()[name] or N.rt_base()[name]
end
function N.rt_save()
    local all = N.rt_load()
    local f = io.open(data_file(N.RT.file), 'w')
    if not f then return false end
    f:write('-- AutoAttack aa nav: routes recorded by hand (aa nav rec <name> / aa nav pt / aa nav rec done)\n')
    f:write('-- [name] = {by, made, legs = {{zone = <zone id>, pts = "x,y;x,y;..."}, ...}}\nreturn {\n')
    local keys = {}
    for k in pairs(all) do keys[#keys + 1] = k end
    table.sort(keys)
    for _, k in ipairs(keys) do
        local r = all[k]
        f:write(string.format('    [%q] = {by = %q, made = %q, legs = {\n', k, tostring(r.by or ''), tostring(r.made or '')))
        for _, l in ipairs(r.legs or {}) do
            local u = {}
            for i, x in pairs(l.uses or {}) do
                u[#u + 1] = string.format('[%d] = {name = %q, idx = %d, seq = %q}', i, tostring(x.name), tonumber(x.idx) or 0, tostring(x.seq or ''))
            end
            f:write(string.format('        {zone = %d, pts = %q%s},\n', l.zone, l.pts, #u > 0 and (', uses = {' .. table.concat(u, ', ') .. '}') or ''))
        end
        f:write('    }},\n')
    end
    f:write('}\n')
    f:close()
    return true
end
function N.rt_here()
    local m = windower.ffxi.get_mob_by_target('me')
    if m and tonumber(m.x) then return m end
    return nil
end
-- Douglas-Peucker: keeps the corners of the trail, drops the points on a straight line
function N.rt_simplify(raw, eps)
    if #raw <= 2 then return raw end
    local keep = {[1] = true, [#raw] = true}
    for i, p in ipairs(raw) do if p.keep then keep[i] = true end end
    local function seg(a, b)
        local ax, ay, bx, by = raw[a].x, raw[a].y, raw[b].x, raw[b].y
        local dx, dy = bx - ax, by - ay
        local L = math.sqrt(dx * dx + dy * dy)
        local bi, bd = nil, eps
        for i = a + 1, b - 1 do
            local d
            if L < 0.01 then d = math.sqrt((raw[i].x - ax) ^ 2 + (raw[i].y - ay) ^ 2)
            else d = math.abs(dy * raw[i].x - dx * raw[i].y + bx * ay - by * ax) / L end
            if d > bd then bi, bd = i, d end
        end
        if bi then keep[bi] = true; seg(a, bi); seg(bi, b) end
    end
    local marks = {}
    for i = 1, #raw do if keep[i] then marks[#marks + 1] = i end end
    for j = 1, #marks - 1 do seg(marks[j], marks[j + 1]) end
    local out = {}
    for i, p in ipairs(raw) do if keep[i] then out[#out + 1] = p end end
    return out
end
function N.rt_add(leg, m, keep)
    local last = leg.raw[#leg.raw]
    local x, y = math.floor(m.x * 10 + 0.5) / 10, math.floor(m.y * 10 + 0.5) / 10
    if last and not keep and math.sqrt((x - last.x) ^ 2 + (y - last.y) ^ 2) < 1.5 then return end
    if last and keep and math.sqrt((x - last.x) ^ 2 + (y - last.y) ^ 2) < 0.5 then last.keep = true; return end
    leg.raw[#leg.raw + 1] = {x = x, y = y, keep = keep or nil}
end
function N.rt_pts(str)
    local pts = {}
    for x, y in tostring(str):gmatch('(%-?[%d%.]+),(%-?[%d%.]+)') do pts[#pts + 1] = {x = tonumber(x), y = tonumber(y)} end
    return pts
end
function N.rt_nearest(pts, m)
    local bi, bd = 1, nil
    for i, p in ipairs(pts) do
        local d = math.sqrt((m.x - p.x) ^ 2 + (m.y - p.y) ^ 2)
        if not bd or d < bd then bi, bd = i, d end
    end
    -- already past it toward the next one: aim for the next one
    local n = pts[bi + 1]
    if n then
        local seg = math.sqrt((pts[bi].x - n.x) ^ 2 + (pts[bi].y - n.y) ^ 2)
        if math.sqrt((m.x - n.x) ^ 2 + (m.y - n.y) ^ 2) < seg then bi = bi + 1 end
    end
    return bi, bd
end
function N.rt_stop(quiet)
    local R = N.RT
    local busy = R.run or R.resume
    if R.run and R.run.running then windower.ffxi.run(false) end
    R.run, R.resume = nil, nil
    return busy and true or false
end
-- v6.22 (Mark, 12-16: "detect ... where the character is so that the
-- command can start at a reasonable nav point"): a ??? that moves you splits
-- the route into floors -- the part after it is at the height the move
-- lands you (z); the nearest point is looked for only on your own floor, so
-- standing upstairs never starts you on a downstairs point right below.
function N.rt_start(pts, uses, m)
    local parts = {{a = 1, b = #pts, z = nil}}
    local cuts = {}
    for i, u in pairs(uses or {}) do
        local cz = tostring(u.seq or ''):match('c:%-?[%d%.]+,%-?[%d%.]+,(%-?[%d%.]+)')
        if cz and tonumber(i) then cuts[#cuts + 1] = {i = tonumber(i), z = tonumber(cz), name = u.name} end
    end
    table.sort(cuts, function(x, y) return x.i < y.i end)
    for _, c in ipairs(cuts) do
        local last = parts[#parts]
        if c.i < last.b then
            last.b = c.i   -- up to and with the ??? itself
            parts[#parts + 1] = {a = c.i + 1, b = #pts, z = c.z, after = c.name, at = c.i}
        end
    end
    local my_z = tonumber(m.z)
    local pick = nil
    if my_z and #parts > 1 then
        for k = #parts, 2, -1 do
            if parts[k].z and math.abs(my_z - parts[k].z) <= 4 then pick = k; break end
        end
        pick = pick or 1
    end
    local lo, hi = 1, #pts
    if pick then lo, hi = parts[pick].a, parts[pick].b end
    local bi, bd = lo, nil
    for i = lo, hi do
        local d = math.sqrt((m.x - pts[i].x) ^ 2 + (m.y - pts[i].y) ^ 2)
        if not bd or d < bd then bi, bd = i, d end
    end
    -- already past it toward the next one (same floor): aim for the next one
    local n = pts[bi + 1]
    if n and bi + 1 <= hi and not (uses and uses[bi]) then
        local seg = math.sqrt((pts[bi].x - n.x) ^ 2 + (pts[bi].y - n.y) ^ 2)
        if math.sqrt((m.x - n.x) ^ 2 + (m.y - n.y) ^ 2) < seg then bi = bi + 1 end
    end
    local part = nil
    if pick then
        part = (pick == 1) and string.format('before the %s (point %d)', tostring(cuts[1] and cuts[1].name or '???'), parts[1].b)
               or string.format('past the %s (point %d) -- its floor', tostring(parts[pick].after), parts[pick].at)
    end
    return bi, part
end
-- ===========================================================================
-- v7.02 (Mark, 12-27: "utilizing the 3d meshes and navigation knowledge
-- directly into AA somehow, while keeping memory low"): PlayerNav's walk
-- meshes, through nav_mesh.lua. Each job loads the zone's mesh, works out the
-- way and drops it again (3-12 MB for a split second, nothing kept).
--   * aa nav <route> / aa farm <route>: where the straight line between two
--     recorded points crosses a wall / water / a drop, the way round goes in
--     -- a route can be just a few points.
--   * stuck on the way to a point: the way round on the mesh first (then the
--     old sidesteps).
-- nav.mesh = false turns it off. aa nav mesh: is there a mesh here, what it costs.
-- ===========================================================================
function N.mesh()
    if opt('mesh') == false then return nil end
    if N.MESH_M == nil then
        local f = loadfile(windower.addon_path .. 'nav_mesh.lua')
        if not f and aa_shops_fetch then   -- v7.03: missing (updated from v7.01 or older): get it
            pcall(aa_shops_fetch, 'mesh', 'MESH', 'PlayerNav mesh walker')
            f = loadfile(windower.addon_path .. 'nav_mesh.lua')
        end
        N.MESH_M = f and f() or false
        if N.MESH_M then N.MESH_M.links = function(z) return N.mrec_links(z) end end   -- v7.64: recorded walks
    end
    return N.MESH_M or nil
end
-- ===========================================================================
-- v7.64 (Mark, 12-27: "how can we fill in the mesh data there... its still stuck?
-- is there a command where I can walk around the give POS data to fill in the
-- mesh map?"): aa nav mesh rec -- walk the way the mesh is missing (Upper Jeuno:
-- from the street down to the stables) -- aa nav mesh stop. AA keeps your
-- position every 1.5y you move (and your height); the walk is kept per zone
-- ("meshlink:<zone>:<n>" in nav_learned -- it ships with AA). When the mesh has
-- no way between two places, a walk that passes near both carries the way:
-- the mesh to the walk's point nearest you, along the walk, then on to the goal.
-- aa nav mesh walks: the walks kept here; aa nav mesh forget [n|all].
-- A zone change or aa stop ends a recording (and keeps it).
-- ===========================================================================
function N.mrec_links(z)
    local out = {}
    local pre = 'meshlink:' .. tostring(z) .. ':'
    local keys = {}
    for k in pairs(N.learned or {}) do if type(k) == 'string' and k:sub(1, #pre) == pre then keys[#keys + 1] = k end end
    table.sort(keys)
    for _, k in ipairs(keys) do
        local wk = {}
        for x, y, h in tostring(N.learned[k]):gmatch('(%-?[%d%.]+),(%-?[%d%.]+),(%-?[%d%.]+)') do
            wk[#wk + 1] = {x = tonumber(x), y = tonumber(y), z = tonumber(h)}
        end
        if #wk >= 2 then wk.key = k; out[#out + 1] = wk end
    end
    return out
end
function N.mrec_tick(now)
    local R = N.MREC
    if not R then return end
    if zone_id() ~= R.zone then return N.mrec_end('zone change') end
    if now < (R.next or 0) then return end
    R.next = now + 0.25
    local m = windower.ffxi.get_mob_by_target('me')
    if not (m and m.x) then return end
    local l = R.pts[#R.pts]
    if not l or (m.x - l.x) ^ 2 + (m.y - l.y) ^ 2 >= 1.5 ^ 2 then
        R.pts[#R.pts + 1] = {x = m.x, y = m.y, z = tonumber(m.z) or 0}
        if #R.pts % 40 == 0 then tell_ctx(R.ctx, string.format('%s: mesh walk -- %d points so far (aa nav mesh stop keeps it).', my_name(), #R.pts)) end
        if #R.pts >= 400 then N.mrec_end('400 points') end
    end
end
function N.mrec_end(why)
    local R = N.MREC
    if not R then return end
    N.MREC = nil
    if #R.pts < 3 then return tell_ctx(R.ctx, my_name() .. ': mesh walk too short -- nothing kept.') end
    local n = 1
    while N.learned['meshlink:' .. R.zone .. ':' .. n] do n = n + 1 end
    local parts = {}
    for _, p in ipairs(R.pts) do parts[#parts + 1] = string.format('%.1f,%.1f,%.1f', p.x, p.y, p.z) end
    N.learned['meshlink:' .. R.zone .. ':' .. n] = table.concat(parts, ';')
    pcall(save_learned)
    pcall(N.sync_nav_save)
    local len, prev = 0, nil
    for _, p in ipairs(R.pts) do if prev then len = len + math.sqrt((p.x - prev.x) ^ 2 + (p.y - prev.y) ^ 2) end; prev = p end
    tell_ctx(R.ctx, string.format('%s: mesh walk %d kept for %s (%s) -- %d points, %.0fy. AA uses it where the mesh has no way; it ships with AA.',
        my_name(), n, zname(R.zone), why or 'stopped', #R.pts, len))
end
function N.mrec_cmd(low, reply)
    local ctx = {reply = reply}
    if low == 'mesh stop' or low == 'mesh rec stop' or low == 'mesh record stop' then
        if not N.MREC then return reply(my_name() .. ': no mesh walk being recorded.') end
        N.MREC.ctx = ctx
        return N.mrec_end('aa nav mesh stop')
    end
    if low:find('^mesh rec') then
        if N.MREC then return reply(my_name() .. ': already recording a mesh walk (aa nav mesh stop keeps it).') end
        local m = windower.ffxi.get_mob_by_target('me')
        N.MREC = {zone = zone_id(), pts = {}, ctx = ctx}
        if m and m.x then N.MREC.pts[1] = {x = m.x, y = m.y, z = tonumber(m.z) or 0} end
        return reply(string.format('%s: recording a mesh walk in %s -- walk the way the mesh misses (from where AA can get to, to where it can\'t), then aa nav mesh stop.', my_name(), zname(zone_id())))
    end
    local z = zone_id()
    local list = N.mrec_links(z)
    if low:find('^mesh forget') then
        local w = low:match('^mesh forget%s+(%S+)')
        if not w then return reply(my_name() .. ': aa nav mesh forget <n> | all (aa nav mesh walks lists them).') end
        local n = 0
        for i, wk in ipairs(list) do
            if w == 'all' or tonumber(w) == i then N.learned[wk.key] = nil; n = n + 1 end
        end
        pcall(save_learned)
        return reply(string.format('%s: forgot %d mesh walk%s in %s.', my_name(), n, n == 1 and '' or 's', zname(z)))
    end
    if #list == 0 then return reply(my_name() .. ': no mesh walks kept for ' .. zname(z) .. ' (aa nav mesh rec to record one).') end
    for i, wk in ipairs(list) do
        local a, b = wk[1], wk[#wk]
        reply(string.format('  %d: %d points, from (%.0f, %.0f) to (%.0f, %.0f)', i, #wk, a.x, a.y, b.x, b.y))
    end
end
-- v7.08: in the game a mesh job took 1.3-2.2 s and froze the game that long.
-- sleep = true: in an AA coroutine, cut into ~8 ms slices with a frame between;
-- done = function: in the background, done(result) when it's ready. The zone's
-- mesh is kept while in use (nav_mesh.lua drops it 60 s after its last use).
local function mesh_note(M)
    local L = M.last or {}
    return string.format('%d ms in %d slice%s%s', L.ms or 0, L.slices or 1, (L.slices or 1) == 1 and '' or 's',
        L.loaded and string.format(', mesh loaded: %d KB', L.kb or 0) or '')
end
-- v7.58: the height of an NPC the game shows near a spot (within 50y), or nil
function N.npc_z(name, x, y)
    if not (name and x and y) then return nil end
    for idx, nm in pairs(windower.ffxi.get_mob_list() or {}) do
        if nm == name then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and tonumber(m.x) and tonumber(m.z) and (m.x - x) ^ 2 + (m.y - y) ^ 2 < 64 then return m.z end
        end
    end
    local ok, h = pcall(N.np_height, name, x, y)   -- v7.61: not in view: as seen before / the list
    return ok and h or nil
end
function N.mesh_dense(pts, uses, why, sleep, done)
    local M = N.mesh()
    local z = zone_id()
    if not (M and M.has(z) and pts and #pts >= 2) then
        if done then done(nil) end
        return pts, uses, 0
    end
    local me = windower.ffxi.get_mob_by_target('me')
    local function fin(r, e)
        if not r then dbg('mesh: ' .. tostring(why) .. ' -- ' .. tostring(e)); return nil end
        dbg(string.format('mesh: %s -- %d points + %d around walls (%s)', tostring(why), #pts, r.added, mesh_note(M)))
        return r
    end
    if done then
        M.dense(z, pts, me and me.z or 0, uses, function(r, e) done(fin(r, e)) end)
        return pts, uses, 0
    end
    local r = fin(M.dense(z, pts, me and me.z or 0, uses, nil, sleep))
    if not r then return pts, uses, 0 end
    return r.pts, r.uses, r.added
end
function N.mesh_detour(p, why, sleep, done)
    local M = N.mesh()
    local z = zone_id()
    local me = windower.ffxi.get_mob_by_target('me')
    if not (M and me and M.has(z)) then
        if done then done(nil) end
        return nil
    end
    local a, b = {x = me.x, y = me.y, z = tonumber(me.z) or 0}, {x = p.x, y = p.y, z = tonumber(p.z)}
    local function fin(w, e)
        dbg(string.format('mesh: %s -- way to (%.0f, %.0f): %s (%s)', why or 'stuck', p.x, p.y,
            w and (#w .. ' legs') or tostring(e), mesh_note(M)))
        if w then
            -- v9.21 (Mark, 12-30 08:16, the SE of Abyssea - Tahrongi): 08:21-08:22 the way west went
            -- by an escape point learned at (133, -660) -- off the mesh, in a pocket north of the
            -- corridor -- and stuck there. A corner moved wider (v8.95) or an escape point put in
            -- (v9.09) is kept only where the mesh has floor; else the mesh's own point
            local w0 = w
            local ww = N.wedge_widen(w, a)   -- v8.95: wider round the corners walks wedged at
            if ww and ww ~= w0 and #ww == #w0 and M.floor_ok then
                for k = 1, #ww do
                    local q, q0 = ww[k], w0[k]
                    if (q.x - q0.x) ^ 2 + (q.y - q0.y) ^ 2 > 0.01 and M.floor_ok(z, q.x, q.y, q.z or q0.z) == false then ww[k] = q0 end
                end
            end
            w = N.esc_apply(ww or w, a)   -- v9.09: by the point that got you past a stuck spot
            if w and M.floor_ok then
                local keep, drop = {}, 0
                for k, q in ipairs(w) do
                    local zq = q.z or (w[k + 1] and w[k + 1].z) or a.z
                    if q.esc and M.floor_ok(z, q.x, q.y, zq) == false then drop = drop + 1 else keep[#keep + 1] = q end
                end
                if drop > 0 then dbg(string.format('mesh: %d learned escape point%s off the mesh -- left out.', drop, drop == 1 and '' or 's')) end
                w = keep
            end
        end
        return w
    end   -- v7.14: the goal's height when known
    if done then
        M.detour(z, a, b, function(w, e) done(fin(w, e)) end)
        return nil
    end
    return fin(M.detour(z, a, b, nil, sleep))
end
-- v7.08: a route walk's points filled in from the mesh in the background
-- (nearest = the new leg's nearest point, else where rt_start would begin)
function N.rt_mesh(a, nearest)
    local li = a.li
    N.mesh_dense(a.pts, a.uses, 'route ' .. tostring(a.name), nil, function(r)
        if not r or r.added == 0 or N.RT.run ~= a or a.li ~= li or next(a.used) then return end
        local m = windower.ffxi.get_mob_by_target('me')
        if not (m and m.x) then return end
        a.pts, a.uses = r.pts, r.uses
        a.pi = nearest and N.rt_nearest(a.pts, m) or N.rt_start(a.pts, a.uses, m)
        a.best, a.best_t = math.huge, os.clock()
    end)
end
-- v7.05 (Mark, 12-27: "//aa nav bugbear strongman"): notorious monsters from
-- aa_nms.lua (2,268 NMs from the server project's zone data: zone, spawn spots
-- of the NM and its placeholders, placeholder IDs). Read for one search and
-- dropped -- nothing kept. Spots are close; IDs may differ from retail.
function N.nm_list()
    local chunk = loadfile(windower.addon_path .. 'aa_nms.lua')
    if not chunk and aa_shops_fetch and not N.NMS_FETCHED then   -- missing (updated from v7.04 or older)
        N.NMS_FETCHED = true
        pcall(aa_shops_fetch, 'nms', 'NMS', 'NM list for aa nav')
        chunk = loadfile(windower.addon_path .. 'aa_nms.lua')
    end
    if not chunk then return {} end
    setfenv(chunk, {})
    local ok, list = pcall(chunk)
    return (ok and type(list) == 'table') and list or {}
end
-- v7.07: the NM list as entries {name, zone, spots = {{x, y}}, ph = "id,id"}
function N.nm_all()
    local out = {}
    for _, line in ipairs(N.nm_list()) do
        local name, z, spots, ph, rs = tostring(line):match('^([^\t]+)\t(%d+)\t([^\t]*)\t?([^\t]*)\t?(.*)$')
        if name then
            local sp = {}
            for x, y in spots:gmatch('(%-?%d+),(%-?%d+)') do sp[#sp + 1] = {x = tonumber(x), y = tonumber(y)} end
            local resp = {}   -- v7.11: placeholder id -> {s = respawn seconds, x, y}
            for e in tostring(rs or ''):gmatch('[^,]+') do   -- id:secs:x:y[:timed pops] (v7.21)
                local id, s, x, y, n, r0, v = e:match('^(%d+):(%d+):(%-?%d+):(%-?%d+):?(%d*):?(%d*):?(%a*)$')   -- v7.27: :resource:v
                if id then resp[tonumber(id)] = {s = tonumber(s), x = tonumber(x), y = tonumber(y), n = tonumber(n) or 0,
                    res = tonumber(r0) or (n == '' and tonumber(s)) or nil, v = v == 'v'} end
            end
            if #sp > 0 then out[#out + 1] = {name = name, zone = tonumber(z), spots = sp, ph = ph, resp = resp} end
        end
    end
    return out
end
function N.nm_find(name, zone)
    local ln = tostring(name or ''):lower()
    for _, e in ipairs(N.nm_all()) do
        if e.name:lower() == ln and (not zone or e.zone == zone) then return e end
    end
end
-- ===========================================================================
-- v7.07 (Mark, 12-27, on "the walk to an NM's spawn spot doesn't use the
-- PlayerNav maps yet" and "aa farm <NM name> isn't built": "can we work on
-- these?"):
--   * aa nav <NM name>: once the trip lands in the NM's zone, AA walks you to
--     its spawn spot -- the way round on the PlayerNav mesh (straight there
--     without a mesh); a fight pauses it; stuck: one new way round, then it
--     leaves the rest to you.
--   * aa farm <NM name> [keep]: gets there (trip + mesh), walks between the
--     NM's spawn spots (its placeholders' spots), AA kills the NM and its
--     placeholders (whitelist: the NM by name first, then the placeholder
--     IDs). The list's placeholder IDs come from the server project and may
--     be off: a mob that stands still on a spawn spot (within 5y, 5 s) is
--     taken as a placeholder, added to the whitelist, told, and remembered
--     ("nmph:<zone>:<NM>" in nav_learned -- ships with AA). Stops when the
--     NM is dead ("keep": keeps camping). aa farm stop / aa stop end it.
--     (v7.29: camping on is the default; "once" stops at the first kill)
-- ===========================================================================
-- v7.08 (Mark, 12-27: "'//aa nav splintered' was just used. Now with mesh
-- data, can't we walk the character all the way there?"): every aa nav goal --
-- an NPC, an NM, and the way into the next zone when the trip goes on foot --
-- is walked to (nav.walk_to = false: AA only points the way, as before).
-- The way is worked out in the background; a zone line is walked into.
function N.mw_nm_start(name, zone, x, y, ctx, guide, stop_at)   -- v7.94: stop_at (yalms short of the spot)
    if N.RF and N.RF.on and not N.RF.travel then return end   -- the farm does its own walking (not on its trip there)
    if opt('walk_to') == false then return end
    if zone_id() ~= zone or not (x and y) then return end
    local kind = guide and 'door' or (N.nm_find(name, zone) and 'nm' or 'npc')
    local m = windower.ffxi.get_mob_by_target('me')
    if not (m and m.x) then return end
    local d = math.sqrt((m.x - x) ^ 2 + (m.y - y) ^ 2)
    if d < (stop_at and math.max(stop_at + 0.5, 1.5) or (kind == 'door' and 2 or 6)) then return end
    if N.MW then windower.ffxi.run(false) end
    local W = {pts = {{x = x, y = y}}, i = 1, ctx = ctx, name = name, zone = zone, kind = kind, best = math.huge, bt = os.clock(), wait = true, stop_at = stop_at}
    N.MW = W
    local what = kind == 'nm' and (name .. "'s spawn spot") or name
    coroutine.schedule(function()
        if not guide then N.trust_gate(ctx) end   -- v7.10: Trusts first (v7.90: not when walking out of the zone)
        if N.MW ~= W then return end
        local M = N.mesh()
        if not (M and M.has(zone)) then
            W.wait = nil
            W.best, W.bt = math.huge, os.clock()
            return tell_ctx(ctx, string.format('%s: walking to %s -- %dy, straight there (no PlayerNav mesh for %s).', my_name(), what, math.floor(d + 0.5), zname(zone)))
        end
        W.gz = kind == 'npc' and N.npc_z(name, x, y) or nil   -- v7.58: his real height
        N.mesh_detour({x = x, y = y, z = W.gz}, 'to ' .. name, nil, function(w)
            if N.MW ~= W then return end
            W.wait = nil
            W.best, W.bt = math.huge, os.clock()
            if w and #w > 0 then W.pts, W.i = w, 1 end
            tell_ctx(ctx, string.format('%s: walking to %s -- %dy, %s.', my_name(), what, math.floor(d + 0.5),
                (w and #w > 0) and (#w .. ' leg' .. (#w == 1 and '' or 's') .. ' on the PlayerNav mesh') or 'straight there (no way found on the mesh)'))
        end)
    end, 0)
end
-- v8.09: the live mobs here that see / hear through Sneak and Invisible and would aggro you
function N.ts_mobs()
    local p = windower.ffxi.get_player()
    if not (p and N.mob_zone_read) then return nil end
    local z = zone_id()
    local S = N.STZ
    if not (S and S.zone == z) then S = {zone = z, data = N.mob_zone_read(z)}; N.STZ = S end
    S.t = os.clock()
    local lvl = tonumber(p.main_job_level) or 99
    local gap = N.st_gap(lvl)
    local names = S.tsn
    if not names then
        names = {}
        for _, e in ipairs(S.data and S.data.list or {}) do
            local f = e.flags or ''
            if f:find('A') and f:find('T') and (e.lmax or lvl) + gap >= lvl then names[e.name] = true end
        end
        S.tsn = names
    end
    if not next(names) then return nil end
    local out = nil
    for _, mb in pairs(windower.ffxi.get_mob_array() or {}) do
        if mb and mb.spawn_type == 16 and mb.x and names[mb.name] and (mb.hpp or 0) > 0 and mb.status ~= 1 and (mb.claim_id or 0) == 0 then
            out = out or {}
            out[#out + 1] = mb
        end
    end
    return out
end
-- points every 4y along the way from you (m) through pts[i..], dist yalms at most
function N.ts_way(pts, i, m, dist)
    local out, px, py, left = {{x = m.x, y = m.y}}, m.x, m.y, dist
    local k = i or 1
    while pts[k] and left > 0 do
        local q = pts[k]
        local d = math.sqrt((q.x - px) ^ 2 + (q.y - py) ^ 2)
        local f = math.min(1, left / math.max(d, 0.01))
        local n = math.max(1, math.ceil(d * f / 4))
        for s = 1, n do out[#out + 1] = {x = px + (q.x - px) * f * s / n, y = py + (q.y - py) * f * s / n} end
        left, px, py, k = left - d, q.x, q.y, k + 1
    end
    return out
end
function N.ts_near(list, way, r)
    local r2 = r * r
    for _, mb in ipairs(list) do
        for _, w in ipairs(way) do
            if (w.x - mb.x) ^ 2 + (w.y - mb.y) ^ 2 < r2 then return mb end
        end
    end
end
-- in a coroutine: the way round mob (a spot off to each side of it, the shorter clear one)
-- v8.96 (Mark, 12-29 14:27: "try VERY hard to avoid killing the NMs before you need the items
-- from them, as we may have to wait extra time for that. That happened about 10 min ago with
-- Minhocao"): at 14:18 the walk to Glavoid's ??? passed Minhocao (its key item already held);
-- it aggroed and was killed -- an hour's wait for the next. Now, in a pop farm, an NM of the
-- plan whose key item / drop you hold (or that isn't the step on now) is kept clear of: the
-- way goes round it (35y off), checked every second along the next 60y; never pulled
function N.pf_spare_names(PF)
    PF = PF or N.PF
    if not (PF and PF.on == true and PF.P) then return nil end
    local now = os.clock()
    if PF.spare and now - (PF.spare_t or 0) < 15 then return PF.spare end
    PF.spare_t = now
    local P = PF.P
    local _, items, kis = N.pf_have(PF)
    local out = {}
    for k, list in pairs(P.by_ki or {}) do
        if kis[k] then for _, s in ipairs(list) do if s.d and s.d.name then out[N.pops_norm(s.d.name)] = s.d.name end end end
    end
    for i, list in pairs(P.by_item or {}) do
        if items[i] and items[i].n > 0 and i ~= PF.id then
            for _, s in ipairs(list) do if s.d and s.d.nm and s.d.name then out[N.pops_norm(s.d.name)] = s.d.name end end
        end
    end
    local cur = PF.cur_st
    if cur then out[N.pops_norm(cur.mob or cur.nm or '')] = nil end
    PF.spare = out
    return out
end
function aa_nav_spare(name)
    local S = N.PF and N.PF.on == true and N.pf_spare_names()
    return S and S[N.pops_norm(name)] ~= nil or false
end
function N.pf_spare_near(path, i, m, ahead, r)
    local S = N.pf_spare_names()
    if not (S and next(S)) then return nil end
    local list = {}
    for _, mb in pairs(windower.ffxi.get_mob_array() or {}) do
        if mb and mb.spawn_type == 16 and mb.name and (mb.hpp or 0) > 0 and mb.valid_target and mb.x
           and S[N.pops_norm(mb.name)] and (mb.claim_id or 0) == 0 then list[#list + 1] = mb end
    end
    if #list == 0 then return nil end
    return N.ts_near(list, N.ts_way(path, i, m, ahead or 60), r or 35)
end
-- a way from where you are to goal that keeps r away from mb (nil: none); in a coroutine
function N.way_around(m, goal, mb, r)
    local M = N.mesh and N.mesh()
    local z = zone_id()
    if not (M and m and m.x and goal and M.has(z)) then return nil end
    local dx, dy = goal.x - m.x, goal.y - m.y
    local dl = math.sqrt(dx * dx + dy * dy)
    if dl < 1 then return nil end
    local px, py = -dy / dl, dx / dl
    local best = nil
    for _, s in ipairs({1, -1}) do
        local P = {x = mb.x + px * (r + 8) * s, y = mb.y + py * (r + 8) * s}
        local w1 = M.detour(z, {x = m.x, y = m.y, z = tonumber(m.z) or 0}, P, nil, true)
        if w1 and #w1 > 0 then
            local e = w1[#w1]
            local w2 = M.detour(z, {x = e.x, y = e.y, z = tonumber(e.z) or tonumber(m.z) or 0}, {x = goal.x, y = goal.y, z = goal.z}, nil, true)
            if w2 and #w2 > 0 then
                local all, len, qx, qy = {}, 0, m.x, m.y
                for _, q in ipairs(w1) do all[#all + 1] = q end
                for _, q in ipairs(w2) do all[#all + 1] = q end
                for _, q in ipairs(all) do len = len + math.sqrt((q.x - qx) ^ 2 + (q.y - qy) ^ 2); qx, qy = q.x, q.y end
                if not N.ts_near({mb}, N.ts_way(all, 1, m, len + 5), r) and (not best or len < best.len) then best = {pts = all, len = len} end
            end
        end
    end
    return best and best.pts or nil
end
function N.ts_around(W, mb, r)
    local M = N.mesh()
    local z = W.zone
    local m = windower.ffxi.get_mob_by_target('me')
    local goal = W.pts[#W.pts]
    local function done()
        if N.MW == W then W.wait = nil; W.best, W.bt = math.huge, os.clock() end
    end
    if not (M and m and m.x and goal and M.has(z)) then return done() end
    local dx, dy = goal.x - m.x, goal.y - m.y
    local dl = math.sqrt(dx * dx + dy * dy)
    if dl < 1 then return done() end
    local px, py = -dy / dl, dx / dl
    local best = nil
    for _, s in ipairs({1, -1}) do
        local P = {x = mb.x + px * (r + 8) * s, y = mb.y + py * (r + 8) * s}
        local w1 = M.detour(z, {x = m.x, y = m.y, z = tonumber(m.z) or 0}, P, nil, true)
        if N.MW ~= W then return end
        if w1 and #w1 > 0 then
            local e = w1[#w1]
            local w2 = M.detour(z, {x = e.x, y = e.y, z = tonumber(e.z) or tonumber(m.z) or 0}, {x = goal.x, y = goal.y, z = goal.z}, nil, true)
            if N.MW ~= W then return end
            if w2 and #w2 > 0 then
                local all, len, qx, qy = {}, 0, m.x, m.y
                for _, q in ipairs(w1) do all[#all + 1] = q end
                for _, q in ipairs(w2) do all[#all + 1] = q end
                for _, q in ipairs(all) do len = len + math.sqrt((q.x - qx) ^ 2 + (q.y - qy) ^ 2); qx, qy = q.x, q.y end
                if not N.ts_near({mb}, N.ts_way(all, 1, m, len + 5), r) and (not best or len < best.len) then best = {pts = all, len = len} end
            end
        end
    end
    if N.MW ~= W then return end
    if best then
        W.pts, W.i = best.pts, 1
        tell_ctx(W.ctx, string.format('%s: %s (sees / hears through Sneak and Invisible) is on the way -- going round it (%dy).', my_name(), mb.name, math.floor(best.len + 0.5)))
    else
        tell_ctx(W.ctx, string.format('%s: %s (sees / hears through Sneak and Invisible) is on the way -- no way round it, going on.', my_name(), mb.name))
    end
    done()
end
function N.mw_tick(now)
    local W = N.MW
    if not W then return end
    local p = windower.ffxi.get_player()
    local m = windower.ffxi.get_mob_by_target('me')
    if not (p and m and m.x) or zone_id() ~= W.zone then
        if W.running then windower.ffxi.run(false) end
        N.MW = nil
        return
    end
    if W.wait or N.DEFEND or (p.status ~= 0 and p.status ~= 5 and p.status ~= 85) then   -- working out the way / fighting / resting: wait (v8.87: + defending)
        if W.running then windower.ffxi.run(false); W.running = false end
        W.bt = now
        return
    end
    do   -- v7.26: Sneak / Invisible as mobs that would aggro come up (not the one you're after)
        W.stj = W.stj or {}
        local r = N.stealth_jit(W.stj, W.ctx, N.nav_force, N.st_ahead(W.pts, W.i), W.name and {[W.name:lower()] = true} or nil)
        if r == 'stop' then windower.ffxi.run(false); N.MW = nil; return end
        if r == 'wait' then
            if W.running then windower.ffxi.run(false); W.running = false end
            W.best, W.bt = math.huge, now
            return
        end
    end
    -- v8.09 (Mark, 12-28: "I think Glacial Imps are TRUE SIGHT so with the stealth
    -- option, we need to try to avoid those if possible"): a live true-sight /
    -- true-sound mob that would aggro you (T in the mob list, not too weak) within
    -- nav.true_avoid_radius (16y) of the next 45y of the way -> the way goes round
    -- it (a mesh way past a spot off to its side, then on to the goal), once per
    -- mob per walk; no way round: going on (AA fights what aggroes)
    if opt('true_avoid') ~= false and not W.push and now >= (W.ts_next or 0) then
        W.ts_next = now + 1
        local L = N.ts_mobs()
        local sp = N.pf_spare_near(W.pts, W.i, m, 60, 35)   -- v8.96: an NM whose item you hold
        if L or sp then
            local r = tonumber(opt('true_avoid_radius')) or 16
            local mb = L and N.ts_near(L, N.ts_way(W.pts, W.i, m, 45), r)
            if sp then mb, r = sp, 35 end
            W.ts_seen = W.ts_seen or {}
            if mb and not W.ts_seen[mb.id] and math.sqrt((mb.x - m.x) ^ 2 + (mb.y - m.y) ^ 2) > 6 then
                W.ts_seen[mb.id] = true
                W.wait = true
                if W.running then windower.ffxi.run(false); W.running = false end
                coroutine.schedule(function() N.ts_around(W, mb, r) end, 0)
                return
            end
        end
    end
    local what = W.kind == 'nm' and (W.name .. "'s spawn spot") or W.name
    if W.push then   -- v7.08: walking on into the zone line (the zone change ends it)
        if now - W.push > 6 then
            windower.ffxi.run(false)
            N.MW = nil
            return tell_ctx(W.ctx, string.format('%s: at %s, but no zone change -- it may be a door to click.', my_name(), what))
        end
        windower.ffxi.run(W.pdx, W.pdy)
        W.running = true
        return
    end
    -- v7.58: the NPC came into view on another level than the way ends on: a new way
    if W.kind == 'npc' and not W.gz and now - (W.zt or 0) > 1 then
        W.zt = now
        local e = W.pts[#W.pts]
        local z = N.npc_z(W.name, e.x, e.y)
        if z then
            W.gz = z
            if e.z and math.abs(e.z - z) > 3 then
                W.wait = true
                windower.ffxi.run(false)
                W.running = false
                N.mesh_detour({x = e.x, y = e.y, z = z}, 'to ' .. W.name .. ' (his level)', nil, function(w)
                    if N.MW ~= W then return end
                    W.wait = nil
                    W.best, W.bt = math.huge, os.clock()
                    if w and #w > 0 then W.pts, W.i = w, 1 end
                end)
                return
            end
        end
    end
    local stop_at = W.stop_at or (W.kind == 'npc' and 4 or W.kind == 'door' and 1.5 or 3)
    local q = W.pts[W.i]
    while q and math.sqrt((q.x - m.x) ^ 2 + (q.y - m.y) ^ 2) < (W.i == #W.pts and stop_at or 1.5) do
        W.i = W.i + 1; q = W.pts[W.i]; W.best, W.bt = math.huge, now
    end
    if not q then
        if W.kind == 'door' then
            W.push = now
            W.pdx, W.pdy = W.ldx or 1, W.ldy or 0
            -- v7.87 (Mark, 12-28: "took me to King Ronperres tomb, but it can't
            -- navigate out to East Ronfure"): the spot AA walks to is where you
            -- arrive coming in; the zone line is behind the way you face there --
            -- pushed that way (it used to keep the way it was walking: into a wall)
            local bx, by = N.door_back(W.zone, m.x, m.y)
            if bx then W.pdx, W.pdy = bx, by end
            windower.ffxi.run(W.pdx, W.pdy)
            W.running = true
            return
        end
        windower.ffxi.run(false)
        N.MW = nil
        return tell_ctx(W.ctx, string.format('%s: at %s (X %d, Y %d).', my_name(), what, math.floor(m.x + 0.5), math.floor(m.y + 0.5)))
    end
    local d = math.sqrt((q.x - m.x) ^ 2 + (q.y - m.y) ^ 2)
    if d < W.best - 0.5 then W.best, W.bt = d, now end
    if now - W.bt > 3 then
        local last = W.pts[#W.pts]
        local M = N.mesh()
        if not W.re and M and M.has(W.zone) then   -- one new way round from here (in the background)
            W.re, W.wait = true, true
            windower.ffxi.run(false)
            W.running = false
            N.mesh_detour({x = last.x, y = last.y, z = W.gz}, 'stuck', nil, function(w)
                if N.MW ~= W then return end
                W.wait = nil
                W.best, W.bt = math.huge, os.clock()
                if w and #w > 0 then W.pts, W.i = w, 1 end
            end)
            return
        end
        windower.ffxi.run(false)
        N.MW = nil
        return tell_ctx(W.ctx, string.format('%s: stuck %dy from %s -- walk on from here.', my_name(),
            math.floor(math.sqrt((last.x - m.x) ^ 2 + (last.y - m.y) ^ 2) + 0.5), what))
    end
    local ax, ay = aa_path_ahead(W.pts, W.i, m.x, m.y, 2.5)   -- v7.14: round the bends
    W.ldx, W.ldy = ax - m.x, ay - m.y
    windower.ffxi.run(W.ldx, W.ldy)
    W.running = true
end
-- v7.79: a farm route that is one spot (all its own points within 12y): that spot
function N.farm_small(pts)
    if type(pts) ~= 'table' or #pts == 0 then return nil end
    if pts.small_k == #pts then return pts.small or nil end
    local own = {}
    for _, p in ipairs(pts) do if not p.mesh then own[#own + 1] = p end end
    local res = nil
    if #own > 0 then
        res = own[1]
        for a = 1, #own do
            for b = a + 1, #own do
                if math.sqrt((own[a].x - own[b].x) ^ 2 + (own[a].y - own[b].y) ^ 2) > 12 then res = nil; break end
            end
            if not res then break end
        end
    end
    pts.small_k, pts.small = #pts, res or false
    return res
end
function N.nm_wl(F)
    local list = {F.nm.name}
    local ids = {}
    for id in pairs(F.nm.ph) do ids[#ids + 1] = id end
    table.sort(ids)
    for _, id in ipairs(ids) do list[#list + 1] = tostring(id) end
    if aa_whitelist_set then aa_whitelist_set(list); F.wl_set = true; F.wl_list = list end   -- v9.02: kept
    return ids
end
-- v7.67 (Mark, 12-27: "can you validate the data for La Velue? the PH has one
-- spawn location, while the NM has another. We just killed La Velue, can you
-- confirm if it learned that location and added it to the DB?"): it didn't -- only
-- the placeholders' spots were learned. Now every time aa farm <NM> sees the NM
-- itself come up, its spot is kept ("nmpos:<zone>:<name>" in nav_learned, the last
-- 5, shipped; the release adds it to the NM list's spots), and the farm walks to
-- it from then on (a spot 20y+ from the listed ones is added to the farm's route).
function N.nm_pos_note(G, x)
    local k = 'nmpos:' .. tostring(G.zone) .. ':' .. G.name
    local list = {}
    for a, b, c in tostring(N.learned[k] or ''):gmatch('(%-?%d+),(%-?%d+),?(%-?%d*)') do list[#list + 1] = a .. ',' .. b .. ',' .. (c ~= '' and c or '0') end
    list[#list + 1] = string.format('%d,%d,%d', math.floor(x.x + 0.5), math.floor(x.y + 0.5), math.floor((tonumber(x.z) or 0) + 0.5))
    while #list > 5 do table.remove(list, 1) end
    N.learned[k] = table.concat(list, ';')
    pcall(save_learned)
    pcall(N.sync_nav_save)
    local near = false
    for _, s in ipairs(G.spots or {}) do if (s.x - x.x) ^ 2 + (s.y - x.y) ^ 2 < 400 then near = true end end
    dbg(string.format('farm: %s seen at (%.0f, %.0f) -- kept as its spot%s.', G.name, x.x, x.y, near and '' or ' (20y+ from the listed spots: added for the next aa farm)'))
end
function N.nm_pos_spots(e)
    local k = 'nmpos:' .. tostring(e.zone) .. ':' .. e.name
    local sx, sy, n = 0, 0, 0
    for a, b in tostring(N.learned[k] or ''):gmatch('(%-?%d+),(%-?%d+)') do sx, sy, n = sx + tonumber(a), sy + tonumber(b), n + 1 end
    if n == 0 then return end
    local x, y = sx / n, sy / n
    for _, s in ipairs(e.spots) do if (s.x - x) ^ 2 + (s.y - y) ^ 2 < 400 then return end end
    e.spots[#e.spots + 1] = {x = math.floor(x + 0.5), y = math.floor(y + 0.5)}
end
-- v7.68 (Mark, 12-27: "we can add the time to NM spawn to the hearbeat, and of
-- course when the spawn time is up we need to patrol to the NM spawn location,
-- but also still check PH location in case there is more PH spawns before NM
-- spawns"): after the NM is killed AA times its window (nav.farm_nm_window,
-- 3600 s -- or the shortest kill -> seen again AA has timed, "nmwin:<zone>:<name>";
-- the kill time is kept over a restart, "nmkill:..."). The minute line says when
-- it opens. Once it's open, while the placeholder isn't due for a while, the
-- farm walks to the NM's own spot (where farms saw it, else a listed spot away
-- from the placeholders), looks, and goes back to the placeholder's spot in time
-- for it; again every 2 min.
-- v7.72 (Mark, 12-28: "the stat is '1 hour minimum respawn window.' So when we find
-- that stat, we don't want to change to spawn timer to 90 or 120 minutes just
-- because we had a spawn that way... The min is still the min spawn time"): a
-- lottery NM's pop after its window is open comes whenever its placeholder rolls
-- it -- that's chance, not its window. The window is nav.farm_nm_window (3600 s)
-- and a pop timed sooner than that can only lower it (v7.68 took the first pop it
-- timed: La Velue up 98:06 after a kill made it 98 min).
function N.nm_win_len(G)
    local k = 'nmwin:' .. tostring(G.zone) .. ':' .. G.name
    local def = tonumber(opt('farm_nm_window')) or 3600
    local l = tonumber(N.learned[k])
    return (l and l < def) and l or def
end
function N.nm_win_setup(G, e)
    G.kill_t = tonumber(N.learned['nmkill:' .. tostring(G.zone) .. ':' .. G.name])
    -- the NM's own spot: where farms saw it, else a listed spot 40y+ from every placeholder
    local sx, sy, n = 0, 0, 0
    for a, b in tostring(N.learned['nmpos:' .. tostring(G.zone) .. ':' .. G.name] or ''):gmatch('(%-?%d+),(%-?%d+)') do sx, sy, n = sx + tonumber(a), sy + tonumber(b), n + 1 end
    if n > 0 then G.nmspot = {x = sx / n, y = sy / n}; return end
    for _, s in ipairs(e.spots or {}) do
        local far = true
        for _, r in pairs(e.resp or {}) do if r.x and (s.x - r.x) ^ 2 + (s.y - r.y) ^ 2 < 1600 then far = false end end
        if far then G.nmspot = {x = s.x, y = s.y}; return end
    end
end
function N.nm_win_kill(G)
    G.kill_t = os.time()
    N.learned['nmkill:' .. tostring(G.zone) .. ':' .. G.name] = G.kill_t
    pcall(save_learned)
    G.patrol, G.said_open = nil, nil
end
function N.nm_win_seen(G)
    if not G.kill_t then return end
    local dt = os.time() - G.kill_t
    if dt < 300 or dt > 6 * 3600 then return end
    local k = 'nmwin:' .. tostring(G.zone) .. ':' .. G.name
    local old = N.nm_win_len(G)   -- v7.72: only a pop sooner than the window there is lowers it
    if dt < old then
        N.learned[k] = dt
        pcall(save_learned)
        pcall(N.sync_nav_save)
        dbg(string.format('farm: %s up %d:%02d after its last kill -- its window is at most that (kept).', G.name, math.floor(dt / 60), dt % 60))
    else
        dbg(string.format('farm: %s up %d:%02d after its last kill -- its window stays %d min (a later pop is the placeholder\'s luck).', G.name, math.floor(dt / 60), dt % 60, math.floor(old / 60)))
    end
end
function N.nm_win_open(G)
    return not G.kill_t or os.time() >= G.kill_t + N.nm_win_len(G)
end
function N.nm_win_txt(G)
    if not G.kill_t then return '' end
    local left = G.kill_t + N.nm_win_len(G) - os.time()
    if left <= 0 then return string.format('; %s can pop now (window open)', G.name) end
    return string.format('; %s can pop in %d:%02d', G.name, math.floor(left / 60), left % 60)
end
-- the NM's spot to look at now, as a hold (or nil: stay with the placeholder)
-- v7.71 (Mark, 12-28: "spawn time is up for the NM,.. shouldnt the script be roaming
-- over to where the NM is known to pop to go find it?"): v7.68 looked at the NM's
-- spot and went back to stand at the placeholder's -- but a lottery NM pops IN the
-- placeholder's slot, at the placeholder's time, on its own spot (La Velue: the
-- H-8 hill). So with the window open AA now waits AT the NM's spot through the
-- placeholder's time (+20 s): La Velue up -> AA is there; Smilodon up instead -> it
-- stays up, AA goes and kills it after. Window closed: the placeholder's spot as
-- before. An NM whose spot is the placeholder's own (40y) isn't affected.
function N.nm_patrol(F, H, m)
    local G = F.nm
    if not (G and H and H.t and G.nmspot and m and m.x) or not N.nm_win_open(G) then return nil end
    local sp = G.nmspot
    if (sp.x - H.x) ^ 2 + (sp.y - H.y) ^ 2 < 40 ^ 2 then return nil end   -- same place: nothing to choose
    local now = os.clock()
    if now > H.t + 20 then G.patrol = nil; return nil end   -- past its time and no NM: the placeholder is up -- go get it
    local P = G.patrol
    if not (P and P.hold_t == H.t) then
        P = {id = 'nmspot', x = sp.x, y = sp.y, t = H.t, est = H.est, hold_t = H.t, name = G.name .. ' (its own spot, window open)'}
        G.patrol = P
        if F.reply and not G.said_open then
            G.said_open = true
            F.reply(string.format('%s: farm %s -- %s can pop now: waiting on its spot through the placeholder\'s time (it pops in that slot); then the placeholder if it came instead.', my_name(), F.name, G.name))
        end
    end
    P.t = H.t
    return P
end
function N.nm_farm(ctx, words, reply)
    -- v7.29 (Mark, 12-27: "the default is continuous. No 'camp' or 'keep' toggle
    -- should be needed to keep farming"): keeps camping after a kill; "once"
    -- stops at the first kill ("keep" / "camp" still accepted, change nothing)
    local ws, keep = {}, true
    for _, w in ipairs(words) do
        local lw = tostring(w):lower()
        if lw == 'once' then keep = false
        elseif lw ~= 'keep' and lw ~= 'camp' then ws[#ws + 1] = tostring(w) end
    end
    local q = table.concat(ws, ' '):lower():gsub('^%s+', ''):gsub('%s+$', '')
    if q == '' then return false end
    local exact, hits = {}, {}
    for _, e in ipairs(N.nm_all()) do
        local ln = e.name:lower()
        if ln == q then exact[#exact + 1] = e elseif ln:find(q, 1, true) then hits[#hits + 1] = e end
    end
    local list = #exact > 0 and exact or hits
    if #list == 0 then return false end
    if #list > 1 and #exact == 0 then
        local names = {}
        for i = 1, math.min(8, #list) do names[#names + 1] = list[i].name .. ' (' .. zname(list[i].zone) .. ')' end
        reply(string.format('%s: %d NMs match "%s": %s%s -- aa farm <full name>.', my_name(), #list, q, table.concat(names, ', '), #list > 8 and ' ...' or ''))
        return true
    end
    local e = list[1]
    if N.RF.on then reply(my_name() .. ': farm ' .. N.RF.name .. ' is already running (aa farm stop).'); return true end
    pcall(N.nm_pos_spots, e)   -- v7.67: + where farms saw the NM itself
    local pts = {}
    for _, s in ipairs(e.spots) do pts[#pts + 1] = string.format('%d,%d', s.x, s.y) end
    if #e.spots == 1 then pts[2] = string.format('%d,%d', e.spots[1].x + 4, e.spots[1].y) end
    local vname = 'nm:' .. e.name
    N.RT_VIRT[vname] = {by = 'aa_nms', legs = {{zone = e.zone, pts = table.concat(pts, ';')}}}
    local ph = {}
    for id in tostring(e.ph or ''):gmatch('%d+') do ph[tonumber(id)] = 'list' end
    local lk = 'nmph:' .. e.zone .. ':' .. e.name
    if opt('farm_learn_ph') == true then   -- v7.37: only the NM list's placeholders
        for id in tostring(N.learned[lk] or ''):gmatch('%d+') do ph[tonumber(id)] = 'learned' end
    end
    N.rf_start(ctx, vname, {vname}, reply)
    local F = N.RF
    if not (F and F.on and F.name == vname) then return true end
    F.nm = {name = e.name, zone = e.zone, spots = e.spots, ph = ph, keep = keep, seen = {}, dead = {}, cand = {}, lkey = lk}
    pcall(N.nm_win_setup, F.nm, e)   -- v7.68: its window, its own spot
    local ids = N.nm_wl(F)
    reply(string.format('%s: camping %s in %s -- %d spawn spot%s; AA kills it and its placeholders (%s). %s',
        my_name(), e.name, zname(e.zone), #e.spots, #e.spots == 1 and '' or 's', #ids > 0 and table.concat(ids, ', ') or 'none listed yet',
        keep and 'Keeps camping after every kill (aa farm stop ends it; add "once" to stop at the first kill).' or 'Stops when it is dead (once).'))
    if #exact > 1 then reply(string.format('%s: %s is in %d zones -- took %s.', my_name(), e.name, #exact, zname(e.zone))) end
    return true
end
function N.nm_tick(F, m)
    local G = F.nm
    if zone_id() ~= G.zone then return false end
    local now = os.clock()
    local ln = G.name:lower()
    for _, x in pairs(windower.ffxi.get_mob_array() or {}) do
        if x.spawn_type == 16 and x.id and x.x then
            if tostring(x.name):lower() == ln then
                -- v8.45 (Mark, 12-29: "it appeared to think that Minhocao is up, went to the spot,
                -- and then just stood there"): a mob that isn't there any more stays in the list
                -- with its HP -- up only when it can be targeted
                if (x.hpp or 0) > 0 and x.valid_target ~= false then
                    if not G.seen[x.id] or G.dead[x.id] then   -- v7.29: up again after a kill too
                        G.seen[x.id], G.dead[x.id] = true, nil
                        if F.reply then F.reply(string.format('%s: %s is up! (%dy away)', my_name(), G.name,
                            math.floor(math.sqrt((x.x - m.x) ^ 2 + (x.y - m.y) ^ 2) + 0.5))) end
                        pcall(N.nm_pos_note, G, x)   -- v7.67: where the NM itself was seen
                        pcall(N.nm_win_seen, G)   -- v7.68: up again: how long after the last kill
                    end
                elseif G.seen[x.id] and not G.dead[x.id] then
                    G.dead[x.id] = true
                    G.kills = (G.kills or 0) + 1
                    pcall(N.nm_win_kill, G)   -- v7.68: its window starts
                    if F.reply then F.reply(string.format('%s: %s is dead%s.', my_name(), G.name, G.keep and
                        string.format(' (kill %d) -- still camping for the next one', G.kills) or '')) end
                    -- v7.46: the NM took the placeholder's slot -- its death starts the slot's
                    -- respawn (Strongman 18:12 east -> 18:26 west, 14:03 later, logs 12-27)
                    if F.rs then F.rs.nm_died = now end
                    -- v7.67 (Mark, 12-27: "PH and NM ... their timers for each would reset if
                    -- either is killed"): the NM held the placeholder's slot -- every placeholder
                    -- that isn't up respawns from this kill (La Velue: Smilodon 5:08 after it)
                    if F.rs then
                        for id, w in pairs(F.rs.watch or {}) do
                            if not (w.up and F.rs.died[id] == nil) then
                                F.rs.died[id], F.rs.est[id], w.at_t = now, nil, nil
                                pcall(N.rs_mark, id, false)
                            end
                        end
                        F.hold = nil
                    end
                    if not G.keep then return true end
                end
            elseif (x.hpp or 0) > 0 and not G.ph[x.id] then
                for k, s in ipairs(G.spots) do
                    if (x.x - s.x) ^ 2 + (x.y - s.y) ^ 2 <= 25 then
                        local c = G.cand[x.id]
                        -- v7.37 (Mark, 12-27: "'adds' or additional mobs in the fights are
                        -- getting added the placeholders ... we don't want that. We do want
                        -- to kill them if they aggro the player, but we don't want to add
                        -- any additional mobs to the farming plan"): off unless
                        -- nav.farm_learn_ph = true -- the plan is the NM list's placeholders
                        if opt('farm_learn_ph') ~= true then
                            if not G.told_cand then G.told_cand = {} end
                            if not G.told_cand[x.id] then
                                G.told_cand[x.id] = true
                                dbg(string.format('farm: %s %d is on %s\'s spawn spot %d -- not a listed placeholder, not added (nav.farm_learn_ph).',
                                    tostring(x.name), x.id, G.name, k))
                            end
                            break
                        end
                        if c and (x.x - c.x) ^ 2 + (x.y - c.y) ^ 2 <= 1 then
                            if now - c.t >= 5 then
                                G.ph[x.id], G.cand[x.id] = 'learned', nil
                                local listed = {}
                                for id, how in pairs(G.ph) do if how == 'list' then listed[#listed + 1] = id end end
                                table.sort(listed)
                                N.nm_wl(F)
                                F.rs = nil   -- v7.11: watch it too
                                pcall(N.nms_write, x.id, nil, nil, nil, nil, G.name, G.zone)   -- v7.21: into the NM list
                                pcall(N.sync_nav_save)   -- v7.25
                                local ids = {}
                                for id, how in pairs(G.ph) do if how == 'learned' then ids[#ids + 1] = id end end
                                table.sort(ids)
                                N.learned[G.lkey] = table.concat(ids, ',')
                                pcall(save_learned)
                                if F.reply then F.reply(string.format("%s: %s %d stands on %s's spawn spot %d -- taken as a placeholder and added (the list had %s).",
                                    my_name(), tostring(x.name), x.id, G.name, k, #listed > 0 and table.concat(listed, ', ') or 'none')) end
                            end
                        else
                            G.cand[x.id] = {x = x.x, y = x.y, t = now}
                        end
                        break
                    end
                end
            end
        end
    end
    return false
end
function N.nm_matches(hit, max)
    local out = {}
    for _, line in ipairs(N.nm_list()) do
        local name, z, spots, ph = tostring(line):match('^([^\t]+)\t(%d+)\t([^\t]*)\t?(.*)$')
        if name and hit(name) and res.zones[tonumber(z)] then
            local x, y = spots:match('^(%-?%d+),(%-?%d+)')
            if x then
                local _, semis = spots:gsub(';', '')
                out[#out + 1] = {name = name, zone = tonumber(z), x = tonumber(x), y = tonumber(y), spots = semis + 1, ph = ph}
                if #out >= max then break end
            end
        end
    end
    return out
end
-- v7.10 (Mark, 12-27: "don't forget that in order to engage, you need
-- trusts... they should be pulled as soon as you are in final zone, or before
-- walking through a zone with mobs & with ability to call trusts.. before
-- navigating in that zone to the enemy/mobs"): stand, "aa trusts", wait until
-- they're out (45 s at most, a fight ends the wait). Nothing in towns / where
-- Trusts aren't allowed (aa_trusts_short = 0 there). Runs in a coroutine.
-- v7.90 (Mark, 12-28: "for aa farm, don't pull trusts if you are not going by
-- mobs to the zone, and are zoning next"): true while a trip is under way to
-- another zone -- AutoAttack's own Trust calling waits (aa_nav_travelling)
function aa_nav_travelling()
    if AA_TRUST_FORCE and os.clock() < AA_TRUST_FORCE then return false end   -- v8.00: Trusts asked for now
    if AA_TRUST_HOLD and os.clock() < AA_TRUST_HOLD then return true end
    if N.cur or N.pending or N.armed then return true end
    if N.MW and N.MW.kind == 'door' then return true end
    -- v8.04: a trip left behind (no aa stop, no arrival) can't keep Trusts away for good
    if N.goal and N.goal.to and zone_id() ~= N.goal.to and os.clock() - (N.goal.t or 0) < 900 then return true end
    if N.RT and N.RT.resume and os.clock() - (N.RT.resume.t or 0) < 900 then return true end
    if N.VW and N.VW.going then return true end
    return false
end
function N.trust_gate(ctx)
    if opt('trusts_first') == false or not aa_trusts_short then return end
    local short = aa_trusts_short()
    if short <= 0 then return end
    windower.ffxi.run(false)
    tell_ctx(ctx, string.format('%s: calling Trusts first (%d to call) -- then on to it.', my_name(), short))
    AA_TRUST_HOLD = nil
    AA_TRUST_FORCE = os.clock() + 45   -- v8.00: the travel hold (v7.90) doesn't stop these
    send('aa trusts')
    local t0 = os.clock()
    coroutine.sleep(2)
    while os.clock() - t0 < 45 do
        local p = windower.ffxi.get_player()
        if not p or p.status == 1 or aa_trusts_short() <= 0 then break end
        coroutine.sleep(1)
    end
end
-- ===========================================================================
-- v7.11 (Mark, 12-27: "also make note and use of the respawn time for enemies
-- being farmed.. no need to run around when the new Placeholder/NM has not
-- spawned. If there is a 14 m spawn time, can wait 14m for the timer and then
-- move to across the needed paths to find the mobs/NM" / "also give a
-- heartbeat update every minute so we can see that its waiting"):
-- the farm watches the mobs it farms by ID (aa farm <NM>: the placeholders;
-- aa farm <route>: the IDs in mob_whitelist) that have a respawn time (the
-- server data in aa_nms.lua, or learned: death -> seen again, "resp:<id>" in
-- nav_learned, ships with AA). A death is noted when AA sees it at 0% HP, or
-- when you are within 30y of its spot and it isn't there (then it respawns
-- within its time). Once every one of them is dead, the farm goes to the
-- spot of the next one to respawn and waits there -- a line every minute --
-- until it shows (90 s past its time at most); AA pulls it there.
-- ===========================================================================
function N.rs_setup(F)
    if not F.sync_loaded then F.sync_loaded = true; pcall(N.sync_nav_load) end   -- v7.25: the other PCs' timed pops
    local ids = {}
    if F.nm then for id in pairs(F.nm.ph) do ids[id] = true end
    elseif F.mobf then   -- v7.23: aa farm <mob>: its IDs, its respawn (by name)
        local R = {watch = {}, died = {}, est = {}}
        local need = N.rs_need()
        for id in pairs(F.mobf.ids or {}) do
            R.watch[id] = {s = F.mobf.resp, n = F.mobf.timed or 0, conf = F.mobf.resp ~= nil and (F.mobf.timed or 0) >= need, name = F.mobf.name}
        end
        return R
    elseif not F.wl_set then
        for _, n in ipairs((aa_mob_whitelist and aa_mob_whitelist()) or {}) do
            local v = tonumber(n)
            if v and v >= 0x1000000 then ids[v] = true end
        end
    end
    if not next(ids) then return {watch = {}, died = {}, est = {}} end
    local idx = {}
    for _, e in ipairs(N.nm_all()) do
        for id, r in pairs(e.resp or {}) do if ids[id] then idx[id] = r end end
    end
    local R = {watch = {}, died = {}, est = {}}
    for id in pairs(ids) do
        local r = idx[id] or {}
        local ls = tonumber(N.learned['resp:' .. id])
        -- v7.13: conf = seen respawn here (learned); the server data's time alone isn't trusted
        -- v7.20: conf = farm_timed (3) timed pops
        local n = tonumber(N.learned['respn:' .. id]) or (ls and 1 or 0)
        -- v7.21: the NM list carries timed pops too (written by farms here and at release)
        if (r.n or 0) > n then n, ls = r.n, (ls and math.min(ls, r.s or ls)) or r.s end
        R.watch[id] = {s = ls or ((r.s or 0) > 0 and r.s or nil), n = n, conf = ls ~= nil and n >= N.rs_need(),
                       x = (r.x and r.y and not (r.x == 0 and r.y == 0)) and r.x or nil,   -- v7.82: x and y together
                       y = (r.x and r.y and not (r.x == 0 and r.y == 0)) and r.y or nil}
        if not R.watch[id].x then   -- v7.32: where a farm saw it (resppos:) when the NM list has no spot
            local xy = {}
            for v in tostring(N.learned['resppos:' .. id] or ''):gmatch('%-?%d+') do xy[#xy + 1] = tonumber(v) end
            if #xy >= 2 then R.watch[id].x, R.watch[id].y = xy[1], xy[2] else R.watch[id].x, R.watch[id].y = nil, nil end
        end
    end
    return R
end
local function mmss(s) s = math.max(0, math.floor(s + 0.5)); return string.format('%d:%02d', math.floor(s / 60), s % 60) end
-- v7.13 (Mark, 12-27: "my character says its still waiting for respawn, but
-- one bugbear already respawned about 5m left the timer, and shadow is still
-- sitting there waiting at one of the spawn points instead of looking.
-- Probably need shadow to be mesh naving back and forth on new mob farmings to
-- validate and confirm spawn times. Once they are confirmed and known, then
-- waiting for spawn would be advised"): the farm only waits when every mob it
-- watches has a CONFIRMED respawn time -- seen here: died at 0% HP, and seen
-- appearing while you were within 40y of its spot (so the first sighting is
-- when it spawned). The server data's time (Bugbear Bondman 14 min; it was
-- 8:34 here) and "wasn't there when I passed" deaths only keep it patrolling.
-- Each confirmed time is the shortest seen (respawns vary a little).
-- v7.16 (Mark, 12-27: "as 'farm xxxxx' is learning spawn times, please notate
-- in the notes to the character"): what the farm learns about respawns is
-- told (and logged): deaths being timed, times confirmed or not, and how many
-- of the farmed mobs have a confirmed time.
-- v7.20 (Mark, 12-27: "after 3-4 passes on the mobs/nm pops, we should have the
-- timing down / validated, then we can wait at one spawn point until pop. The
-- messaging to the player on timing / testing respawn should include the plan,
-- and how many more pops until script is satisfied, and validated, and then
-- will start waiting for pop instead of traveling back and forth looking for
-- pops"): a respawn time counts once nav.farm_timed (3) pops of that mob were
-- timed (died at 0% HP, seen spawning at its spot); the shortest is used.
-- v7.21 (Mark, 12-27: "once respawn data is confirmed/validated, or as it is
-- getting more accurate, writes need to happen to the mob/nm DB"): every timed
-- pop and every learned placeholder is written into aa_nms.lua right away --
-- the placeholder's respawn time (shortest seen), where it spawns and how many
-- pops were timed ("id:secs:x:y:pops") -- and also kept in nav_learned, which
-- the release merges into the shipped aa_nms.lua (so an aa update loses nothing).
function N.nms_write(id, secs, n, x, y, nm_name, zone, res, valid)
    local path = windower.addon_path .. 'aa_nms.lua'
    local fh = io.open(path, 'rb')
    if not fh then return end
    local s = fh:read('*a')
    fh:close()
    local idk, hits = tostring(id), 0
    s = s:gsub('\n"([^\n]*)",', function(body)
        local f = {}
        for part in (body .. '\t'):gmatch('([^\t]*)\t') do f[#f + 1] = part end
        while #f < 5 do f[#f + 1] = '' end
        local nm = (f[1]:gsub('\\"', '"'))
        local mine = nm_name and nm == nm_name and tonumber(f[2]) == zone
        local inph = (',' .. f[4] .. ','):find(',' .. idk .. ',', 1, true)
        local inrs = (',' .. f[5]):find(',' .. idk .. ':', 1, true)
        if not (mine or inph or inrs) then return nil end
        if not inph then f[4] = (f[4] ~= '' and (f[4] .. ',') or '') .. idk end
        if secs then
            local ents, found = {}, false
            for e in f[5]:gmatch('[^,]+') do
                if e:match('^(%d+):') == idk then
                    local p = {}
                    for v in e:gmatch('[^:]+') do p[#p + 1] = v end
                    -- v7.27: the resource time is kept apart (field 6); an entry
                    -- never learned (4 fields) has it as its time
                    local r0 = p[6] or (#p <= 4 and p[2]) or tostring(math.floor(tonumber(res) or 0))
                    e = string.format('%s:%d:%s:%s:%d:%s:%s', idk, secs, x and tostring(math.floor(x + 0.5)) or (p[3] or '0'),
                        y and tostring(math.floor(y + 0.5)) or (p[4] or '0'), n or 1, r0, valid and 'v' or '')
                    found = true
                end
                ents[#ents + 1] = e
            end
            if not found then
                ents[#ents + 1] = string.format('%s:%d:%d:%d:%d:%d:%s', idk, secs, math.floor((x or 0) + 0.5), math.floor((y or 0) + 0.5), n or 1,
                    math.floor(tonumber(res) or 0), valid and 'v' or '')
            end
            f[5] = table.concat(ents, ',')
        end
        hits = hits + 1
        return '\n"' .. table.concat(f, '\t', 1, 5) .. '",'
    end)
    if hits == 0 then return end
    local out = io.open(path, 'wb')
    if not out then return end
    out:write(s)
    out:close()
    dbg(string.format('farm: NM list updated -- %d%s (%d line%s).', id, secs and string.format(' respawn %d s, %d timed', secs, n or 1) or ' placeholder',
        hits, hits == 1 and '' or 's'))
end
-- v7.34 (Mark, 12-27: "when I restarted autoattack, it didn't remember the
-- kill times from the previous run ... it doesn't assume the mobs are down or
-- up, but tracks based on last known kill, and then if the time is up from
-- that time, it starts looking for the mobs"): every death the farm notes
-- (seen dying, or its spot found empty) is kept with the real time in
-- data/rs_<char>.lua; a farm starting again takes them back (up to 6 h old).
-- Not due yet: down, AA waits. Due / past: AA goes to look. Seen alive: dropped.
function N.rs_file() return windower.addon_path .. 'data/rs_' .. my_name() .. '.lua' end
function N.rs_saved()
    if N.RSS and N.RSS_who == my_name() then return N.RSS end
    local c = loadfile(N.rs_file())
    local ok, t = false, nil
    if c then setfenv(c, {}); ok, t = pcall(c) end
    N.RSS, N.RSS_who = (ok and type(t) == 'table') and t or {}, my_name()
    return N.RSS
end
-- est: nil = alive / look again (forget it), true / false = died (not seen / seen)
function N.rs_mark(id, est, ago)
    local S = N.rs_saved()
    if est == nil then
        if not S[id] then return end
        S[id] = nil
    else
        S[id] = {t = os.time() - math.floor(ago or 0), e = est and 1 or 0, z = zone_id()}
    end
    local now, out = os.time(), {'-- AutoAttack: when the farm last saw these mobs die (aa farm remembers them over a restart)', 'return {'}
    for k, v in pairs(S) do
        if now - (v.t or 0) > 6 * 3600 then S[k] = nil
        else out[#out + 1] = string.format('    [%d] = {t = %d, e = %d, z = %d},', k, v.t, v.e or 0, v.z or 0) end
    end
    out[#out + 1] = '}\n'
    local fh = io.open(N.rs_file(), 'w')
    if fh then fh:write(table.concat(out, '\n')); fh:close() end
end
function N.rs_restore(F, R)
    local S = N.rs_saved()
    local nowt, c, n, parts = os.time(), os.clock(), 0, {}
    for id in pairs(R.watch) do
        local v = S[id]
        if v and (v.z or 0) == zone_id() and nowt - v.t < 6 * 3600 then
            R.died[id] = c - (nowt - v.t)
            R.est[id] = (v.e == 1) or nil
            n = n + 1
            parts[#parts + 1] = string.format('%d died %s ago%s', id, N.ms(nowt - v.t), v.e == 1 and ' (at the latest)' or '')
        end
    end
    if n > 0 then
        table.sort(parts)
        N.rs_note(F, string.format('remembered from before the restart: %s. Those not due yet are left down; due ones AA goes to look for.',
            table.concat(parts, ', ')))
    end
end
function N.rs_need() return math.max(1, tonumber(opt('farm_timed')) or 3) end
-- v7.27: by mob name (the placeholders of one NM share a respawn)
function N.rs_count(R)
    local need, left, parts, byn, order = N.rs_need(), 0, {}, {}, {}
    local ids = {}
    for id in pairs(R.watch) do ids[#ids + 1] = id end
    table.sort(ids)
    for _, id in ipairs(ids) do
        local w = R.watch[id]
        local k = w.name or tostring(id)
        if not byn[k] then byn[k] = {n = 0}; order[#order + 1] = k end
        if (w.n or 0) >= byn[k].n then byn[k].n, byn[k].s = w.n or 0, w.s end
    end
    for _, k in ipairs(order) do
        local b = byn[k]
        local n = math.min(b.n, need)
        left = left + (need - n)
        parts[#parts + 1] = string.format('%s %d/%d%s', k, n, need, b.s and (' (' .. N.ms(b.s) .. ')') or '')
    end
    if left == 0 then
        return 'respawn times: ' .. table.concat(parts, ', ') .. ' -- validated: from now on AA waits at the spawn that pops next'
    end
    return string.format('respawn times: %s -- %d more validation%s needed (every kill seen back again counts); until then AA keeps patrolling the spawn spots, then it waits at the spawn that pops next',
        table.concat(parts, ', '), left, left == 1 and '' or 's')
end
function N.rs_note(F, text)
    dbg('farm: ' .. text)
    if F.reply then F.reply(string.format('%s: farm %s -- %s', my_name(), tostring(F.name), text)) end
end
-- a watched mob's name is known: its time from the name's record
function N.rs_fill(R, w)
    if not w.name then return end
    local Z = N.ml_zone()
    local rec = N.rsp_rec(Z, w.name, R.watch)
    w.rec_t = os.clock()
    if rec.s then w.s, w.n, w.conf = rec.s, rec.n, rec.v end
    return rec
end
function N.rs_tick(F, m)
    if not F.rs then F.rs = N.rs_setup(F); pcall(N.rs_restore, F, F.rs) end   -- v7.34: kill times from before a restart
    local R = F.rs
    if not next(R.watch) then return end
    local now = os.clock()
    local seen = {}
    R.alive_n = 0   -- v7.38: how many of them are up right now
    -- v7.32: every watched one takes its name's respawn record, also before it's
    -- seen; one not seen yet takes the name the others share (an NM's placeholders)
    if now >= (R.fill_t or 0) then
        R.fill_t = now + 10
        local one, many = nil, false
        for _, w in pairs(R.watch) do if w.name then if one and one ~= w.name then many = true end; one = one or w.name end end
        for _, w in pairs(R.watch) do
            if not w.name and one and not many then w.name = one end
            if w.name and now - (w.rec_t or 0) > 30 then N.rs_fill(R, w) end
        end
    end
    for _, x in pairs(windower.ffxi.get_mob_array() or {}) do
        local w = x.id and R.watch[x.id]
        -- v7.37 (Mark, 12-27: "The only time we should be added to the Farm Plan /
        -- DB information, is if in our running around the mob or NM is spotted
        -- under a new ID"): aa farm <mob> -- that mob under an ID not watched yet
        if not w and x.id and x.x and F.mobf and x.spawn_type == 16 and tostring(x.name) == F.mobf.name then
            w = {name = x.name, s = F.mobf.resp, n = F.mobf.timed or 0}
            R.watch[x.id] = w
            N.rs_fill(R, w)
            N.rs_note(F, string.format('%s seen under a new ID (%d) -- added to the farm and its mob data.', tostring(x.name), x.id))
        end
        if w and x.x then
            seen[x.id] = true
            if not w.name or now - (w.rec_t or 0) > 30 then w.name = x.name; N.rs_fill(R, w) end
            if (x.hpp or 0) > 0 then
                local d = R.died[x.id]
                if d and not R.est[x.id] and now - d > 30 then
                    local dt = now - d
                    local exact = now - (w.watch_t or 0) <= 4   -- watched its spot: this is when it spawned
                    local Z = N.ml_zone()
                    local rec = N.rsp_add(Z, x.name, x.id, dt, exact)
                    -- every watched one of this name takes it
                    for _, ww in pairs(R.watch) do
                        if ww.name == x.name and rec.s then ww.s, ww.n, ww.conf = rec.s, rec.n, rec.v end
                    end
                    if rec.s then
                        N.learned['resp:' .. x.id] = rec.s
                        N.learned['respn:' .. x.id] = rec.n
                        N.learned['resppos:' .. x.id] = string.format('%d,%d', math.floor(x.x + 0.5), math.floor(x.y + 0.5))
                        pcall(save_learned)
                        pcall(N.nms_write, x.id, rec.s, rec.n, x.x, x.y, F.nm and F.nm.name, F.nm and F.nm.zone, rec.res, rec.v)
                        pcall(N.sync_nav_save)
                    end
                    pcall(N.ml_save)
                    N.rs_note(F, string.format('%s %d is back %s after it died (%s). %s: %s. %s.',
                        tostring(x.name), x.id, N.ms(dt), exact and 'seen spawning' or ('spawned out of sight -- counts as ' .. N.ms(dt) .. ' or less'),
                        tostring(x.name), N.rsp_text(rec), N.rs_count(R)))
                end
                if R.died[x.id] then pcall(N.rs_mark, x.id, nil) end   -- v7.34: up again: forget it
                R.died[x.id], R.est[x.id] = nil, nil
                w.x, w.y, w.alive_t = x.x, x.y, now
                w.up = now   -- v7.40: up until seen dead
                R.alive_n = (R.alive_n or 0) + 1   -- v7.38
            elseif not R.died[x.id] or R.est[x.id] then
                -- v7.27: a death is timed only when it was alive a moment ago (a
                -- dead one still in the list after a reload isn't "died now")
                if w.alive_t and now - w.alive_t < 10 then
                    R.died[x.id], R.est[x.id] = now, nil
                    pcall(N.rs_mark, x.id, false)   -- v7.34
                    N.rs_note(F, string.format('%s %d died -- %s.', tostring(x.name), x.id,
                        w.conf and string.format('respawns in about %s (validated)', N.ms(w.s or 0))
                        or string.format('timing it: %s; AA keeps patrolling -- seeing it back (or spawning) counts', w.s and ('so far ' .. N.ms(w.s) .. ', ' .. math.min(w.n or 0, N.rs_need()) .. ' of ' .. N.rs_need() .. ' validations') or 'not timed yet')))
                    w.alive_t = nil
                elseif not R.died[x.id] then
                    R.died[x.id], R.est[x.id] = now, true   -- dead, time unknown
                    pcall(N.rs_mark, x.id, true)   -- v7.34
                end
            end
        end
    end
    for id, w in pairs(R.watch) do
        if not seen[id] and w.x and (w.x - m.x) ^ 2 + (w.y - m.y) ^ 2 < 1600 then
            w.watch_t = now   -- its spot is in sight and it isn't there
            if not R.died[id] then R.died[id], R.est[id] = now, true; pcall(N.rs_mark, id, true) end   -- dead, time unknown (v7.34: kept)
        end
    end
    -- wait only when every one is dead with a validated time
    -- v7.32 (Mark, 12-27: "once the spawn timers have been verified, that we
    -- can let the player stand at one of the spawn points for the repop timer"):
    -- a death AA didn't see (its spot empty when you came by) counts too -- it
    -- died before that, so it's back by then + the respawn at the latest
    -- v7.36 (Mark, 12-27: "we just want the most efficient waiting pattern to
    -- catch the mob when it pops, or closest to that"):
    --   * the spot to go to is the one AA can be at soonest after its pop --
    --     the later of its time and when you'd get there (the walk counted),
    --     nearer first when close -- and AA sets off for it right away;
    --   * a pop due while AA is busy elsewhere stays "down, due": it is only
    --     given up once you have stood at its spot a minute past its time (or
    --     10 min past) -- not 90 s after its time wherever you were
    for id, w in pairs(R.watch) do
        local d = R.died[id]
        if d and w.s and w.s > 0 and now >= d + w.s and w.x then
            if (w.x - m.x) ^ 2 + (w.y - m.y) ^ 2 < 144 then w.at_t = w.at_t or now end
            if (w.at_t and now - w.at_t >= 60) or now >= d + w.s + 600 then
                R.died[id], R.est[id], w.at_t = nil, nil, nil   -- not there: look for it
                pcall(N.rs_mark, id, nil)
            end
        elseif not d then w.at_t = nil end
    end
    -- v7.38 (Mark, 12-27: "is shadow stuck.. it keeps saying 0.00 ... but is still
    -- there"): Bugbear Strongman's two placeholders are one placeholder that
    -- pops at the west OR the east spot (never both), 14:03 after the last
    -- placeholder kill -- AA stood at the spot of the one that didn't pop. Now,
    -- for an NM whose placeholders are never up together: after a placeholder
    -- kill, wait where every placeholder spot is in sight (45y), and go to
    -- whichever pops. Two up at once (independent placeholders): as before.
    if (R.alive_n or 0) >= 2 then R.multi = true end
    if F.nm and opt('farm_ph_slot') ~= false and not R.multi then
        local last, s, alive = nil, nil, false
        for id, w in pairs(R.watch) do
            -- v7.40: seen up (and not seen dead since, 10 min at most): go get it,
            -- don't walk back to the waiting point when it drops out of sight
            if w.up and R.died[id] == nil and now - w.up < 600 then alive = true end
            local d = R.died[id]
            if d and not R.est[id] and (not last or d > last) then last = d end
            if w.conf and w.s and w.s > 0 then s = w.s end
        end
        if R.nm_died and (not last or R.nm_died > last) then last = R.nm_died end   -- v7.46
        if not alive and last and s and now < last + s + 150 then
            local cx, cy, n = 0, 0, 0
            for _, w in pairs(R.watch) do if w.x then cx, cy, n = cx + w.x, cy + w.y, n + 1 end end
            if n >= 2 then
                cx, cy = cx / n, cy / n
                local far = 0
                for _, w in pairs(R.watch) do if w.x then far = math.max(far, math.sqrt((w.x - cx) ^ 2 + (w.y - cy) ^ 2)) end end
                if far <= 45 then
                    local nt0 = last + s
                    if not (F.hold and F.hold.id == 'slot') then
                        F.hold = {id = 'slot', x = cx, y = cy}
                        F.hold_said = 0
                        N.rs_note(F, string.format('the placeholder pops at either spawn spot %s -- waiting between them (both in sight, %.0fy at most) and going to whichever it is.',
                            nt0 > now and ('in ' .. N.ms(nt0 - now)) or 'any moment now', far))
                    end
                    F.hold.t, F.hold.est, F.hold.name = nt0, nil, 'the placeholder (either spot)'
                    return
                end
            end
        end
        if F.hold and F.hold.id == 'slot' then F.hold = nil; F.hold_done = true end
    end
    local nt, nid, wait_ok, best = nil, nil, true, nil
    for id, w in pairs(R.watch) do
        local d = R.died[id]
        if not (w.conf and w.s and w.s > 0 and d) then wait_ok = false; break end
        local tt = d + w.s
        local trav = w.x and math.sqrt((w.x - m.x) ^ 2 + (w.y - m.y) ^ 2) * 1.3 / 5 or 0   -- the walk there (s)
        local sc = math.max(tt, now + trav) + trav * 0.25
        if not best or sc < best then best, nt, nid = sc, tt, id end
    end
    if wait_ok and nid and not (F.hold and F.hold.id == nid) then
        local w = R.watch[nid]
        N.rs_note(F, string.format('all %d placeholders / targets are dead and the respawn is validated -- waiting at %s\'s spawn spot; it is back %s %s.',
            (function() local c = 0; for _ in pairs(R.watch) do c = c + 1 end; return c end)(), tostring(w.name or nid),
            R.est[nid] and 'within' or (nt <= now and 'up already --' or 'in'), nt <= now and 'going now' or N.ms(nt - now)))
    end
    if wait_ok and nid and R.watch[nid].x then
        local w = R.watch[nid]
        if not (F.hold and F.hold.id == nid) then
            F.hold = {id = nid, x = w.x, y = w.y}
            F.hold_said = 0
        end
        F.hold.t, F.hold.est, F.hold.name = nt, R.est[nid], w.name or 'its placeholder'
    else
        if F.hold then F.hold = nil; F.hold_done = true end
    end
end
-- ===========================================================================
-- v7.27 (Mark, 12-27: "The LUA should not have to SEE the mob spawn to
-- perfectly validate the time. If we have a kill time, and a spotted again
-- time, that is close enough for another validation ... note in the database
-- the original spawn time from resources, vs the farmed/seen spawn times, and
-- then also if we have seen/farmed a validation of the spawn times... we just
-- need to get to the validation quicker"):
--   * every "killed -> seen again" is a sample: the respawn is that long OR
--     SHORTER (seen spawning: exactly that). The respawn is the shortest sample.
--   * a sample within 20% (1 min at least) of the shortest backs it up; so does
--     the resource time (the server data) when it agrees. nav.farm_timed (3)
--     of them = validated.
--   * pooled by mob name -- the placeholders of one NM are one mob (Bugbear
--     Bondman x4 times one respawn), and every farm / mob learning adds to it.
--   * kept per name in the mob data: samples ("485e,490,520" -- e = seen
--     spawning), shortest, validations, validated; the shipped lists keep the
--     resource time apart (aa_mobs.lua: field 4 = resource, 9 = samples, 10 =
--     "v"; aa_nms.lua: id:respawn:x:y:validations:resource:v).
-- ===========================================================================
function N.ms(s) s = math.max(0, math.floor((tonumber(s) or 0) + 0.5)); return string.format('%d:%02d', math.floor(s / 60), s % 60) end
function N.rsp_parse(s)
    local L = {}
    for v, e in tostring(s or ''):gmatch('(%d+)(e?)') do L[#L + 1] = {v = tonumber(v), e = e == 'e'} end
    return L
end
function N.rsp_str(L)
    local t = {}
    for _, q in ipairs(L) do t[#t + 1] = q.v .. (q.e and 'e' or '') end
    return table.concat(t, ',')
end
-- the same sample from two places (this PC's file and the shipped / other PCs'
-- list) counts once: per value, the most either has
function N.rsp_union(A, B)
    local ca, cb, keys = {}, {}, {}
    for _, q in ipairs(A or {}) do local k = q.v .. (q.e and 'e' or ''); ca[k] = (ca[k] or 0) + 1; keys[k] = q end
    for _, q in ipairs(B or {}) do local k = q.v .. (q.e and 'e' or ''); cb[k] = (cb[k] or 0) + 1; keys[k] = q end
    local L = {}
    for k, q in pairs(keys) do for _ = 1, math.max(ca[k] or 0, cb[k] or 0) do L[#L + 1] = {v = q.v, e = q.e} end end
    table.sort(L, function(a, b) return a.v < b.v end)
    while #L > 12 do table.remove(L) end
    return L
end
function N.rsp_tol(s) return math.max(60, math.floor(s * 0.2 + 0.5)) end
-- shortest, validations, validated, resource agrees (true / false / nil)
function N.rsp_eval(L, res)
    local s
    for _, q in ipairs(L or {}) do if not s or q.v < s then s = q.v end end
    if not s then return nil, 0, false, nil end
    local tol, n = N.rsp_tol(s), 0
    for _, q in ipairs(L) do if q.v <= s + tol then n = n + 1 end end
    local ok
    res = tonumber(res)
    if res and res > 0 then ok = math.abs(res - s) <= tol; if ok then n = n + 1 end end
    return s, n, n >= N.rs_need(), ok
end
-- the respawn record of a mob name in the zone's mob data
function N.rsp_rec(Z, name, seed_ids)
    local e = Z.data.by[tostring(name):lower()]
    local l = N.ml_l(Z, e and e.name or name)
    if not l.respl or l.respl == '' then   -- timed before v7.27: by ID / old fields
        local L = {}
        if (tonumber(l.resp) or 0) > 0 and (tonumber(l.respn) or 0) > 0 then
            for _ = 1, math.min(3, tonumber(l.respn)) do L[#L + 1] = {v = tonumber(l.resp), e = true} end
        end
        for id in pairs(seed_ids or {}) do
            local s, n = tonumber(N.learned['resp:' .. id]), tonumber(N.learned['respn:' .. id]) or 0
            if s and s > 0 and n > 0 then for _ = 1, math.min(3, n) do L[#L + 1] = {v = s, e = true} end end
        end
        if #L > 0 then l.respl = N.rsp_str(L); Z.dirty = true end
    end
    local L = N.rsp_union(N.rsp_parse(l.respl), e and e.rsl)
    local res = e and e.res
    local s, n, v, ok = N.rsp_eval(L, res)
    return {L = L, s = s, n = n, v = v, res = res, resok = ok, l = l, e = e, name = e and e.name or name}
end
-- a killed -> seen again (exact: seen spawning). Once per death (a farm and the
-- mob learning both see it). Gives the record and whether it was added.
function N.rsp_add(Z, name, id, dt, exact)
    N.RSPD = N.RSPD or {}
    local now = os.clock()
    if N.RSPD[id] and now - N.RSPD[id] < 60 then return N.rsp_rec(Z, name), false end
    N.RSPD[id] = now
    local R0 = N.rsp_rec(Z, name)
    local L = N.rsp_parse(R0.l.respl)
    L[#L + 1] = {v = math.floor(dt + 0.5), e = exact and true or false}
    L = N.rsp_union(L, nil)
    R0.l.respl = N.rsp_str(L)
    local R = N.rsp_rec(Z, name)
    R.l.resp, R.l.respn, R.l.respv = R.s or 0, R.n, R.v and 1 or 0
    if R.e then R.e.resp, R.e.timed, R.e.v = R.s, R.n, R.v end
    Z.dirty = true
    dbg(string.format('mobs: %s %d back %s after it died (%s) -- %s.', tostring(name), id, N.ms(dt),
        exact and 'seen spawning' or 'out of sight: at most that', N.rsp_text(R)))
    return R, true
end
function N.rsp_text(R)
    if not R.s then return 'respawn not timed yet' .. (R.res and R.res > 0 and (' (data says ' .. N.ms(R.res) .. ')') or '') end
    local ex = 0
    for _, q in ipairs(R.L) do if q.e then ex = ex + 1 end end
    local data = ''
    if R.res and R.res > 0 then
        data = string.format('; data says %s%s', N.ms(R.res), R.resok and ' -- agrees' or (' -- off by ' .. N.ms(math.abs(R.res - R.s))))
    end
    return string.format('respawn %s (%d sample%s, %d seen spawning%s) -- %s', N.ms(R.s), #R.L, #R.L == 1 and '' or 's', ex, data,
        R.v and string.format('validated (%d)', R.n) or string.format('%d of %d validations', R.n, N.rs_need()))
end
-- v7.11 (Mark, 12-27: "I noticed that is tried to run straight at the mob/NM
-- when it spawed.. it got stuck on a wall. It should use Mesh Nav to get the
-- the mob"): the way to x, y on the mesh for AA's own running at a mob
-- (move_toward_mob) and the farm's chase. In a coroutine (sliced; the mesh is
-- kept while in use). nil: no mesh here / no way (run straight).
-- v7.14 (Mark, 12-27: "the mesh nav still needs to curving, around corners
-- instead of 90 degree turns"): walkers steer at a point L yalms ahead along
-- the way, not at its next corner -- every bend is taken in a curve.
-- v7.15 (Mark, 12-27: "go back to the straight lines and 90 degree version,
-- but just try to smooth the corners a little"): 1y ahead, not 2.5y
-- (nav.path_ahead to change it)
-- v7.17 (Mark, 12-27: "please go back to original mesh version... smoothing the
-- corners is NOT working"): 0 = steer at the next corner, as before v7.14
function aa_path_ahead(P, i, x, y, L)
    local px, py, left, k = x, y, tonumber(opt('path_ahead')) or 0, i
    if left <= 0 then
        local q = P[i]
        if q then return q.x, q.y end
        return x, y
    end
    while P[k] do
        local q = P[k]
        local d = math.sqrt((q.x - px) ^ 2 + (q.y - py) ^ 2)
        if d >= left then return px + (q.x - px) * left / d, py + (q.y - py) * left / d end
        left, px, py, k = left - d, q.x, q.y, k + 1
    end
    return px, py
end
function aa_mesh_way(x, y, why, z)
    if opt('mesh') == false or not coroutine.running() then return nil end   -- v7.18: only where it may pause
    local M = N.mesh and N.mesh()
    if not (M and M.has(zone_id())) then return nil end
    local w = N.mesh_detour({x = x, y = y, z = z}, why or 'chase', true)
    return (w and #w > 0) and w or nil
end
-- ===========================================================================
-- v7.23 (Mark, 12-27: "This should be a learning system, that updates its
-- database as more info is learned on NM/Mobs on their pop location, names,
-- IDs, respawn timers, walking paths on where they roam and can be found...
-- etc. Now is the time to build the mob DB too."):
--   aa_mobs.lua -- every mob in every zone (11,231 names in 210 zones, from
--   the server project's zone data, tools/build_mobs.py): level, aggressive /
--   links / true sight-sound / NM, what it detects by, respawn, IDs, spawn
--   spots. Read one zone at a time (the zone you're in, or a search) and
--   dropped; nothing else is kept.
--   Learning: every 3 s AA looks at the mobs around you and notes new names,
--   new IDs, new spawn spots, where they roam, and respawn times (seen dying
--   at 0% and seen spawning while you watched the spot; the shortest time and
--   how many were timed). Kept per zone in data/mobs/<zone>.lua (only the
--   zone you're in is in memory; saved every 2 min and on zone change), and
--   merged into the shipped aa_mobs.lua at every release.
--   aa nav <mob name>: mob lines in the list ("mob Goblin Shovelman (Oldton
--   Movalpolos, lv 42-43, 2 spots)"). aa farm <mob name>: a route through its
--   spots, AA pulls it by name; waits for respawns once they're timed.
--   aa nav mob <name>: what AA knows about it. nav.mob_learn = false: no learning.
-- ===========================================================================
N.MOBF = windower.addon_path .. 'aa_mobs.lua'
function N.mob_text()
    local fh = io.open(N.MOBF, 'rb')
    if not fh and aa_shops_fetch and not N.MOBS_FETCHED then   -- missing (updated from an older version)
        N.MOBS_FETCHED = true
        pcall(aa_shops_fetch, 'mobs', 'MOBS', 'mob list for aa nav / aa farm')
        fh = io.open(N.MOBF, 'rb')
    end
    if not fh then return nil end
    local s = fh:read('*a')
    fh:close()
    return s
end
-- one mob line -> entry
function N.mob_parse(line, zone)
    local f = {}
    for part in (line .. '\t'):gmatch('([^\t]*)\t') do f[#f + 1] = part end
    if not f[1] or f[1] == '' then return nil end
    local e = {name = f[1], zone = zone, flags = f[3] or '', resp = tonumber(f[4]), ids = {}, idl = {}, spots = {}, roam = {},
               timed = tonumber(f[7]) or 0}
    -- v7.27: field 4 = the resource time; 9 = seen samples; 10 = "v" validated
    e.res = tonumber(f[4])
    if f[9] and f[9] ~= '' then
        e.rsl = N.rsp_parse(f[9])
        local s, n, v = N.rsp_eval(e.rsl, e.res)
        if s then e.resp, e.timed, e.v = s, n, v end
    else
        e.timed = 0   -- the resource time alone: not validated
    end
    local a, b = tostring(f[2] or ''):match('^(%d+)%-(%d+)$')
    e.lmin, e.lmax = tonumber(a), tonumber(b)
    for r in tostring(f[5] or ''):gmatch('[^,]+') do
        local x, y = r:match('^(%d+)%-(%d+)$')
        x, y = tonumber(x or r), tonumber(y or r)
        if x and y and y - x < 500 then for id = x, y do e.ids[id] = true; e.idl[#e.idl + 1] = id end end
    end
    for x, y, z in tostring(f[6] or ''):gmatch('(%-?%d+),(%-?%d+),?(%-?%d*)') do
        e.spots[#e.spots + 1] = {x = tonumber(x), y = tonumber(y), z = tonumber(z)}
    end
    for x, y in tostring(f[8] or ''):gmatch('(%-?%d+),(%-?%d+)') do e.roam[#e.roam + 1] = {x = tonumber(x), y = tonumber(y)} end
    return e
end
-- the zone's mobs: list + by name (lower case), with this PC's learned additions
function N.mob_zone_read(zone, text)
    text = text or N.mob_text()
    local out = {list = {}, by = {}, zone = zone}
    if text then
        local i = text:find('\n#' .. zone .. '\n', 1, true)
        if i then
            local j = text:find('\n#%d', i + 2) or #text
            local sec = text:sub(i + #tostring(zone) + 3, j)
            for line in sec:gmatch('[^\n]+') do
                local e = N.mob_parse(line, zone)
                if e then out.list[#out.list + 1] = e; out.by[e.name:lower()] = e end
            end
        end
    end
    -- learned here (data/mobs/<zone>.lua)
    local c = loadfile(data_file('mobs/' .. zone .. '.lua'))
    local ok, L = false, nil
    if c then setfenv(c, {}); ok, L = pcall(c) end
    out.learned = (ok and type(L) == 'table') and L or {}
    for name, l in pairs(out.learned) do
        local e = out.by[name:lower()]
        if not e then
            e = {name = name, zone = zone, flags = '', ids = {}, idl = {}, spots = {}, roam = {}, timed = 0, new = true}
            out.list[#out.list + 1] = e; out.by[name:lower()] = e
        end
        N.mob_merge(e, l)
    end
    -- v7.25: the other PCs' learning for this zone (sync folder)
    local d = N.sync_dir and N.sync_dir()
    if d and windower.get_dir then
        for _, fname in pairs(windower.get_dir(d) or {}) do
            fname = tostring(fname)
            local who = fname:match('^mobs_(.+)_' .. zone .. '%.lua$')
            if who and who ~= my_name() then
                local c2 = loadfile(d .. fname)
                local ok2, L2 = false, nil
                if c2 then setfenv(c2, {}); ok2, L2 = pcall(c2) end
                for name, l in pairs((ok2 and type(L2) == 'table') and L2 or {}) do
                    local e = out.by[name:lower()]
                    if not e then
                        e = {name = name, zone = zone, flags = '', ids = {}, idl = {}, spots = {}, roam = {}, timed = 0, new = true}
                        out.list[#out.list + 1] = e; out.by[name:lower()] = e
                    end
                    N.mob_merge(e, l)
                end
            end
        end
    end
    return out
end
function N.mob_merge(e, l)
    for id in tostring(l.ids or ''):gmatch('%d+') do
        id = tonumber(id)
        if not e.ids[id] then e.ids[id] = true; e.idl[#e.idl + 1] = id end
    end
    for x, y, z in tostring(l.spots or ''):gmatch('(%-?%d+),(%-?%d+),?(%-?%d*)') do
        e.spots[#e.spots + 1] = {x = tonumber(x), y = tonumber(y), z = tonumber(z), learned = true}
    end
    for x, y in tostring(l.roam or ''):gmatch('(%-?%d+),(%-?%d+)') do e.roam[#e.roam + 1] = {x = tonumber(x), y = tonumber(y)} end
    -- v7.27: respawn samples (this PC's and the others')
    local L
    if l.respl and l.respl ~= '' then L = N.rsp_parse(l.respl)
    elseif (tonumber(l.resp) or 0) > 0 and (tonumber(l.respn) or 0) > 0 then
        L = {}
        for _ = 1, math.min(3, tonumber(l.respn)) do L[#L + 1] = {v = tonumber(l.resp), e = true} end
    end
    if L then
        e.rsl = N.rsp_union(e.rsl, L)
        local s, n, v = N.rsp_eval(e.rsl, e.res)
        if s then e.resp, e.timed, e.v = s, n, v end
    end
end
-- ---- learning ------------------------------------------------------------
function N.ml_save()
    local Z = N.MLZ
    if not (Z and Z.dirty) then return end
    Z.dirty = false
    local dir = windower.addon_path .. 'data/mobs/'
    if windower.create_dir and not (windower.dir_exists and windower.dir_exists(dir)) then pcall(windower.create_dir, dir) end
    local out = {string.format('-- AutoAttack: what AA learned about the mobs in %s (zone %d) -- %s. Merged into aa_mobs.lua at release.\nreturn {',
        zname(Z.zone), Z.zone, my_name())}
    local names = {}
    for n in pairs(Z.data.learned) do names[#names + 1] = n end
    table.sort(names)
    for _, n in ipairs(names) do
        local l = Z.data.learned[n]
        out[#out + 1] = string.format('    [%q] = {ids = %q, spots = %q, roam = %q, resp = %d, respn = %d, respl = %q, respv = %d},', n, l.ids or '', l.spots or '',
            l.roam or '', tonumber(l.resp) or 0, tonumber(l.respn) or 0, l.respl or '', tonumber(l.respv) or 0)
    end
    out[#out + 1] = '}\n'
    local text = table.concat(out, '\n')
    local fh = io.open(dir .. Z.zone .. '.lua', 'w')
    if fh then fh:write(text); fh:close() end
    pcall(N.sync_write, 'mobs_' .. my_name() .. '_' .. Z.zone .. '.lua', text)   -- v7.25: the sync folder
end
function N.ml_zone()
    local z = zone_id()
    local Z = N.MLZ
    if Z and Z.zone == z then return Z end
    if Z then pcall(N.ml_save) end
    N.MLZ = {zone = z, data = N.mob_zone_read(z), s = {}, dirty = false, t = os.clock()}
    return N.MLZ
end
function N.ml_l(Z, name)   -- this PC's learned record for a name
    local l = Z.data.learned[name]
    if not l then l = {ids = '', spots = '', roam = '', resp = 0, respn = 0}; Z.data.learned[name] = l end
    return l
end
function N.ml_tick(now)
    if opt('mob_learn') == false then return end
    -- v7.24 (Mark, 12-27: "The constant tracking of mob IDs and information ...
    -- I am wondering if that has a memory impact... maybe it should only do that
    -- when actually farming a mob?"): only while aa farm runs ('always' to keep
    -- learning); otherwise the zone's mob data is saved and dropped
    if opt('mob_learn') ~= 'always' and not (N.RF and N.RF.on) and not (N.PF and N.PF.on) then   -- v8.48: + pop farm
        if N.MLZ then pcall(N.ml_save); N.MLZ = nil end
        return
    end
    local me = windower.ffxi.get_mob_by_target('me')
    if not (me and me.x) then return end
    local Z = N.ml_zone()
    local seen = {}
    for _, x in pairs(windower.ffxi.get_mob_array() or {}) do
        if x.spawn_type == 16 and x.id and x.id > 0 and x.x and x.name and x.name ~= '' then
            seen[x.id] = true
            local e = Z.data.by[x.name:lower()]
            if not e then   -- a mob the list doesn't have here
                e = {name = x.name, zone = Z.zone, flags = '', ids = {}, idl = {}, spots = {}, roam = {}, timed = 0, new = true}
                Z.data.list[#Z.data.list + 1] = e; Z.data.by[x.name:lower()] = e
                dbg(string.format('mobs: new here -- %s (%d).', x.name, x.id))
            end
            local st = Z.s[x.id]
            if not e.ids[x.id] then   -- a new ID for it
                e.ids[x.id] = true; e.idl[#e.idl + 1] = x.id
                local l = N.ml_l(Z, e.name)
                l.ids = (l.ids ~= '' and (l.ids .. ',') or '') .. x.id
                Z.dirty = true
            end
            if (x.hpp or 0) > 0 then
                if not st then   -- first sighting: a spawn spot if none is near
                    st = {lx = x.x, ly = x.y}
                    Z.s[x.id] = st
                    local near = false
                    for _, p in ipairs(e.spots) do if (p.x - x.x) ^ 2 + (p.y - x.y) ^ 2 < 400 then near = true; break end end
                    if not near and #e.spots < 60 then
                        e.spots[#e.spots + 1] = {x = x.x, y = x.y, z = x.z, learned = true}
                        local l = N.ml_l(Z, e.name)
                        l.spots = (l.spots ~= '' and (l.spots .. ';') or '') .. string.format('%d,%d,%d', math.floor(x.x + 0.5), math.floor(x.y + 0.5), math.floor((x.z or 0) + 0.5))
                        Z.dirty = true
                    end
                elseif st.died then   -- back after it died
                    local dt = now - st.died
                    -- v7.27: seen back = a sample (seen spawning: exact; else at most dt)
                    if dt > 30 then N.rsp_add(Z, e.name, x.id, dt, now - (st.wt or 0) <= 4) end
                    st.died, st.lx, st.ly = nil, x.x, x.y
                elseif (x.x - st.lx) ^ 2 + (x.y - st.ly) ^ 2 > 64 then   -- roaming: note where (6y apart)
                    st.lx, st.ly = x.x, x.y
                    local near = false
                    for _, p in ipairs(e.roam) do if (p.x - x.x) ^ 2 + (p.y - x.y) ^ 2 < 36 then near = true; break end end
                    if not near and #e.roam < 80 then
                        e.roam[#e.roam + 1] = {x = x.x, y = x.y}
                        local l = N.ml_l(Z, e.name)
                        l.roam = (l.roam ~= '' and (l.roam .. ';') or '') .. string.format('%d,%d', math.floor(x.x + 0.5), math.floor(x.y + 0.5))
                        Z.dirty = true
                    end
                end
            elseif st and not st.died then
                st.died, st.dx, st.dy = now, x.x, x.y
            end
        end
    end
    for id, st in pairs(Z.s) do   -- the spot of a dead one is in sight: watching for it
        if st.died and not seen[id] and st.dx and (st.dx - me.x) ^ 2 + (st.dy - me.y) ^ 2 < 1600 then st.wt = now end
    end
    if Z.dirty and now - Z.t > 120 then Z.t = now; pcall(N.ml_save) end
end
windower.register_event('unload', function() pcall(N.ml_save) end)
windower.register_event('logout', function() pcall(N.ml_save) end)
-- ===========================================================================
-- v7.61 (Mark, 12-27: "similar to how aa scans mobs near them, can we also have
-- aa scan NPCs and objects, and then validate/verify it in the aa nav database,
-- and add them / update them if they are missing or incorrect? ... keep as much
-- of this as possible in storage, so we are keeping the memory of the game light")
--   data/npcs/<zone>.txt, one line per NPC / object (tabs):
--     index  name  x  y  height  flags  last seen (days)  visits  moves
--   flags: o = the shipped list (nav_npcs.lua) has it there (3y), m = the list
--   has it somewhere else, n = not in the list, r = it walks around / moves,
--   L = from the old data/nav_npcs_seen.lua (no index / height yet).
--   In memory: only the zone you are in, dropped when you leave; the spots of
--   warp NPCs (a few dozen). Searches read the files and let go of them.
--   Every 2 s up to 150 of the zone's NPC indexes are looked at; a new round
--   starts once you moved 12y (or after a minute). An NPC counts once it was
--   seen twice at the same spot. Monsters, pets, Trusts, players and the Mog
--   House are left out. aa nav npcs / aa nav npc <name>: what AA has.
-- ===========================================================================
N.NP_SKIP = {['Treasure Casket'] = true, ['Sturdy Pyxis'] = true, ['Riftworn Pyxis'] = true}
function N.np_dir() return windower.addon_path .. 'data/npcs/' end
function N.np_parse(line)
    local i, name, x, y, h, fl, last, k, mv = line:match('^(%d+)\t([^\t]+)\t(%-?[%d%.]+)\t(%-?[%d%.]+)\t(%-?[%d%.]*)\t(%a*)\t(%d+)\t(%d+)\t(%d+)')
    if not i then return nil end
    return {i = tonumber(i), name = name, x = tonumber(x), y = tonumber(y), h = tonumber(h), fl = fl, last = tonumber(last), k = tonumber(k), mv = tonumber(mv)}
end
function N.np_read(z, fn)
    local fh = io.open(N.np_dir() .. z .. '.txt', 'r')
    if not fh then return end
    for line in fh:lines() do
        local r = N.np_parse(line)
        if r then fn(r, z) end
    end
    fh:close()
end
function N.np_write(z, recs)
    local dir = N.np_dir()
    if windower.create_dir and not (windower.dir_exists and windower.dir_exists(dir)) then pcall(windower.create_dir, dir) end
    table.sort(recs, function(a, b) if a.i ~= b.i then return a.i < b.i end return a.name < b.name end)
    local out = {}
    for _, r in ipairs(recs) do
        out[#out + 1] = string.format('%d\t%s\t%.1f\t%.1f\t%s\t%s\t%d\t%d\t%d', r.i, r.name, r.x, r.y,
            r.h and string.format('%.1f', r.h) or '', r.fl, r.last, r.k, r.mv)
    end
    local text = table.concat(out, '\n') .. '\n'
    local fh = io.open(dir .. z .. '.txt', 'w')
    if not fh then return false end
    fh:write(text); fh:close()
    pcall(N.sync_write, 'npcs_' .. my_name() .. '_' .. z .. '.txt', text)
    return true
end
-- the old single file -> one file per zone (once)
function N.np_migrate()
    if N.NP_MIG then return end
    N.NP_MIG = true
    local path = windower.addon_path .. 'data/nav_npcs_seen.lua'
    local chunk = loadfile(path)
    if not chunk then return end
    local ok, S = pcall(chunk)
    if not (ok and type(S) == 'table') then return end
    local zones, all = {}, true
    for k, p in pairs(S) do
        local name, z = tostring(k):match('^(.-)\t(%d+)$')
        z = tonumber(z)
        if name and name ~= '' and type(p) == 'table' and tonumber(p[1]) and tonumber(p[2]) and not N.NP_SKIP[name] then
            zones[z] = zones[z] or {}
            table.insert(zones[z], {i = 0, name = name, x = p[1], y = p[2], fl = 'L', last = 0, k = 1, mv = 0})
        end
    end
    for z, recs in pairs(zones) do
        local have = {}
        N.np_read(z, function(r) have[r.name] = true; recs[#recs + 1] = r end)
        for q = #recs, 1, -1 do if recs[q].i == 0 and recs[q].last == 0 and have[recs[q].name] then table.remove(recs, q) end end
        if not N.np_write(z, recs) then all = false end
    end
    if all then os.remove(path .. '.old'); os.rename(path, path .. '.old') end
end
-- every saved NPC of every zone: fn(record, zone) -- nothing is kept
function N.np_each(fn)
    N.np_migrate()
    if N.NP and N.NP.dirty then N.np_save() end
    local list = windower.get_dir and windower.get_dir(N.np_dir())
    for _, f in pairs(type(list) == 'table' and list or {}) do
        local z = tonumber(tostring(f):match('^(%d+)%.txt$'))
        if z then N.np_read(z, fn) end
    end
end
-- {[zone] = {[name] = {x, y}}} of warp NPCs and entrances only (kept: a few dozen)
function N.np_iswarp(name)
    if not N.NP_ENT then
        N.NP_ENT = {}
        for _, b in pairs(ENTER_SPOTS) do N.NP_ENT[b.name] = true end
    end
    return N.NP_ENT[name] or map_of_npc(name, 'warp') ~= nil
end
function N.np_warps()
    if not N.NPW then
        local W, memo = {}, {}
        N.np_each(function(r, z)
            if memo[r.name] == nil then memo[r.name] = N.np_iswarp(r.name) and true or false end
            if memo[r.name] then W[z] = W[z] or {}; W[z][r.name] = {r.x, r.y} end
        end)
        N.NPW = W
    end
    return N.NPW
end
-- the shipped list's rows for one zone: name -> {{x, y, h}}
function N.np_list(z)
    local out = {}
    local fh = io.open(windower.addon_path .. 'nav_npcs.lua', 'r')
    if not fh then return out end
    local key = '\\t' .. z .. '\\t'
    for line in fh:lines() do
        if line:find(key, 1, true) then
            local s = line:match('^"(.*)",?%s*$')
            if s then
                s = s:gsub('\\t', '\t'):gsub('\\(.)', '%1')
                local name, zz, x, y, _, h = s:match('^([^\t]+)\t(%d+)\t(%-?%d+)\t(%-?%d+)\t?([^\t]*)\t?(%-?%d*)')
                if name and tonumber(zz) == z then
                    out[name] = out[name] or {}
                    table.insert(out[name], {tonumber(x), tonumber(y), tonumber(h)})
                end
            end
        end
    end
    fh:close()
    return out
end
-- the zone you are in (read from disk when first needed)
function N.np_zone()
    local z = zone_id()
    local Z = N.NP
    if Z and Z.zone == z then return Z end
    if Z then N.np_save() end
    N.np_migrate()
    Z = {zone = z, by = {}, old = {}, s = {}, t0 = os.clock(), saved = os.clock(), add = 0, fix = 0, ok = 0}
    N.np_read(z, function(r) if r.i == 0 then Z.old[r.name] = r else Z.by[r.i] = r end end)
    N.NP = Z
    return Z
end
function N.np_save()
    local Z = N.NP
    if not (Z and Z.dirty) then return end
    Z.dirty, Z.saved = false, os.clock()
    local recs = {}
    for _, r in pairs(Z.by) do recs[#recs + 1] = r end
    for _, r in pairs(Z.old) do recs[#recs + 1] = r end
    N.np_write(Z.zone, recs)
end
function N.np_height(name, x, y)
    local Z = N.np_zone()
    for _, r in pairs(Z.by) do
        if r.name == name and r.h and (r.x - x) ^ 2 + (r.y - y) ^ 2 < 64 then return r.h end
    end
    Z.list = Z.list or N.np_list(Z.zone)
    for _, p in ipairs(Z.list[name] or {}) do
        if p[3] and (p[1] - x) ^ 2 + (p[2] - y) ^ 2 < 64 then return p[3] end
    end
end
-- seen twice at the same spot: check it against the list and what AA has
function N.np_commit(Z, m)
    local today = math.floor(os.time() / 86400)
    Z.list = Z.list or N.np_list(Z.zone)
    local x, y, h = m.x, m.y, tonumber(m.z)
    local best
    for _, p in ipairs(Z.list[m.name] or {}) do
        local d = math.sqrt((p[1] - x) ^ 2 + (p[2] - y) ^ 2)
        if not best or d < best then best = d end
    end
    local fl = not best and 'n' or best <= 3 and 'o' or 'm'
    local r = Z.by[m.index]
    if r and r.name == m.name then
        if (r.x - x) ^ 2 + (r.y - y) ^ 2 > 4 or (h and (not r.h or math.abs(r.h - h) > 2)) then
            r.mv = r.mv + 1
            r.x, r.y, r.h = x, y, h
        end
        r.k, r.last = r.k + 1, today
        r.fl = fl .. ((r.fl:find('r') or r.mv >= 3) and 'r' or '')
    else
        r = {i = m.index, name = m.name, x = x, y = y, h = h, fl = fl, last = today, k = 1, mv = 0}
        Z.by[m.index] = r
        if fl == 'n' then
            Z.add = Z.add + 1
            dbg(string.format('npcs: not in the list -- %s (%.0f, %.0f).', m.name, x, y))
        elseif fl == 'm' then
            Z.fix = Z.fix + 1
            dbg(string.format('npcs: %s is at (%.0f, %.0f), %.0fy from the list\'s spot.', m.name, x, y, best))
        else Z.ok = Z.ok + 1 end
    end
    Z.old[m.name] = nil
    if N.NPW and N.np_iswarp(m.name) then
        N.NPW[Z.zone] = N.NPW[Z.zone] or {}
        N.NPW[Z.zone][m.name] = {x, y}
    end
    Z.dirty = true
end
function N.np_tick(now)
    if opt('npc_learn') == false then return end
    local z = zone_id()
    if z == 0 or in_mog_house() then
        if N.NP then N.np_save(); N.NP = nil end
        return
    end
    local me = windower.ffxi.get_mob_by_target('me')
    if not (me and tonumber(me.x)) or (me.x == 0 and me.y == 0) then return end
    local Z = N.np_zone()
    if now - Z.t0 < 6 then return end   -- just zoned: let them load
    if Z.dirty and now - Z.saved > 120 then N.np_save() end
    if not Z.cand then   -- the zone's own indexes (pets, Trusts and players are 1024 and up)
        local list = windower.ffxi.get_mob_list() or {}
        Z.cand = {}
        for i, name in pairs(list) do
            if type(i) == 'number' and i > 0 and i < 1024 and type(name) == 'string' and name ~= '' and not name:find('[\t\n]') and not N.NP_SKIP[name] then
                Z.cand[#Z.cand + 1] = i
            end
        end
    end
    local C = Z.cand
    if not Z.at then   -- between rounds
        local moved = not Z.rx or (me.x - Z.rx) ^ 2 + (me.y - Z.ry) ^ 2 > 144
        if not (moved or now - Z.rt > 60 or (Z.pend and now - Z.rt > 4)) then return end
        Z.at, Z.rx, Z.ry, Z.rt, Z.pend = #C, me.x, me.y, now, nil
    end
    local n = 0
    while Z.at > 0 and n < 150 do   -- from the end, so finished ones can go out of the list
        n = n + 1
        local i = C[Z.at]
        local m = windower.ffxi.get_mob_by_index(i)
        local out = false
        if m and m.spawn_type == 16 then out = true   -- a monster: the mob list's
        elseif m and m.is_npc and m.valid_target and m.spawn_type ~= 14 and tonumber(m.x) and not (m.x == 0 and m.y == 0)
               and type(m.name) == 'string' and m.name ~= '' and not m.name:find('[\t\n]') and (tonumber(m.distance) or 9999) < 2500 then
            local s = Z.s[i]
            if not s then Z.s[i] = {m.x, m.y}; Z.pend = true
            elseif (s[1] - m.x) ^ 2 + (s[2] - m.y) ^ 2 > 1 then   -- it walks
                local r = Z.by[i]
                if r then
                    if not r.fl:find('r') then r.fl = r.fl .. 'r'; Z.dirty = true end
                else
                    N.np_commit(Z, m)
                    Z.by[i].fl = Z.by[i].fl .. 'r'
                end
                out = true
            else N.np_commit(Z, m); out = true end
            if out then Z.s[i] = nil end
        end
        if out then C[Z.at] = C[#C]; C[#C] = nil end
        Z.at = Z.at - 1
    end
    if Z.at <= 0 then Z.at = nil end
end
function N.np_info(q, reply)
    if q then
        local k = 0
        N.np_each(function(r, z)
            if r.name:lower():find(q, 1, true) then
                k = k + 1
                if k <= 8 then
                    reply(string.format('%s (%s): X %.0f, Y %.0f%s -- %s%s, seen on %d visit%s%s.', r.name, zname(z), r.x, r.y,
                        r.h and string.format(', height %.0f', r.h) or '',
                        r.fl:find('o') and 'same as the list' or r.fl:find('m') and 'the list has another spot' or r.fl:find('n') and 'not in the list' or 'seen earlier, not checked yet',
                        r.fl:find('r') and ', moves around' or '', r.k, r.k == 1 and '' or 's',
                        r.last > 0 and os.date(', last on %m-%d', r.last * 86400 + 43200) or ''))
                end
            end
        end)
        if k == 0 then reply('nav: no NPC or object "' .. q .. '" seen in game yet (aa nav ' .. q .. ' looks in the shipped list too).')
        elseif k > 8 then reply(string.format('... and %d more.', k - 8)) end
        return
    end
    if N.NP and N.NP.dirty then N.np_save() end
    local zs, all, here, by = {}, 0, 0, {o = 0, m = 0, n = 0, L = 0, r = 0}
    local me_z = zone_id()
    N.np_each(function(r, z)
        all = all + 1; zs[z] = true
        if z == me_z then
            here = here + 1
            for f in r.fl:gmatch('.') do by[f] = (by[f] or 0) + 1 end
        end
    end)
    local nz = 0
    for _ in pairs(zs) do nz = nz + 1 end
    reply(string.format('NPCs / objects seen in %s: %d -- %d as in the list, %d at another spot, %d not in the list, %d not checked yet; %d move around.',
        zname(me_z), here, by.o, by.m, by.n, by.L, by.r))
    reply(string.format('In all: %d in %d zones, on disk (data/npcs)%s.', all, nz, opt('npc_learn') == false and ' -- learning is off (nav.npc_learn = false)' or ''))
end
windower.register_event('unload', function() pcall(N.np_save) end)
windower.register_event('logout', function() pcall(N.np_save); N.NP = nil end)
-- ---- search / info / farm --------------------------------------------------
-- mobs whose name hit()s, across all zones (read for this search only)
function N.mob_matches(hit, max)
    local text = N.mob_text()
    local out = {}
    if not text then return out end
    local zone
    for line in text:gmatch('[^\n]+') do
        local z = line:match('^#(%d+)$')
        if z then zone = tonumber(z)
        elseif zone and line:sub(1, 1) ~= '-' and line:sub(1, 1) ~= '#' then
            local name = line:match('^([^\t]+)\t')
            if name and hit(name) and res.zones[zone] then
                local e = N.mob_parse(line, zone)
                if e and not e.flags:find('N') and #e.spots > 0 then
                    out[#out + 1] = e
                    if #out >= max then break end
                end
            end
        end
    end
    return out
end
function N.mob_find(q)
    q = tostring(q or ''):lower():gsub('^%s+', ''):gsub('%s+$', '')
    if q == '' then return nil end
    local here = N.ml_zone().data
    local e = here.by[q]
    if e then return e, {e} end
    local list = N.mob_matches(function(n) return n:lower() == q end, 20)
    if #list == 0 then list = N.mob_matches(function(n) return n:lower():find(q, 1, true) ~= nil end, 20) end
    if #list == 0 then return nil, {} end
    -- this zone first, then the one with the most spots
    table.sort(list, function(a, b)
        if (a.zone == here.zone) ~= (b.zone == here.zone) then return a.zone == here.zone end
        return #a.spots > #b.spots
    end)
    local full = list[1].zone == here.zone and here.by[list[1].name:lower()] or N.mob_zone_read(list[1].zone).by[list[1].name:lower()]
    return full or list[1], list
end
function N.mob_flags_text(f)
    local t = {}
    if f:find('A') then t[#t + 1] = 'aggressive' else t[#t + 1] = 'not aggressive' end
    if f:find('L') then t[#t + 1] = 'links' end
    local d = {}
    if f:find('s') then d[#d + 1] = 'sight' end
    if f:find('h') then d[#d + 1] = 'sound' end
    if f:find('m') then d[#d + 1] = 'magic' end
    if f:find('l') then d[#d + 1] = 'low HP' end
    if f:find('c') then d[#d + 1] = 'scent' end
    if #d > 0 then t[#t + 1] = 'detects by ' .. table.concat(d, '/') end
    if f:find('T') then t[#t + 1] = 'TRUE sight/sound' end
    if f:find('N') then t[#t + 1] = 'NM' end
    return table.concat(t, ', ')
end
function N.mob_info(q, reply)
    local e, list = N.mob_find(q)
    if not e then return reply(my_name() .. ': no mob called "' .. tostring(q) .. '" in the mob list.') end
    local learned = 0
    for _, p in ipairs(e.spots) do if p.learned then learned = learned + 1 end end
    reply(string.format('%s: %s -- %s%s, %s. Respawn: %s. %d ID%s, %d spawn spot%s (%d learned here), %d roam point%s.%s',
        my_name(), e.name, zname(e.zone), e.lmin and string.format(', lv %d-%d', e.lmin, e.lmax) or '', N.mob_flags_text(e.flags or ''),
        (function()   -- v7.27
            local L = e.rsl or {}
            if #L == 0 then return e.res and (N.ms(e.res) .. ' (resource data; not seen yet)') or '?' end
            local s, n, v, ok = N.rsp_eval(L, e.res)
            return N.rsp_text({L = L, s = s, n = n, v = v, res = e.res, resok = ok})
        end)(),
        #e.idl, #e.idl == 1 and '' or 's', #e.spots, #e.spots == 1 and '' or 's', learned, #e.roam, #e.roam == 1 and '' or 's',
        #list > 1 and string.format(' Also in %d other zone%s.', #list - 1, #list == 2 and '' or 's') or ''))
end
function N.mob_farm(ctx, words, reply)
    local ws = {}
    for _, w in ipairs(words) do ws[#ws + 1] = tostring(w) end
    local q = table.concat(ws, ' ')
    local e = N.mob_find(q)
    if not e or #e.spots == 0 then return false end
    if N.RF.on then reply(my_name() .. ': farm ' .. N.RF.name .. ' is already running (aa farm stop).'); return true end
    -- a route through its spots (and roam points), nearest next from the first
    local pool = {}
    for _, p in ipairs(e.spots) do pool[#pool + 1] = p end
    local me = windower.ffxi.get_mob_by_target('me')
    local cur = (me and zone_id() == e.zone) and {x = me.x, y = me.y} or pool[1]
    local pts = {}
    while #pool > 0 and #pts < 25 do
        local bi, bd = 1, nil
        for k, p in ipairs(pool) do
            local d = (p.x - cur.x) ^ 2 + (p.y - cur.y) ^ 2
            if not bd or d < bd then bi, bd = k, d end
        end
        cur = table.remove(pool, bi)
        pts[#pts + 1] = string.format('%d,%d', math.floor(cur.x + 0.5), math.floor(cur.y + 0.5))
    end
    if #pts == 1 then pts[2] = string.format('%d,%d', math.floor(cur.x + 4.5), math.floor(cur.y + 0.5)) end
    local vname = 'mob:' .. e.name
    N.RT_VIRT[vname] = {by = 'aa_mobs', legs = {{zone = e.zone, pts = table.concat(pts, ';')}}}
    N.rf_start(ctx, vname, {vname}, reply)
    local F = N.RF
    if not (F and F.on and F.name == vname) then return true end
    F.mobf = {name = e.name, zone = e.zone, ids = e.ids, resp = e.resp, timed = e.timed or 0}
    if aa_whitelist_set then aa_whitelist_set({e.name}); F.wl_set = true; F.wl_list = {e.name} end   -- v9.02
    reply(string.format('%s: farming %s in %s -- %d spot%s; AA pulls it by name. %s', my_name(), e.name, zname(e.zone), #pts,
        #pts == 1 and '' or 's', N.mob_flags_text(e.flags or '')))
    return true
end

-- ===========================================================================
-- v7.24 (Mark, 12-27: "can the nav path take into account mobs that would aggro
-- that I am not hunting, and if they would agro to the player based on their
-- level, use sneak & or invis to appropriately hide themself from the mobs?" /
-- "Yes please build the sneak/invis part for //aa nav, //aa farm, and similar
-- activities"): before AA walks you somewhere (aa nav to an NPC / NM / zone
-- line / far warp NPC, aa farm's walk to its route), the mob list for the zone
-- says which aggressive mobs spawn or roam within 25y of the way, and which of
-- them would aggro you (not 10+ levels under you, nav.stealth_gap): sight ->
-- Invisible, sound -> Sneak (aa sneak / aa invis / aa sneak invis: spells,
-- Spectral Jig or Silent Oil / Prism Powder). AA waits until they're on, and
-- puts them back on if they wear off on the way. True sight / sound mobs are
-- named (nothing hides you from those). nav.stealth = false: never.
-- ===========================================================================
-- v8.07 (Mark, 12-28: "player is getting aggro while searching for NM, shouldnt
-- stealth be the norm for this?"): Xarcabard [S]'s demons (lv 80-83) aggroed a
-- 99 -- 10 levels under counted them as too weak, so no Invisible went on. A 99
-- still gets aggro from about lv 80 up: the gap grows with your level
function N.st_gap(lvl)
    local v = tonumber(opt('stealth_gap'))
    if v then return v end
    lvl = tonumber(lvl) or 99
    return lvl >= 90 and 20 or lvl >= 70 and 15 or 10
end
-- v8.13 (Mark, 12-28: "bat eyes are attacking me now while trying to find the
-- voidwalker NM... is that a miss on stealth, or are those true?"): Beaucedine
-- Glacier's Bat Eyes (lv 40-42, sight -- not true sight) attacked a 99 that AA
-- took them as too weak for. Any monster that hits you while you stand idle (you
-- didn't engage it) is learned ("aggro:<zone>:<name>", ships with AA) and from
-- then on Sneak / Invisible go on for it, and /heal steps away from it, whatever
-- its level
N.AGGRO_SEED = {['111:Bat Eye'] = true}
function N.aggro_known(z, name)
    if N.VW_T and N.VW_T[tostring(name):lower()] then return false end   -- v8.21: a Voidwalker pops on you -- not aggro
    local k = tostring(z) .. ':' .. tostring(name)
    return N.AGGRO_SEED[k] == true or (N.learned ~= nil and N.learned['aggro:' .. k] ~= nil)
end
windower.register_event('action', function(act)
    if not act or (act.category ~= 1 and act.category ~= 11) or not act.targets then return end
    local now = os.clock()
    if not N.AG_ME or now - (N.AG_ME_T or 0) > 5 then
        local pl = windower.ffxi.get_player()
        N.AG_ME, N.AG_ME_T = pl and pl.id, now
    end
    local hit = false
    for _, tg in ipairs(act.targets) do if tg and tg.id == N.AG_ME then hit = true; break end end
    if not hit then return end
    local p = windower.ffxi.get_player()
    if not p or p.status ~= 0 then return end   -- engaged (you fought it) / mounted / resting: not learned
    local a = windower.ffxi.get_mob_by_id(act.actor_id)
    if not (a and a.spawn_type == 16 and type(a.name) == 'string' and a.name ~= '') then return end
    local z = zone_id()
    -- v8.21: not a Voidwalker / an NM you popped (they come up on you: Chesma, Tammuz,
    -- Feuerunke were learned) -- only ordinary monsters that walked up to you
    if N.VW_T and N.VW_T[a.name:lower()] then return end
    do
        local S = N.STZ
        local e = S and S.zone == z and S.data and S.data.by and S.data.by[a.name:lower()]
        if e and tostring(e.flags or ''):find('N') then return end
    end
    if N.learned and not N.aggro_known(z, a.name) then
        N.learned['aggro:' .. z .. ':' .. a.name] = os.date('%Y-%m-%d')
        if N.save_learned then pcall(N.save_learned) end
        N.STZ = nil
        dbg(string.format('learned: %s in %s aggroes you (lv %s) -- Sneak / Invisible for it from now on', a.name, zname(z), tostring(p.main_job_level)))
    end
end)
function N.st_has(id)
    local p = windower.ffxi.get_player()
    for _, b in ipairs(p and p.buffs or {}) do if b == id then return true end end
    return false
end
function N.stealth_ok(mode)
    if not mode then return true end
    local pl = windower.ffxi.get_player()
    if pl and (pl.status == 5 or pl.status == 85) then return true end   -- mounted: mobs don't aggro you
    if mode:find('sneak') and not N.st_has(71) then return false end
    if mode:find('invis') and not N.st_has(69) then return false end
    return true
end
-- what the way from you to (tx, ty) [through pts] needs: mode ('sneak' / 'invis' /
-- 'sneak invis' / nil), why, true sight/sound names, and info {sneak = top level
-- of the sound mobs, invis = top level of the sight mobs}. skip: names (lower
-- case) not to hide from (the ones being farmed).
function N.stealth_need(tx, ty, pts, skip, rad)
    if opt('stealth') == false or not N.mob_zone_read then return nil end
    local p = windower.ffxi.get_player()
    local me = windower.ffxi.get_mob_by_target('me')
    if not (p and me and me.x and tx and ty) then return nil end
    local lvl = tonumber(p.main_job_level) or 99
    local gap = N.st_gap(lvl)   -- v8.07
    local z = zone_id()
    local S = N.STZ
    if not (S and S.zone == z) then S = {zone = z, data = N.mob_zone_read(z)}; N.STZ = S end
    S.t = os.clock()
    local way, prev = {}, {x = me.x, y = me.y}
    local list = {}
    for _, q in ipairs(pts or {}) do list[#list + 1] = q end
    list[#list + 1] = {x = tx, y = ty}
    way[1] = prev
    for _, q in ipairs(list) do
        local d = math.sqrt((q.x - prev.x) ^ 2 + (q.y - prev.y) ^ 2)
        local n = math.max(1, math.ceil(d / 10))
        for k = 1, n do way[#way + 1] = {x = prev.x + (q.x - prev.x) * k / n, y = prev.y + (q.y - prev.y) * k / n} end
        prev = q
    end
    local sneak, invis, why, tru = false, false, {}, {}
    local info = {sneak = 0, invis = 0, sneak_who = nil, invis_who = nil}
    local r2 = (rad or 25) ^ 2
    local live = {}   -- v7.26: the mobs around you right now count too
    for _, mb in pairs(windower.ffxi.get_mob_array() or {}) do
        if mb and mb.spawn_type == 16 and mb.x and mb.name and (mb.hpp or 0) > 0 then
            local k = mb.name:lower()
            live[k] = live[k] or {}
            live[k][#live[k] + 1] = {x = mb.x, y = mb.y}
        end
    end
    for _, e in ipairs(S.data.list or {}) do
        local f = e.flags or ''
        if f:find('A') and ((e.lmax or lvl) + gap >= lvl or N.aggro_known(z, e.name)) and (f:find('s') or f:find('h') or f:find('T'))
           and not (skip and skip[e.name:lower()]) then
            local near = false
            -- v8.21 (Mark, 12-28: "why did shadow just use a silent oil in La Theine
            -- Plateau???" -- for Otherworldly Rimester, a quest NM that wasn't up):
            -- a notorious monster counts only when it is really there (it pops; its
            -- spot alone doesn't mean it's up)
            local srcs = f:find('N') and {live[e.name:lower()] or {}} or {e.spots or {}, e.roam or {}, live[e.name:lower()] or {}}
            for _, src in ipairs(srcs) do
                for _, sp in ipairs(src) do
                    for _, w in ipairs(way) do
                        if (sp.x - w.x) ^ 2 + (sp.y - w.y) ^ 2 < r2 then near = true; break end
                    end
                    if near then break end
                end
                if near then break end
            end
            if near then
                local by, top = {}, e.lmax or e.lmin or 0
                if f:find('s') then
                    invis = true; by[#by + 1] = 'sight'
                    if top >= info.invis then info.invis, info.invis_who = top, e.name end
                end
                if f:find('h') then
                    sneak = true; by[#by + 1] = 'sound'
                    if top >= info.sneak then info.sneak, info.sneak_who = top, e.name end
                end
                if f:find('T') then tru[#tru + 1] = e.name end
                if #why < 4 then why[#why + 1] = string.format('%s (%s%s)', e.name, table.concat(by, '/'),
                    e.lmin and string.format(', lv %d-%d', e.lmin, e.lmax) or '') end
            end
        end
    end
    local mode = (sneak and invis) and 'sneak invis' or sneak and 'sneak' or invis and 'invis' or nil
    info.why = table.concat(why, ', ')
    return mode, info.why, tru, info
end
-- put them on and wait (15 s at most). In a coroutine.
function N.stealth_apply(ctx, mode, why)
    if not mode or N.stealth_ok(mode) then return true end
    windower.ffxi.run(false)
    tell_ctx(ctx, string.format('%s: %s for the walk -- %s.', my_name(), mode == 'sneak invis' and 'Sneak + Invisible' or
        mode == 'sneak' and 'Sneak' or 'Invisible', tostring(why)))
    send('aa ' .. mode)
    local t0 = os.clock()
    while os.clock() - t0 < 15 do
        coroutine.sleep(1)
        if N.stealth_ok(mode) then return true end
        local p = windower.ffxi.get_player()
        if not p or p.status == 1 then break end
    end
    return N.stealth_ok(mode)
end
-- v7.25 (Mark, 12-27: "if out of tools we want to stop the walking... if I will
-- get agro from lvl 85 or 115 mobs, and I am ML 50, just keep going if out of
-- tools.. script will detect agro and fight the mobs... but if over 119, we want
-- to stop the navigating if out of tools, unless force command is sent"): after
-- a failed Sneak / Invisible -- true = stop (a mob of nav.stealth_stop_level
-- (120) or higher would see / hear you, and no force)
function N.stealth_blocked(ctx, mode, info, force)
    if not mode or N.stealth_ok(mode) then return false end
    info = info or {}
    local stop, how = N.stealth_stop_at()   -- v7.33: by master level
    local miss, top, who = {}, 0, nil
    if mode:find('sneak') and not N.st_has(71) then
        miss[#miss + 1] = 'Sneak'
        if (info.sneak or 0) > top then top, who = info.sneak, info.sneak_who end
    end
    if mode:find('invis') and not N.st_has(69) then
        miss[#miss + 1] = 'Invisible'
        if (info.invis or 0) > top then top, who = info.invis, info.invis_who end
    end
    if top >= stop and not force then
        tell_ctx(ctx, string.format('%s: STOPPED -- no %s (no spell, Spectral Jig or %s) and %s (lv %d) is on the way%s. aa buy pots, or add "force" to go anyway.',
            my_name(), table.concat(miss, ' / '), (table.concat(miss, ' / '):gsub('Sneak', 'Silent Oil'):gsub('Invisible', 'Prism Powder')), tostring(who), top,
            how and (' -- too strong (' .. how .. ')') or ''))
        return true
    end
    tell_ctx(ctx, string.format('%s: no %s -- going on anyway (the strongest on the way is lv %d%s%s; AA fights what aggroes).',
        my_name(), table.concat(miss, ' / '), top, how and ('; ' .. how) or '', force and ', force' or ''))
    return false
end
-- before a walk: work it out and put it on; gives the mode to keep up (or nil),
-- true when the walk must stop, and the info for later checks
function N.stealth_gate(ctx, tx, ty, pts, force, skip)
    local mode, why, tru, info = N.stealth_need(tx, ty, pts, skip)
    if tru and #tru > 0 then
        tell_ctx(ctx, string.format('%s: careful -- %s on the way see / hear through Sneak and Invisible.', my_name(), table.concat(tru, ', ')))
    end
    if not mode then return nil, false, info end
    N.stealth_apply(ctx, mode, why)
    if N.stealth_blocked(ctx, mode, info, force) then return mode, true, info end
    return mode, false, info
end
-- keep it up on the way (in a coroutine): true = stop
function N.stealth_keep(ctx, mode, info, force)
    if not mode or N.stealth_ok(mode) then return false end
    N.stealth_apply(ctx, mode, 'it wore off')
    return N.stealth_blocked(ctx, mode, info, force)
end
-- v7.26 (Mark, 12-27: "only use tools when getting to mobs that have ability to
-- agro, not for the full route"): just in time -- every second, the next
-- stretch of the way (nav.stealth_ahead, 15y) is checked against the mob
-- list's spots / roam AND the mobs around you right now; Sneak / Invisible go
-- on only when a mob that would aggro is coming up (nav.stealth_radius, 22y).
-- Worn off past them: left off until the next one.
-- the next `dist` yalms of a point list from index i (dir 1 / -1)
function N.st_ahead(list, i, dir, dist)
    local me = windower.ffxi.get_mob_by_target('me')
    if not (me and me.x and list) then return nil end
    if not dist then N.ST_WAY = {list = list, i = i, dir = dir, t = os.clock()} end   -- v9.16: the way, for the long look
    dist = dist or tonumber(opt('stealth_ahead')) or 15
    local out, px, py, left = {}, me.x, me.y, dist
    local k = i or 1
    dir = dir or 1
    while list[k] and left > 0 do
        local q = list[k]
        local d = math.sqrt((q.x - px) ^ 2 + (q.y - py) ^ 2)
        if d >= left then
            out[#out + 1] = {x = px + (q.x - px) * left / d, y = py + (q.y - py) * left / d}
            break
        end
        out[#out + 1] = {x = q.x, y = q.y}
        left, px, py, k = left - d, q.x, q.y, k + dir
    end
    return out
end
-- what's needed right now (nil = nothing / already on / gave up on it a while)
function N.st_check(S, ahead, skip)
    if opt('stealth') == false then return nil end
    -- v8.51 (Mark, 12-29: "it should not use pots when in a farming area like the
    -- Cluckatrice, and farming them activly.. unless its done and going somewhere
    -- else"): a farm on its route uses none -- the mesh walk to a mob behind walls
    -- too (01:26:20, a prism powder for "Cluckatrice") -- unless aa farm <x> stealth
    local F = N.RF
    if F and F.on and F.in_area and not F.st_farm then return nil end
    local now = os.clock()
    if now < (S.next or 0) then return nil end
    S.next = now + 1
    local me = windower.ffxi.get_mob_by_target('me')
    if not (me and me.x) then return nil end
    local last = ahead and ahead[#ahead] or me
    local mode, why, tru, info = N.stealth_need(last.x, last.y, ahead, skip, tonumber(opt('stealth_radius')) or 22)
    if tru and #tru > 0 then
        S.told = S.told or {}
        local new = {}
        for _, n in ipairs(tru) do if not S.told[n] then S.told[n] = true; new[#new + 1] = n end end
        if #new > 0 then S.tell = string.format('%s: careful -- %s up ahead see / hear through Sneak and Invisible.', my_name(), table.concat(new, ', ')) end
    end
    if not mode or N.stealth_ok(mode) then return nil end
    -- v9.16 (Mark, 12-29 22:28: "if a route is going to go through an area that needs sneak,
    -- and an area that needs invis, then do both (sneak, then invis), instead of doing them at
    -- the mob, because I have seen it put on invis, then sneak later, which removes the
    -- invis"): Invisible needed now and no Sneak on -- the way further on (nav.stealth_both_ahead,
    -- 150y) is looked at too; a sound mob there: Sneak first, then Invisible, now (one Silent
    -- Oil + one Prism Powder, not a second Powder after the Oil took the first off)
    if mode == 'invis' and not N.st_has(71) and N.ST_WAY and now - (N.ST_WAY.t or 0) < 3 then
        local far = N.st_ahead(N.ST_WAY.list, N.ST_WAY.i, N.ST_WAY.dir, tonumber(opt('stealth_both_ahead')) or 150)
        local fl = far and far[#far]
        if fl then
            local m2, why2, _, info2 = N.stealth_need(fl.x, fl.y, far, skip, tonumber(opt('stealth_radius')) or 22)
            if m2 and m2:find('sneak') then
                mode = 'sneak invis'
                why = tostring(why) .. '; further on: ' .. tostring(info2 and info2.sneak_who or why2) .. ' (sound) -- Sneak first, so it does not take Invisible off later'
                info = info or {}
                info.sneak, info.sneak_who = info2 and info2.sneak or 0, info2 and info2.sneak_who
            end
        end
    end
    if S.fail_mode == mode and now < (S.fail_t or 0) then return nil end   -- couldn't, going on
    return mode, why, info
end
function N.st_after(S, ctx, mode, info, force)
    if N.stealth_blocked(ctx, mode, info, force) then return 'stop' end
    if not N.stealth_ok(mode) then S.fail_mode, S.fail_t = mode, os.clock() + 60 end
    return nil
end
-- in a coroutine (puts it on right there): 'stop' or nil
-- v8.91 (Mark, 12-29 13:46: "its ignoring some mobs just now that are attacking, and using
-- pots while being attacked"): Prism Powder at 13:45:33 / :40, Silent Oil + Powder at 13:46:08
-- with a Jaguarundi hitting you -- wasted (it is on you already). Never while a mob is on you
function N.under_attack()
    local now = os.clock()
    if now - (N.UA_T or 0) < 1 then return N.UA end
    N.UA_T = now
    local p = windower.ffxi.get_player()
    N.UA = (p and p.status == 1) or (N.vw_attacker and N.vw_attacker() ~= nil) or false
    return N.UA
end
function N.stealth_jit_now(S, ctx, force, ahead, skip)
    if N.under_attack() then return nil end   -- v8.91
    local mode, why, info = N.st_check(S, ahead, skip)
    if S.tell then tell_ctx(ctx, S.tell); S.tell = nil end
    if not mode then return nil end
    N.stealth_apply(ctx, mode, why)
    return N.st_after(S, ctx, mode, info, force)
end
-- from a walker's tick: 'wait' (stand still: casting), 'stop', or nil (walk on)
function N.stealth_jit(S, ctx, force, ahead, skip)
    if S.result == 'stop' then S.result = nil; return 'stop' end
    if not S.busy and N.under_attack() then return nil end   -- v8.91: a mob on you: no Sneak / Invisible
    if S.busy then return 'wait' end
    if AA_STAND and os.clock() < AA_STAND then return 'wait' end   -- v8.15: aa sneak / invis is using its item: stand still
    local mode, why, info = N.st_check(S, ahead, skip)
    if S.tell then tell_ctx(ctx, S.tell); S.tell = nil end
    if not mode then return nil end
    S.busy = true
    coroutine.schedule(function()
        N.stealth_apply(ctx, mode, why)
        S.result = N.st_after(S, ctx, mode, info, force)
        S.busy = nil
    end, 0)
    return 'wait'
end
-- ===========================================================================
-- v7.31 (Mark, 12-27: "I need it to NOT lock onto the mob until the mesh walk
-- navigates all the way to the mob, and is sure its the closest the mesh path
-- goes to the mob, and then target / pull / walk extra to the mob"):
--   * while aa farm runs, AA doesn't target a mob that's behind walls (its
--     mesh way from here has a corner). The farm walks the mesh way to it
--     (farm chase), and once the line to the mob is open (one straight leg,
--     the closest the way gets), AA targets / pulls / walks in. A mob that's
--     fighting or claimed (on you, too) is never held. nav.farm_mesh_first =
--     false: off.
--   * unstick: wedged (Oldton 07:48-10:57: 3 hours in a pocket off the mesh at
--     (34.7, -101.5), 32 give-ups) -- back along the way you came (the last
--     ~5y you walked: open by definition), then the way again.
-- ===========================================================================
N.TRAIL = {}
function N.trail_tick()
    if N.TRAIL_PAUSE then return end
    local now = os.clock()
    if now < (N.TRAIL_T or 0) then return end
    N.TRAIL_T = now + 0.25
    local me = windower.ffxi.get_mob_by_target('me')
    if not (me and me.x) then return end
    local T = N.TRAIL
    local q = T[#T]
    if q and (q.z0 ~= zone_id()) then for k = #T, 1, -1 do T[k] = nil end; q = nil end
    if not q or (me.x - q.x) ^ 2 + (me.y - q.y) ^ 2 >= 1 then
        T[#T + 1] = {x = me.x, y = me.y, z0 = zone_id()}
        if #T > 40 then table.remove(T, 1) end
    end
end
-- back along the trail `dist` yalms (in a coroutine). true = walked back
function aa_trail_back(dist, why)
    local me = windower.ffxi.get_mob_by_target('me')
    local T = N.TRAIL
    if not (me and me.x) or #T < 2 or not coroutine.running() then return false end
    local pts, acc, px, py, kmin = {}, 0, me.x, me.y, nil
    for k = #T, 1, -1 do
        local q = T[k]
        local d = math.sqrt((q.x - px) ^ 2 + (q.y - py) ^ 2)
        if d >= 0.8 then
            acc = acc + d
            pts[#pts + 1] = q
            px, py, kmin = q.x, q.y, k
            if acc >= (dist or 5) then break end
        end
    end
    if #pts == 0 then return false end
    dbg(string.format('unstick (%s): wedged at (%.1f, %.1f) -- back %.0fy along the way you came, then the way again.', tostring(why), me.x, me.y, acc))
    N.TRAIL_PAUSE = true
    local t0, i = os.clock(), 1
    while i <= #pts and os.clock() - t0 < 5 do
        me = windower.ffxi.get_mob_by_target('me')
        if not (me and me.x) then break end
        local q = pts[i]
        if (q.x - me.x) ^ 2 + (q.y - me.y) ^ 2 < 0.64 then i = i + 1
        else
            windower.ffxi.run(q.x - me.x, q.y - me.y)
            coroutine.sleep(0.1)
        end
    end
    windower.ffxi.run(false)
    for k = #T, kmin or (#T + 1), -1 do T[k] = nil end   -- walked back over: the trail ends here
    N.TRAIL_PAUSE = nil
    return true
end
-- set_target asks: hold this mob (behind walls, the farm walks there first)?
function aa_target_hold(t)
    local F = N.RF
    if not (F and F.on) or opt('farm_mesh_first') == false then return false end
    if not (aa_mesh_way and coroutine.running() and t and t.x) then return false end
    local p = windower.ffxi.get_player()
    if not p or p.status == 1 then return false end   -- engaged: AA decides
    if (t.claim_id or 0) ~= 0 or t.status == 1 then return false end   -- fighting / claimed: never held
    local d = t.distance and math.sqrt(t.distance) or 99
    if d <= 3.0 + (tonumber(t.model_size) or 2.0) then return false end
    N.TH = N.TH or {}
    local c = N.TH[t.id]
    local now = os.clock()
    if c and now - c.t < 2 and (c.x - t.x) ^ 2 + (c.y - t.y) ^ 2 < 4 then return c.hold end
    local cnt = 0
    for id, e in pairs(N.TH) do cnt = cnt + 1; if now - e.t > 60 then N.TH[id] = nil end end
    local w = aa_mesh_way(t.x, t.y, 'farm: is ' .. tostring(t.name) .. ' behind walls', t.z)
    local hold = (w and #w > 1) and true or false
    N.TH[t.id] = {t = os.clock(), x = t.x, y = t.y, hold = hold}
    if hold and not (c and c.hold) then
        N.rs_note(F, string.format('%s (%.0fy) is behind walls -- walking the mesh way to it first (%d legs), then AA targets and pulls.',
            tostring(t.name), d, #w))
    end
    return hold
end
-- ===========================================================================
-- v7.33 (Mark, 12-27: "next function, is the ability to get x y z from
-- another friend ... and then mesh nav to their location"):
--   aa nav <friend> (Shadow / Myth / Scrach / Vayne, nick or name or its
--   start): asks that character's AA by /tell where it is (zone, x, y, z,
--   moving or not), takes the trip there (warps / zones, as for any place)
--   and walks the PlayerNav mesh to them; while you go it asks again (or
--   watches them once they're in sight) and follows when they move. Ends
--   within 4y of them. aa nav stop ends it. Only friends (party.friends)
--   answer, and only to friends.
-- ===========================================================================
function N.friend_go(ctx, name, reply, force)
    local G = {name = name, ctx = ctx, t = os.clock(), force = force}
    N.FG = G
    local function go_code()
        local code = string.format('#n%d:%d:%d:%s', G.zone, math.floor(G.x + 0.5), math.floor(G.y + 0.5), name)
        local w = {code}
        if G.force then w[2] = 'force' end
        aa_nav_command(ctx, w, reply)
    end
    coroutine.schedule(function()
        reply(string.format('%s: asking %s where they are ...', my_name(), name))
        local a = aa_friend_pos and aa_friend_pos(name)
        if N.FG ~= G then return end
        if not a then
            N.FG = nil
            return reply(string.format('%s: no answer from %s (offline, or no AA running there).', my_name(), name))
        end
        G.zone, G.x, G.y = a.z, a.x, a.y
        reply(string.format('%s: %s is in %s at (%.0f, %.0f, z %.0f)%s -- going there.', my_name(), name, zname(a.z), a.x, a.y, a.h or 0,
            a.v == 1 and ', moving (I follow as they go)' or ''))
        go_code()
        while N.FG == G do
            coroutine.sleep(3)
            if N.FG ~= G then return end
            if os.clock() - G.t > 1200 then N.FG = nil; return reply(my_name() .. ': gave up going to ' .. name .. ' (20 min).') end
            local here = zone_id()
            local fm = windower.ffxi.get_mob_by_name and windower.ffxi.get_mob_by_name(name)
            local me = windower.ffxi.get_mob_by_target('me')
            if fm and fm.x and me and me.x and here == G.zone then
                local d = math.sqrt((fm.x - me.x) ^ 2 + (fm.y - me.y) ^ 2)
                if d <= 4 then
                    N.FG = nil
                    if N.MW then windower.ffxi.run(false); N.MW = nil end
                    N.seek = nil
                    return reply(string.format('%s: with %s (%.1fy).', my_name(), name, d))
                end
                if (fm.x - G.x) ^ 2 + (fm.y - G.y) ^ 2 > 16 or (not N.MW and d > 6) then   -- moved, or the walk ended short
                    G.x, G.y = fm.x, fm.y
                    pcall(N.mw_nm_start, name, here, fm.x, fm.y, ctx)
                end
            elseif os.clock() >= (G.ask_t or 0) and not N.cur then
                G.ask_t = os.clock() + (here == G.zone and 8 or 20)
                local b = aa_friend_pos and aa_friend_pos(name)
                if b and N.FG == G then
                    if b.z ~= G.zone then
                        G.zone, G.x, G.y = b.z, b.x, b.y
                        reply(string.format('%s: %s is in %s now -- going there.', my_name(), name, zname(b.z)))
                        go_code()
                    elseif here == b.z and ((b.x - G.x) ^ 2 + (b.y - G.y) ^ 2 > 36 or not N.MW) then
                        G.x, G.y = b.x, b.y
                        pcall(N.mw_nm_start, name, here, b.x, b.y, ctx)
                    end
                end
            end
        end
    end, 0)
end
-- v7.33 (Mark, 12-27: "If Master Leveled 30-50, can fight through 119 mobs or
-- below for nav. If ML less than 30, can fight through 115 mobs or below"):
-- your master level (char stats packet 0x061, byte 0x65)
function N.my_ml()
    if N.ML_T and os.clock() - N.ML_T < 60 then return N.ML end
    N.ML_T = os.clock()
    local ok, data = pcall(windower.packets.last_incoming, 0x061)
    if ok and type(data) == 'string' and #data >= 0x66 then N.ML = data:byte(0x66) end
    return N.ML
end
windower.register_event('incoming chunk', function(id, data)
    if id == 0x061 and #data >= 0x66 then N.ML, N.ML_T = data:byte(0x66), os.clock() end
end)
-- the first mob level that stops a trip with no Sneak / Invisible
function N.stealth_stop_at()
    local v = opt('stealth_stop_level')
    if tonumber(v) then return tonumber(v), nil end
    local p = windower.ffxi.get_player()
    local lv = p and tonumber(p.main_job_level) or 99
    local ml = N.my_ml() or 0
    local fight
    if lv < 99 then fight = math.min(tonumber(opt('stealth_fight_ml0')) or 115, lv)   -- below 99: mobs up to your level
    elseif ml >= 30 then fight = tonumber(opt('stealth_fight_ml30')) or 119
    else fight = tonumber(opt('stealth_fight_ml0')) or 115 end
    return fight + 1, string.format('%s%d, fights through lv %d', lv < 99 and 'lv ' or 'ML ', lv < 99 and lv or ml, fight)
end
function aa_zone_name(id) return zname(id) end   -- v7.33: aa where <friend> (aa_party.lua)
-- ===========================================================================
-- v7.41 (Mark, 12-27: "add fields for pop item for each nm ... if the nm pop
-- is a key item or a physical item ... track each nm pop item that mobs or
-- nms give/drop ... The goal of this would be to run a command such as
-- '//aa farm Glavoid Shells 50' and the farm function could build a plan"):
-- stage 1 -- the pop list (aa_pops.lua, built from the server project's data)
-- and the plan: aa pops <item | key item | NM> shows what drops it, how its
-- NM pops (??? spots, trade items, key items), what drops those, round and
-- round, with what you have (every bag, key items) and the order to go.
-- Read for one command and dropped -- nothing kept.
-- ===========================================================================
function N.pops_read()
    local path = windower.addon_path .. 'aa_pops.lua'
    local c = loadfile(path)
    if not c and aa_shops_fetch and not N.POPS_FETCHED then
        N.POPS_FETCHED = true
        pcall(aa_shops_fetch, 'pops', 'POPS', 'NM pop list')
        c = loadfile(path)
    end
    if not c then return nil end
    setfenv(c, {})
    local ok, txt = pcall(c)
    if not ok or type(txt) ~= 'string' then return nil end
    -- v7.45: lines of your own (an NM, a ??? spot, a drop the server data doesn't have), the
    -- same format, in data/pops_extra.lua (return [[ ... ]]); read after the list, so they add to it
    local xc = loadfile(windower.addon_path .. 'data/pops_extra.lua')
    if xc then
        setfenv(xc, {})
        local xok, xt = pcall(xc)
        if xok and type(xt) == 'string' then txt = txt .. '\n' .. xt end
    end
    -- v7.47: drops read from ffxidb (aa drops crawl), data/pops_web.lua
    local wc = loadfile(windower.addon_path .. 'data/pops_web.lua')
    if wc then
        setfenv(wc, {})
        local wok, wt = pcall(wc)
        if wok and type(wt) == 'string' then txt = txt .. '\n' .. wt end
    end
    local web = {}
    local P = {nm = {}, drop = {}, red = {}, iname = {}, kname = {}, by_item = {}, by_ki = {}}
    local function ids(s) local t = {}; for v in tostring(s or ''):gmatch('%d+') do t[#t + 1] = tonumber(v) end; return t end
    for line in txt:gmatch('[^\n]+') do
        local f = {}
        for v in (line .. '\t'):gmatch('([^\t]*)\t') do f[#f + 1] = v end
        if f[1] == 'N' then
            local pos = {}
            -- v8.49 (Mark, 12-29: "tefnet pop failed.. ??? on DB is wrong. I am at the correct
            -- ??? right now"): the server data gives x, height, z -- the map's y is the third
            -- number (Tefenet's ??? "-128,15,239" is at (-128, 239), not (-128, 15))
            for x, h, y in tostring(f[5] or ''):gmatch('(%-?%d+),(%-?%d+),(%-?%d+)') do pos[#pos + 1] = {x = tonumber(x), y = tonumber(y), z = tonumber(h)} end
            P.nm[#P.nm + 1] = {name = f[2], zone = tonumber(f[3]), qm = ids(f[4]), pos = pos, items = ids(f[6]), kis = ids(f[7])}
        elseif f[1] == 'D' or f[1] == 'W' then   -- v7.47: W = tracked drops (item:rate%)
            local d = {name = f[2], zone = tonumber(f[3]), nm = f[4] == '1', items = {}, kis = ids(f[6]), atma = ids(f[7])}
            for id, ch in tostring(f[5] or ''):gmatch('(%d+):([%w%.]+)') do d.items[#d.items + 1] = {id = tonumber(id), ch = ch} end
            if f[1] == 'W' then d.kis, d.atma, d.web = {}, {}, tonumber(f[6]) or true; web[#web + 1] = d
            else P.drop[#P.drop + 1] = d end
        elseif f[1] == 'R' then P.red[#P.red + 1] = {ws = f[2], skill = f[3], element = f[4], level = tonumber(f[5]), jobs = f[6]}
        elseif f[1] == 'I' then P.iname[tonumber(f[2])] = P.iname[tonumber(f[2])] or f[3]
        elseif f[1] == 'K' then P.kname[tonumber(f[2])] = f[3] end
    end
    -- v7.47: tracked drops take over the server's grades for the same mob; mobs not listed are added
    local at = {}
    for _, d in ipairs(P.drop) do at[d.name .. '|' .. tostring(d.zone)] = d end
    for _, w in ipairs(web) do
        local k = w.name .. '|' .. tostring(w.zone)
        local d = at[k]
        -- v7.53 (Mark, 12-27: "Yes please" -- tracked rates from a handful of kills
        -- aren't trusted): from nav.drops_min_kills (25) tracked kills the rate takes
        -- over; fewer: the server's grade stays, the tracked rate is shown beside it
        local kills = tonumber(w.web) or 0
        local enough = kills >= (tonumber(opt('drops_min_kills')) or 25)
        for _, it in ipairs(w.items) do it.kills = kills end
        if d then
            local pos = {}
            for i, it in ipairs(d.items) do pos[it.id] = i end
            for _, it in ipairs(w.items) do
                local o = pos[it.id] and d.items[pos[it.id]]
                if o then
                    o.kills = kills
                    if enough then o.ch = it.ch else o.tr = tonumber(it.ch) end
                else d.items[#d.items + 1] = it end
            end
            d.web = w.web
        else P.drop[#P.drop + 1] = w; at[k] = w end
    end
    for _, d in ipairs(P.drop) do
        for _, it in ipairs(d.items) do local l = P.by_item[it.id] or {}; l[#l + 1] = {d = d, ch = it.ch, tr = it.tr, kills = it.kills}; P.by_item[it.id] = l end
        for _, k in ipairs(d.kis) do local l = P.by_ki[k] or {}; l[#l + 1] = {d = d}; P.by_ki[k] = l end
    end
    return P
end
function N.pops_pretty(key)
    return (tostring(key or '?'):gsub('_', ' '):gsub('(%a)([%w\']*)', function(a, b) return a:upper() .. b end))
end
function N.pops_norm(s) return (tostring(s or ''):lower():gsub('[^%w]', '')) end
-- what you have: item id -> {total, where = 'inventory 1, safe 2'}; key items set
function N.pops_have()
    local items, kis = {}, {}
    for bag, b in pairs(windower.ffxi.get_items() or {}) do
        if type(b) == 'table' and bag ~= 'temporary' and bag ~= 'treasure' then
            for i = 1, (tonumber(b.max) or 80) do
                local x = b[i]
                if type(x) == 'table' and (x.id or 0) > 0 and x.id ~= 65535 then
                    local e = items[x.id] or {n = 0, bags = {}}
                    e.n = e.n + (x.count or 1)
                    e.bags[bag] = (e.bags[bag] or 0) + (x.count or 1)
                    items[x.id] = e
                end
            end
        end
    end
    for _, id in ipairs((windower.ffxi.get_key_items and windower.ffxi.get_key_items()) or {}) do kis[id] = true end
    return items, kis
end
-- aa pops <thing>: the plan
function N.pops_plan(P, q, items, kis, only)   -- v7.47: only = the source picked (normalized name)
    local nq = N.pops_norm(q)
    local nqs = nq:gsub('s$', '')
    local kind, id, nmname
    for i, k in pairs(P.iname) do local nk = N.pops_norm(k); if nk == nq or nk == nqs then kind, id = 'item', i end end
    if not kind then for k, key in pairs(P.kname) do local nk = N.pops_norm(key); if nk == nq or nk == nqs then kind, id = 'ki', k end end end
    if not kind then
        for _, n in ipairs(P.nm) do if N.pops_norm(n.name) == nq then kind, nmname = 'nm', n.name end end
        for _, d in ipairs(P.drop) do if d.nm and N.pops_norm(d.name) == nq then kind, nmname = 'nm', d.name end end
    end
    if not kind then   -- part of a name
        for i, k in pairs(P.iname) do if N.pops_norm(k):find(nqs, 1, true) then kind, id = 'item', i; break end end
    end
    if not kind then return nil end
    local lines, order, seen, steps = {}, {}, {}, {}   -- v7.43: steps = the order as data (the pop farm walks it)
    local function add(depth, s) lines[#lines + 1] = string.rep('  ', depth) .. s end
    local RANK = {A = 1, VC = 2, C = 3, U = 4, R = 5, VR = 6, SR = 7, UR = 8}
    local CHN = {A = 'always', VC = 'very common', C = 'common', U = 'uncommon', R = 'rare', VR = 'very rare', SR = 'super rare', UR = 'ultra rare'}
    local function have_item(i)
        local e = items[i]
        if not e then return 'none' end
        local w = {}
        for b, n in pairs(e.bags) do w[#w + 1] = b .. ' ' .. n end
        table.sort(w)
        return string.format('have %d: %s', e.n, table.concat(w, ', '))
    end
    local nm_step, item_step
    nm_step = function(name, zone, depth)
        local key = 'nm:' .. name
        if seen[key] then add(depth, N.pops_pretty(name) .. ': see above.'); return end
        seen[key] = true
        local pop
        for _, n in ipairs(P.nm) do if n.name == name and (not zone or n.zone == zone) then pop = n; break end end
        if not pop then
            add(depth, string.format('%s (%s): not popped -- it spawns on its own (aa farm %s camps it).', N.pops_pretty(name), zname(zone or 0), N.pops_pretty(name)))
            order[#order + 1] = 'kill ' .. N.pops_pretty(name) .. ' (spawns on its own)'
            steps[#steps + 1] = {k = 'camp', mob = name, zone = zone}
            return
        end
        local where = pop.pos[1] and string.format('??? at (%d, %d, %d)%s', pop.pos[1].x, pop.pos[1].y, pop.pos[1].z,
            #pop.pos > 1 and string.format(' (+%d more spot%s)', #pop.pos - 1, #pop.pos == 2 and '' or 's') or '') or '??? (spot not known)'
        add(depth, string.format('%s (%s): pops at %s', N.pops_pretty(name), zname(pop.zone), where))
        for _, k in ipairs(pop.kis) do
            local ok = kis[k]
            add(depth + 1, string.format('key item %s: %s', N.pops_pretty(P.kname[k]), ok and 'HAVE' or 'MISSING'))
            if not ok then
                local src = P.by_ki[k] or {}
                if #src == 0 then add(depth + 2, '(no known source)') end
                for _, s in ipairs(src) do
                    add(depth + 2, string.format('<- %s drops it (key item: 20%%, red proc: always)', N.pops_pretty(s.d.name)))
                    nm_step(s.d.name, s.d.zone, depth + 3)
                end
            end
        end
        for _, i in ipairs(pop.items) do
            local e = items[i]
            add(depth + 1, string.format('trade %s: %s%s', N.pops_pretty(P.iname[i]), e and 'HAVE' or 'MISSING', e and (' (' .. have_item(i) .. ')') or ''))
            if not e then item_step(i, depth + 2, true) end
        end
        order[#order + 1] = string.format('pop %s at its ??? (%s)', N.pops_pretty(name), zname(pop.zone))
        steps[#steps + 1] = {k = 'pop', nm = name, zone = pop.zone, pop = pop}
    end
    item_step = function(i, depth, quiet)
        local key = 'item:' .. i
        if seen[key] then add(depth, N.pops_pretty(P.iname[i]) .. ': see above.'); return end
        seen[key] = true
        if not quiet then add(depth, string.format('%s (%s)', N.pops_pretty(P.iname[i]), have_item(i))) end
        local src = {}
        for _, s in ipairs(P.by_item[i] or {}) do src[#src + 1] = s end
        table.sort(src, function(a, b) return N.pop_pct(a.ch, a.kills) > N.pop_pct(b.ch, b.kills) end)   -- v7.47: tracked % or the grade's ~%
        if only and depth == 0 then
            local keep = {}
            for _, s in ipairs(src) do if N.pops_norm(s.d.name) == only then keep[#keep + 1] = s end end
            if #keep > 0 then src = keep end
        end
        if #src == 0 then add(depth + 1, '(no known source)') end
        local shown = {}
        for _, s in ipairs(src) do
            if not shown[s.d.name] and #shown < 3 then
                shown[s.d.name] = true
                shown[#shown + 1] = true
                add(depth + 1, string.format('<- %s%s drops it (%s)', N.pops_pretty(s.d.name), s.d.nm and ' (NM)' or '', N.pop_rate_txt(s.ch, s.tr, s.kills)))
                if s.d.nm then nm_step(s.d.name, s.d.zone, depth + 2)
                else
                    order[#order + 1] = string.format('kill %s (%s) for %s', N.pops_pretty(s.d.name), zname(s.d.zone), N.pops_pretty(P.iname[i]))
                    steps[#steps + 1] = {k = 'kill', mob = s.d.name, zone = s.d.zone, item = i}
                end
            end
        end
    end
    if kind == 'item' then item_step(id, 0)
    elseif kind == 'ki' then
        add(0, string.format('key item %s: %s', N.pops_pretty(P.kname[id]), kis[id] and 'HAVE' or 'MISSING'))
        for _, s in ipairs(P.by_ki[id] or {}) do add(1, '<- ' .. N.pops_pretty(s.d.name) .. ' drops it (20%, red proc: always)'); nm_step(s.d.name, s.d.zone, 2) end
    else nm_step(nmname, nil, 0) end
    -- v7.44 (Mark, 12-27: "since we may have to wait 15m for a repop of those
    -- NMs, start with that NM"): NMs that spawn on their own go first (their
    -- respawn wait is the long part); the rest keeps its order
    if #steps == #order then
        local o2, s2 = {}, {}
        for pass = 1, 2 do
            for k, s in ipairs(steps) do
                if (s.k == 'camp') == (pass == 1) then o2[#o2 + 1], s2[#s2 + 1] = order[k], s end
            end
        end
        order, steps = o2, s2
    end
    return lines, order, steps, kind, id
end
function aa_pops_command(ctx, words, reply)
    local q = table.concat(words or {}, ' '):gsub('^%s+', ''):gsub('%s+$', '')
    q = q:gsub('%s+%d+$', '')   -- a count (aa farm <item> 50) isn't part of the name
    if q == '' then return reply(my_name() .. ': aa pops <item | key item | NM> -- what drops it, how its NM pops, what you have, the order to go.') end
    local P = N.pops_read()
    if not P then return reply(my_name() .. ': the pop list (aa_pops.lua) is missing -- aa update.') end
    local items, kis = N.pops_have()
    local lines, order = N.pops_plan(P, q, items, kis)
    if not lines then return reply(string.format('%s: "%s" is not in the pop list (NMs popped at a ???, their pop items / key items, NM drops).', my_name(), q)) end
    reply(string.format('%s: plan for %s --', my_name(), q))
    for _, l in ipairs(lines) do reply(l) end
    if #order > 0 then
        reply('Order:')
        for k, o in ipairs(order) do reply(string.format('  %d. %s', k, o)) end
    end
end
-- ===========================================================================
-- v7.42 (Mark, 12-27: "The farm plan would also know which mobs need to be red
-- proced to increase drop rate for the key items ... equip lvl 1 weapons and
-- related red proc WS ... A tracking system to tell if red proc worked. If it
-- worked, switch to main weapons for fast kill. If not, move to next red proc
-- WS/weapon ... try to go through each red proc WS twice"; "AA equips is
-- fine"; "it will depend, so it needs to be flexible"):
--   In Abyssea, on an NM that drops key items (the pop list), AA red procs it:
--   for your main job, every red proc weapon skill you have a weapon for (the
--   lowest damage one in your bags), each twice: AA equips the weapon
--   (GearSwap's weapon slots paused), waits for TP, uses the WS and watches
--   for the red stagger (the NM's action, animation 1806). Staggered: your
--   weapons back on, GearSwap back, normal fight. All tried and none took: the
--   same. aa redproc (what you'd use on this job), aa redproc on / off,
--   aa redproc now (on this target, anywhere). nav.redproc = false: off.
-- ===========================================================================
-- ===========================================================================
-- v7.43 (Mark, 12-27: "Trusts for Red Procing need to NOT do dmg, so Monbureau,
-- Apruru, Cornellia, or other trusts that don't do dmg" / "It needs to equip
-- the weapon before battle, or before a hit, because if we hit the NMs with
-- non-lvl 1 weapons they will take too much dmg and possibly die before I can
-- red proc" / "please do each one once, then go back and do each one a second
-- time" / "//aa redproc should list red proc stuff for MAIN and sub job"):
--   * the low-level weapon goes on the moment AA targets the NM (before the
--     pull or the first swing) and the sub slot is emptied (no off-hand hits);
--     a pop farm puts it on before it pops the NM
--   * order: every weapon skill once, then every one a second time
--   * main AND sub job: a WS counts when either job has it and your skill in
--     its weapon is at its level (the weapon itself is one your main job can
--     equip); aa redproc names the sub jobs that give the most
--   * in Abyssea AA calls only Trusts that do no damage (nav.redproc_trusts:
--     true = the list below, a list of your own, false = your usual group)
-- ===========================================================================
N.RP_JOB = {war = 1, mnk = 2, whm = 3, blm = 4, rdm = 5, thf = 6, pld = 7, drk = 8, bst = 9, brd = 10, rng = 11, sam = 12,
    nin = 13, drg = 14, smn = 15, blu = 16, cor = 17, pup = 18, dnc = 19, sch = 20, geo = 21, run = 22}
N.RP_SKILL = {dagger = 2, sword = 3, great_sword = 4, axe = 5, great_axe = 6, scythe = 7, polearm = 8, katana = 9,
    great_katana = 10, club = 11, staff = 12}
N.RP_WSNAME = {seraph_blade = 'Seraph Blade', seraph_strike = 'Seraph Strike', tachi_koki = 'Tachi: Koki', sunburst = 'Sunburst',
    energy_drain = 'Energy Drain', blade_ei = 'Blade: Ei', shadow_of_death = 'Shadow of Death', red_lotus_blade = 'Red Lotus Blade',
    earth_crusher = 'Earth Crusher', cyclone = 'Cyclone', tachi_jinpu = 'Tachi: Jinpu', freezebite = 'Freezebite', raiden_thrust = 'Raiden Thrust'}
N.RP_BAGS = {[0] = 'inventory', [8] = 'wardrobe', [10] = 'wardrobe2', [11] = 'wardrobe3', [12] = 'wardrobe4', [13] = 'wardrobe5',
    [14] = 'wardrobe6', [15] = 'wardrobe7', [16] = 'wardrobe8'}
N.ABYSSEA_ZONES = {[15] = true, [45] = true, [132] = true, [215] = true, [216] = true, [217] = true, [218] = true, [253] = true, [254] = true, [255] = true}
-- Trusts that do no damage (healers / support that stay back, and the ones that only buff)
N.RP_TRUST_DEF = {'Monberaux', 'Apururu (UC)', 'Koru-Moru', 'Joachim', 'Sakura'}   -- v8.19: Mark's list (the job's 'redproc' set comes first)
-- the 13 red proc weapon skills (kept; the rest of the pop list is dropped after reading)
function N.rp_red()
    if not N.RP_RED then
        local P = N.pops_read()
        if not P then return {} end
        N.RP_RED = P.red
    end
    return N.RP_RED
end
-- the Abyssea NMs here that drop key items (normalized names), built once per zone
function N.rp_worth_set()
    local z = zone_id()
    local W = N.RP_WSET
    if W and W.zone == z then return W.set end
    W = {zone = z, set = {}}
    if N.ABYSSEA_ZONES[z] then
        local P = N.pops_read()
        for _, d in ipairs(P and P.drop or {}) do
            if d.zone == z and #d.kis > 0 then W.set[N.pops_norm(d.name)] = true end
        end
        if not N.RP_RED and P then N.RP_RED = P.red end
    end
    N.RP_WSET = W
    return W.set
end
function N.rp_worth(t)
    if not (t and t.name) then return false end
    if N.rp_worth_set()[N.pops_norm(t.name)] ~= true then return false end
    -- v8.69 (Mark, 12-29 03:33: "its using Red Proc stuff on Glavoid, when its physical drops
    -- I need"): red proc raises key item drops only -- during aa farm, only on an NM whose
    -- key items you don't have yet (Glavoid: its key items held / not wanted -> full damage)
    local PF = N.PF
    if PF and PF.on then
        if PF.kind == 'item' and PF.P and PF.P.by_item then   -- the NM that drops the item you farm: its drop, full damage
            for _, s in ipairs(PF.P.by_item[PF.id] or {}) do
                if s.d and N.pops_norm(s.d.name) == N.pops_norm(t.name) then return false end
            end
        end
        return N.rp_need_ki(t.name)
    end
    return true
end
function N.rp_need_ki(name)
    N.RP_NEED = N.RP_NEED or {}
    local c = N.RP_NEED[name]
    if c and os.clock() - c.t < 60 then return c.v end
    local v = false
    local P = N.pops_read()
    local z = zone_id()
    local nn = N.pops_norm(name)
    for _, d in ipairs(P and P.drop or {}) do
        if d.zone == z and N.pops_norm(d.name) == nn then
            for _, ki in ipairs(d.kis or {}) do if not has_ki(ki) then v = true end end
        end
    end
    N.RP_NEED[name] = {t = os.clock(), v = v}
    dbg(string.format('redproc: %s -- %s', name, v and 'a key item you lack: red proc' or 'no key item you lack: full damage'))
    return v
end
-- the WS for a job pair: ok (main or sub has it, skill reached), by ('WAR' / 'THF sub'), why
function N.rp_ws_ok(r, job, sub, skills)
    local jobs = ',' .. tostring(r.jobs) .. ','
    local bym = jobs:find(',' .. job .. ',', 1, true)
    local bys = sub ~= '' and jobs:find(',' .. sub .. ',', 1, true)
    if not bym and not bys then
        return false, nil, string.format('not a %s/%s weapon skill (%s)', job:upper(), sub:upper(), tostring(r.jobs):upper():gsub(',', ' '))
    end
    local have = tonumber(skills and skills[r.skill])
    if have and r.level and have < r.level then
        return false, nil, string.format('%s skill %d, needs %d', N.pops_pretty(r.skill), have, r.level)
    end
    return true, bym and job:upper() or (sub:upper() .. ' sub')
end
-- your weapons for each red proc WS: {ws, name, skill, by, weapon = {id, bag, slot, name, lv, dmg} | nil, why}
function N.rp_plan()
    local p = windower.ffxi.get_player()
    if not p then return {} end
    local job = tostring(p.main_job or ''):lower()
    local sub = tostring(p.sub_job or ''):lower()
    local lv = tonumber(p.main_job_level) or 99
    local best, elsewhere = {}, {}
    local all = windower.ffxi.get_items() or {}
    for bag, b in pairs(all) do
        if type(b) == 'table' and bag ~= 'temporary' and bag ~= 'treasure' then
            local bid
            for k, v in pairs(N.RP_BAGS) do if v == bag then bid = k end end
            for i = 1, (tonumber(b.max) or 80) do
                local x = b[i]
                if type(x) == 'table' and (x.id or 0) > 0 and x.id ~= 65535 then
                    local it = aa_item and aa_item(x.id)
                    local sk = it and tonumber(it.skill)
                    if sk and sk >= 2 and sk <= 12 and it.slots and (it.slots[0] or it.slots['0']) then
                        local okjob = not it.jobs or it.jobs[N.RP_JOB[job]] or it.jobs[tostring(N.RP_JOB[job])]
                        local ilv = tonumber(it.level) or 1
                        if okjob and ilv <= lv then
                            local w = {id = x.id, bag = bid, bagname = bag, slot = i, name = it.en or tostring(x.id), lv = ilv, dmg = tonumber(it.damage) or 999}
                            local into = bid and best or elsewhere
                            local cur = into[sk]
                            if not cur or w.dmg < cur.dmg or (w.dmg == cur.dmg and w.lv < cur.lv) then into[sk] = w end
                        end
                    end
                end
            end
        end
    end
    local out = {}
    for _, r in ipairs(N.rp_red()) do
        local e = {ws = r.ws, name = N.RP_WSNAME[r.ws] or N.pops_pretty(r.ws), skill = r.skill, level = r.level,
                   element = N.RP_ELEM[r.ws] or r.element}   -- v8.57
        local ok, by, why = N.rp_ws_ok(r, job, sub, p.skills)
        e.by = by
        if not ok then e.why = why
        else
            local sk = N.RP_SKILL[r.skill]
            e.weapon = sk and best[sk]
            if not e.weapon then
                local o = sk and elsewhere[sk]
                e.why = o and string.format('%s is in your %s (move it to inventory / a wardrobe)', o.name, o.bagname)
                    or string.format('no %s %s can equip -- any low-level one does', N.pops_pretty(r.skill), job:upper())
            end
        end
        out[#out + 1] = e
    end
    -- v8.43 (Mark, 12-29: "I prefer to do Dagger Ws (cyclone), 2nd dagger ws, sword 1,
    -- sword 2, Great sword, scythe, Pole, club, staff1, staff2. In that order"):
    -- nav.redproc_order (names, comma separated) sets the order; the rest go last
    local ord, rank = tostring(opt('redproc_order') or N.RP_ORDER), {}
    local n = 0
    for w in ord:gmatch('[^,]+') do
        n = n + 1
        rank[(w:lower():gsub('[^%a]+', '_'):gsub('^_+', ''):gsub('_+$', ''))] = n
    end
    for i, e in ipairs(out) do e.i0 = i end
    table.sort(out, function(a, b)
        local ra, rb = rank[a.ws] or 100 + a.i0, rank[b.ws] or 100 + b.i0
        return ra < rb
    end)
    return out
end
N.RP_ORDER = 'cyclone,energy_drain,red_lotus_blade,seraph_blade,freezebite,shadow_of_death,raiden_thrust,seraph_strike,sunburst,earth_crusher,blade_ei,tachi_jinpu,tachi_koki'
-- the sub jobs that give your main job the most red proc WS (skill you have now)
function N.rp_subs()
    local p = windower.ffxi.get_player()
    if not p then return nil end
    local job = tostring(p.main_job or ''):lower()
    local cnt, top = {}, 0
    for sj in pairs(N.RP_JOB) do
        if sj ~= job then
            local n = 0
            for _, r in ipairs(N.rp_red()) do
                local jobs = ',' .. tostring(r.jobs) .. ','
                local have = tonumber(p.skills and p.skills[r.skill]) or 0
                if (jobs:find(',' .. job .. ',', 1, true) or jobs:find(',' .. sj .. ',', 1, true)) and have >= (r.level or 0) and have > 0 then n = n + 1 end
            end
            cnt[sj] = n
            if n > top then top = n end
        end
    end
    local list = {}
    for sj, n in pairs(cnt) do if n == top then list[#list + 1] = sj:upper() end end
    table.sort(list, function(a, b) if a == 'THF' then return true elseif b == 'THF' then return false end return a < b end)
    return list, top, #N.rp_red()
end
-- v8.42: "great_sword" -> "Great Sword"
function N.rp_skname(s)
    return (tostring(s or '?'):gsub('_', ' '):gsub('(%a)(%a*)', function(a, b) return a:upper() .. b end))
end
function N.rp_equip(slot, w)   -- slot 0 main, 1 sub, 2 range, 3 ammo
    if w then windower.ffxi.set_equip(w.slot, slot, w.bag) else windower.ffxi.set_equip(0, slot, 0) end
end
function N.rp_restore(R, why)
    if not R or R.restored then return end
    R.restored = true
    for slot = 0, 3 do
        local o = R.orig and R.orig[slot]
        if o and (o.slot or 0) > 0 then windower.ffxi.set_equip(o.slot, slot, o.bag) end
    end
    if R.gs_off then windower.send_command('gs enable main sub range ammo') end
    N.rp_dress(R)   -- v8.19: armor taken off for the red proc back on
    -- v8.73: armor a red proc before a reload took off (GearSwap keeps its "disable") freed too
    windower.send_command('gs enable head body hands legs feet')
    if N.used then N.used['@rp_on'] = 0; pcall(save_char) end
    if why then dbg('redproc: ' .. why .. ' -- your weapons back on.') end
end
-- v8.73: AA (re)loaded with a red proc left half done -- your weapons and armor back
-- v8.75 (Mark, 12-29 03:48: "when the script is loaded ... the body piece, head piece, and
-- those things aren't locked out of gear swap"): every load frees the slots a red proc
-- locks in GearSwap (weapons, head, body, hands, legs, feet), half done or not
coroutine.schedule(function()
    if N.RP then return end
    if not (N.used and N.used['@rp_on'] == 1) then
        windower.send_command('gs enable main sub range ammo head body hands legs feet')
        return
    end
    for slot = 0, 3 do
        local i, b = N.used['@w' .. slot .. 'i'] or 0, N.used['@w' .. slot .. 'b'] or 0
        if i > 0 then windower.ffxi.set_equip(i, slot, b) end
    end
    windower.send_command('gs enable main sub range ammo head body hands legs feet')
    N.used['@rp_on'] = 0
    pcall(save_char)
    windower.add_to_chat(207, '[AA] a red proc was left half done before the reload -- your weapons and armor are back on.')
end, 10)
function N.rp_say(R, msg)
    dbg(msg)
    if R and R.reply then R.reply(msg) else windower.add_to_chat(207, '[AA] ' .. msg) end
end
-- start a red proc on <mob> (id may be nil: an NM about to be popped, bound by name when it shows):
-- the first low-level weapon goes on now, the sub slot is emptied
function N.rp_begin(mobid, mname)
    local p = windower.ffxi.get_player()
    if not p then return nil end
    local plan = N.rp_plan()
    do   -- v8.55: the weapon skill that procced this NM before goes first
        local wk = N.learned and mname and N.learned['rpwk:' .. tostring(mname)]
        if wk then
            for k, e in ipairs(plan) do
                if e.name == wk and e.weapon then table.remove(plan, k); table.insert(plan, 1, e); break end
            end
        end
    end
    local tries = {}
    for pass = 1, 2 do   -- v7.43: one pass over them all, then a second
        for _, e in ipairs(plan) do if e.weapon then tries[#tries + 1] = e end end
    end
    if #tries == 0 then
        tell_ctx(N.RP_CTX, string.format('%s: %s drops key items -- no red proc weapon for %s/%s in your inventory / wardrobes (aa redproc).',
            my_name(), tostring(mname), tostring(p.main_job), tostring(p.sub_job)))
        return nil
    end
    if N.RP and not N.RP.restored then N.rp_restore(N.RP, 'new red proc') end
    local eq = (windower.ffxi.get_items() or {}).equipment or {}
    local R = {mob = mobid, mname = mname, tries = tries, k = 1, orig = {}, reply = N.RP_REPLY, t0 = os.clock()}
    for slot, key in pairs({[0] = 'main', [1] = 'sub', [2] = 'range', [3] = 'ammo'}) do
        R.orig[slot] = {slot = eq[key], bag = eq[key .. '_bag']}
    end
    -- v8.73 (Mark, 12-29 03:45: "after Adze died, it didn't put my normal equipment back on
    -- ... including it didn't put on the strong weapons back"): after a reload in the middle
    -- of a red proc the "weapons to put back" were the red proc weapon itself. Your real
    -- weapons are kept on disk (data/nav_<you>.lua) when a red proc starts with them on,
    -- and used whenever the weapon on now is a red proc one
    local on_rp = false
    for _, e in ipairs(tries) do
        if e.weapon and e.weapon.slot == eq.main and e.weapon.bag == eq.main_bag then on_rp = true end
    end
    if N.used then
        if not on_rp and (eq.main or 0) > 0 then
            for slot = 0, 3 do
                N.used['@w' .. slot .. 'i'] = tonumber(R.orig[slot].slot) or 0
                N.used['@w' .. slot .. 'b'] = tonumber(R.orig[slot].bag) or 0
            end
        elseif on_rp and (N.used['@w0i'] or 0) > 0 then
            for slot = 0, 3 do R.orig[slot] = {slot = N.used['@w' .. slot .. 'i'] or 0, bag = N.used['@w' .. slot .. 'b'] or 0} end
            dbg('redproc: a red proc weapon was already on -- your weapons from before are the ones put back.')
        end
        N.used['@rp_on'] = 1
        pcall(save_char)
    end
    N.RP = R
    R.gs_off = true
    windower.send_command('gs disable main sub range ammo')
    N.rp_equip(0, tries[1].weapon)
    coroutine.schedule(function() if N.RP == R and not R.restored then N.rp_equip(1, nil) end end, 0.6)
    R.eq_t = os.clock() + 1.5
    local names = {}
    for k = 1, #tries / 2 do names[#names + 1] = tries[k].name end
    N.rp_say(R, string.format('%s: red proc on %s -- %s on before the fight; then %s (each once, then a second time), then main weapons.',
        my_name(), tostring(mname), tries[1].weapon.name, table.concat(names, ', ')))
    return R
end
-- the NM staggered (red): from the action event
function N.rp_action(act)
    local R = N.RP
    if not (R and R.mob and act and act.actor_id == R.mob) then return end
    -- v8.44: a WS while the NM readies a TP move or casts can't proc (BG Wiki red proc
    -- guide: "neither casting nor preparing a TP move") -- held until it is done
    local cat = tonumber(act.category)
    if R.fired_t and os.clock() - R.fired_t < 6 then   -- v8.48: retail proc check
        local a1 = act.targets and act.targets[1] and act.targets[1].actions and act.targets[1].actions[1]
        dbg(string.format('redproc watch: %s action cat %s param %s -> target %s, anim %s, msg %s.', tostring(R.mname), tostring(cat), tostring(act.param),
            tostring(act.targets and act.targets[1] and act.targets[1].id), tostring(a1 and a1.animation), tostring(a1 and a1.message)))
    end
    -- v8.56 (Mark, 12-29 02:40: "looking at the red proc attempt at Ironclad, are we WSing at
    -- the wrong time.. it seems like its holding the action a bit.. and using the WS right
    -- when the mob is doing someting"): Ironclad Sunderer's plain swings come as category 11
    -- (no "readies" first: anim 1815 / 1816, every few seconds), and each one held the WS
    -- another 3 s -- so it went off as the next swing came. Only a move AA saw it ready
    -- (category 7) or a spell it saw start (category 8) holds the WS, until it lands + 3 s.
    if cat == 7 or cat == 8 then
        if tonumber(act.param) == 28787 then R.busy_t, R.readying = nil, nil
        else R.busy_t, R.readying = os.clock() + 8, true end
    elseif (cat == 11 or cat == 4) and R.readying then
        -- v8.55: Assailer Chariot, 12-29: Earth Crusher 1 s after Discoid (try 10) did nothing,
        -- 3 s after Discoid (try 20) staggered it -- wait nav.redproc_after_move (3) s
        R.busy_t, R.readying = os.clock() + (tonumber(opt('redproc_after_move')) or 3), nil
    end
    for _, tg in ipairs(act.targets or {}) do
        for _, a in ipairs(tg.actions or {}) do
            local an = tonumber(a.animation)
            if an == 1806 or an == 1807 or an == 1808 or an == 1946 then
                local col = ({[1806] = 'red', [1807] = 'yellow', [1808] = 'blue', [1946] = 'white'})[an]
                if col == 'red' and not R.procd then
                    R.procd, R.done = true, true
                    N.rp_learn(R)   -- v8.55
                    N.rp_say(R, string.format('%s: RED PROC on %s with %s (try %d) -- key item drop chance up; main weapons back on.',
                        my_name(), tostring(R.mname), tostring(R.last_ws), R.k or 0))
                else dbg(string.format('redproc: %s staggered (%s).', tostring(R.mname), col)) end
            end
        end
    end
end
windower.register_event('action', function(act) if N.RP then pcall(N.rp_action, act) end end)
-- v8.57 (Mark, 12-29 02:45: "okay, i have the abyssite of discernment now"): with it the
-- game says in chat which element the NM's weapon skill weakness is. A "fiend" line that
-- names an element and weapon skills while a red proc runs -> the untried weapon skills of
-- that element go next (both rounds). Every "fiend" line in a red proc goes to the debug
-- log, to pin down the exact retail wording.
N.RP_ELEM = {sunburst = 'light,dark', energy_drain = 'dark'}   -- the server data leaves these blank
N.RP_ELEM_WORDS = {{'lightning', 'thunder'}, {'thunder', 'thunder'}, {'fire', 'fire'}, {'ice', 'ice'}, {'wind', 'wind'},
    {'earth', 'earth'}, {'water', 'water'}, {'light', 'light'}, {'darkness', 'dark'}, {'dark', 'dark'}}   -- v8.71: retail says "darkness"
function N.rp_hint_text(s)
    local R = N.RP
    if not (R and not R.restored and not R.done) then return end
    local low = tostring(s or ''):lower()
    if not low:find('fiend', 1, true) then return end
    dbg('redproc chat: ' .. tostring(s))
    if not (low:find('weapon skill', 1, true) or low:find('weaponskill', 1, true)) then return end
    if low:find('staggers', 1, true) then return end
    for _, w in ipairs(N.RP_ELEM_WORDS) do
        if low:find('%f[%a]' .. w[1] .. '%f[%A]') then
            if R.hint ~= w[2] then
                R.hint, R.hint_done = w[2], nil
                dbg('redproc: hint -- ' .. w[2] .. ' weapon skills.')
            end
            return
        end
    end
end
windower.register_event('incoming text', function(original) if N.RP then pcall(N.rp_hint_text, original) end end)
windower.register_event('incoming text', function(original)   -- v8.72: the WS didn't go off
    local R = N.RP
    if not (R and R.fired_t and os.clock() - R.fired_t < 3) then return end
    local s = tostring(original or '')
    if s:find('nable to use weapon skill', 1, true) then R.ws_failed = true; dbg('redproc: the WS did not go off (' .. s .. ') -- the same one again.') end
end)
-- v8.65 (Mark, 12-29 03:13: "once we get the 'The fiend appears vulnerable to elemental
-- weapon skills', should we keep trying all of them, or only try the relevant ones we can
-- do several more times... then kill with full DMG if that doesn't proc (its probably the
-- WSs I don't have)"): the hint names the element ("...vulnerable to wind elemental weapon
-- skills!", Alectryon 03:08:37) -- from then on only your weapon skills of that element,
-- nav.redproc_hint_tries (4) more times each; none of yours (or none took): full damage
function N.rp_hint_apply(R)
    if not R.hint or R.hint_done == R.hint then return end
    R.hint_done = R.hint
    local function has(e) return (',' .. tostring(e.element or '') .. ','):find(',' .. R.hint .. ',', 1, true) ~= nil end
    local mine, seen = {}, {}
    for _, e in ipairs(R.tries) do
        if has(e) and not seen[e.name] then seen[e.name] = true; mine[#mine + 1] = e end
    end
    -- v9.01 (Mark, 12-29 14:48: "lets cap the total tries with each weakness WS to 3, including
    -- the ones done before the weakness was known"): the tries already made count
    local done = {}
    for k = 1, (R.k or 1) - 1 do local e = R.tries[k]; if e then done[e.name] = (done[e.name] or 0) + 1 end end
    local missing = {}
    for _, r in ipairs(N.rp_red()) do
        local el = N.RP_ELEM[r.ws] or r.element
        local nm = N.RP_WSNAME[r.ws] or N.pops_pretty(r.ws)
        if (',' .. tostring(el or '') .. ','):find(',' .. R.hint .. ',', 1, true) and not seen[nm] then missing[#missing + 1] = nm end
    end
    for k = #R.tries, R.k, -1 do R.tries[k] = nil end
    if #mine == 0 then
        N.rp_say(R, string.format('abyssite hint: %s weapon skills -- %s, none of them yours: killing it at full damage.', R.hint,
            #missing > 0 and table.concat(missing, ' / ') or 'nothing'))
        return
    end
    -- v8.72: Energy Drain last (no damage -- "0 MP drained from the Adze")
    table.sort(mine, function(a, b) return (a.name == 'Energy Drain' and 1 or 0) < (b.name == 'Energy Drain' and 1 or 0) end)
    local n = tonumber(opt('redproc_hint_tries')) or 3   -- v9.01: 3 in all for each (was 4 more)
    local names, cnt, more = {}, {}, 0
    for _, e in ipairs(mine) do names[#names + 1] = e.name; cnt[e.name] = math.min(done[e.name] or 0, n) end
    for r = 1, n do
        for _, e in ipairs(mine) do
            if (done[e.name] or 0) < r then R.tries[#R.tries + 1] = e; more = more + 1 end
        end
    end
    R.hint_names, R.hint_n, R.hint_cnt = names, n, cnt   -- v8.99: for the status line
    if more == 0 then
        N.rp_say(R, string.format('abyssite hint: %s weapon skills -- %s tried %d times each already: killing it at full damage.', R.hint, table.concat(names, ', '), n))
        return
    end
    N.rp_say(R, string.format('abyssite hint: %s weapon skills -- only %s from now on (%d more, %d each in all), then full damage%s.', R.hint,
        table.concat(names, ', '), more, n, #missing > 0 and string.format(' (%s: not yours)', table.concat(missing, ' / ')) or ''))
end
-- v8.55 (Assailer Chariot, 12-29 02:24:59 -- the first retail red proc: "Shadowhammer's
-- attack staggers the fiend!" / "The fiend is frozen in its tracks."): the weapon skill
-- that procced is kept per NM ("rpwk:<NM>", shipped) and tried first next time; the
-- chat line counts as a proc too, if the action packet is missed
function N.rp_learn(R)
    if not (R and R.mname and R.last_ws) or not N.learned then return end
    local k = 'rpwk:' .. tostring(R.mname)
    if N.learned[k] ~= R.last_ws then
        N.learned[k] = R.last_ws
        pcall(save_learned)
        dbg(string.format('learned: %s red procs to %s (%s) -- tried first next time.', tostring(R.mname), R.last_ws, k))
    end
end
windower.register_event('incoming text', function(original)
    local R = N.RP
    if not (R and not R.procd and R.fired_t and os.clock() - R.fired_t < 6) then return end
    local s = tostring(original or '')
    if s:find('staggers the fiend', 1, true) and s:find(my_name(), 1, true) then
        R.procd, R.done = true, true
        N.rp_learn(R)
        N.rp_say(R, string.format('%s: RED PROC on %s with %s (try %d) -- key item drop chance up; main weapons back on.',
            my_name(), tostring(R.mname), tostring(R.last_ws), R.k or 0))
    end
end)
-- v7.43: AA targets an NM worth a red proc -> the low-level weapon goes on before the pull / first swing
function N.rp_target(idx)
    if (opt('redproc') == false or N.RP_OFF) and not N.RP_FORCE then return end
    local p = windower.ffxi.get_player()
    if not p or p.status == 1 then return end
    local t = idx and idx > 0 and windower.ffxi.get_mob_by_index(idx) or nil
    local R = N.RP
    if R and not R.restored and t and R.mob and t.id ~= R.mob then N.rp_restore(R, 'new target'); N.RP = nil end
    if not (t and t.id and t.spawn_type == 16 and (t.hpp or 0) > 0) then return end
    R = N.RP
    if R and not R.restored and (R.mob == t.id or (not R.mob and R.mname == t.name)) then R.mob = t.id; return end
    N.RP_SEEN = N.RP_SEEN or {}
    if N.RP_SEEN[t.id] then return end
    if not (N.RP_FORCE == t.id or N.rp_worth(t)) then return end
    N.RP_SEEN[t.id] = true
    N.rp_begin(t.id, t.name)
end
windower.register_event('target change', function(idx) pcall(N.rp_target, idx) end)
-- v7.43: weapons back once the fight is over (or none came within 90 s); the pop list cache dropped
function N.rp_watch()
    local R = N.RP
    if not R or R.restored then return end
    local p = windower.ffxi.get_player()
    if p and p.status == 1 then R.fought = true; return end
    local m = R.mob and windower.ffxi.get_mob_by_id(R.mob)
    if R.fought then N.rp_restore(R, 'fight over'); N.RP_FORCE = nil
    elseif m and (m.hpp or 0) <= 0 then N.rp_restore(R, tostring(R.mname) .. ' is dead')
    elseif os.clock() - (R.t0 or 0) > 90 then N.rp_restore(R, 'no fight with ' .. tostring(R.mname) .. ' in 90 s') end
end
windower.register_event('time change', function() if N.RP then pcall(N.rp_watch) end end)
-- called from AA's combat tick: true = red proc running (AA does nothing else)
function aa_redproc_tick()
    if (opt('redproc') == false or N.RP_OFF) and not N.RP_FORCE then return false end
    local p = windower.ffxi.get_player()
    local t = windower.ffxi.get_mob_by_target('t')
    if not (p and t and p.status == 1 and (t.hpp or 0) > 0) then
        if N.RP and not N.RP.restored and (not p or p.status ~= 1) then N.rp_restore(N.RP, 'target gone') end
        return false
    end
    local R = N.RP
    if R and not R.mob and R.mname == t.name then R.mob = t.id end
    if R and R.mob ~= t.id then
        if not R.restored then N.rp_restore(R, 'new target') end
        R = nil
        N.RP = nil
    end
    if not R then
        -- v8.76: never on an NM someone outside your party has (03:52 Minhocao, claimed by others)
        local cid = tonumber(t.claim_id) or 0
        if cid ~= 0 then
            local ours = false
            local pt = windower.ffxi.get_party() or {}
            for _, k in ipairs({'p0', 'p1', 'p2', 'p3', 'p4', 'p5'}) do
                if pt[k] and pt[k].mob and pt[k].mob.id == cid then ours = true end
            end
            if not ours then return false end
        end
        N.RP_SEEN = N.RP_SEEN or {}
        if N.RP_SEEN[t.id] then return false end
        N.RP_SEEN[t.id] = true
        if not (N.RP_FORCE == t.id or N.rp_worth(t)) then return false end
        R = N.rp_begin(t.id, t.name)
        if not R then return false end
    end
    if R.done or R.restored then
        if not R.restored then N.rp_restore(R, R.procd and 'red proc done' or 'no red proc took'); N.RP_FORCE = nil end
        return false
    end
    local now = os.clock()
    -- v8.19: in danger -> armor back on (and left on)
    if R.armor and next(R.armor) and (p.vitals and p.vitals.hpp or 100) < (tonumber(opt('redproc_safe_hp')) or 50) then
        R.no_strip = true
        N.rp_dress(R, string.format('your HP is %d%%', p.vitals.hpp or 0))
    end
    -- v8.72 (Adze, 12-29 03:41:48: "Shadowhammer is unable to use weapon skills." -- Amnesia
    -- from its Insipid Nip): a WS that didn't go off is no try -- the same one again
    if R.fired_t and R.ws_failed then
        if R.hint_cnt and R.last_ws and (R.hint_cnt[R.last_ws] or 0) > 0 then R.hint_cnt[R.last_ws] = R.hint_cnt[R.last_ws] - 1 end   -- v8.99: not a try
        R.fired_t, R.ws_failed = nil, nil
        R.amnesia_t = now + 3
    end
    if R.fired_t and now - R.fired_t < 4 then return true end   -- watching for the stagger
    if R.fired_t then
        -- v8.19: how much that WS took off the NM
        local drop = (R.hp0 or t.hpp or 0) - (t.hpp or 0)
        if drop > (tonumber(opt('redproc_ws_pct')) or 5) and not R.done then N.rp_strip(R, 2, drop) end   -- v8.20 (Mark: "lets change that to if WS does over 5% dmg")
        R.k, R.fired_t = R.k + 1, nil
    end
    pcall(N.rp_hint_apply, R)   -- v8.57: the Abyssite of Discernment's hint
    local e = R.tries[R.k]
    if not e then
        R.done = true
        N.rp_say(R, string.format('%s: no red proc on %s after %d tries (every WS twice) -- main weapons back on.', my_name(), tostring(R.mname), #R.tries))
        N.rp_restore(R)
        N.RP_FORCE = nil
        return false
    end
    local eqp = (windower.ffxi.get_items() or {}).equipment or {}
    if R.told_k ~= R.k then   -- v8.42 (Mark: "trying xxx redproc WS next... Staff..."): what comes next
        R.told_k = R.k
        local per = math.max(1, math.floor(#R.tries / 2))
        dbg(string.format('redproc next: %s -- %s (%s), round %d of 2, %d of %d.', e.name, N.rp_skname(e.skill),
            tostring(e.weapon and e.weapon.name), R.k <= per and 1 or 2, (R.k - 1) % per + 1, per))   -- v8.46: log only
    end
    if eqp.main ~= e.weapon.slot or eqp.main_bag ~= e.weapon.bag then
        if now >= (R.eq_t or 0) then
            R.eq_t = now + 1.5
            N.rp_equip(0, e.weapon)
        end
        return true
    end
    if (eqp.sub or 0) > 0 and now >= (R.sub_t or 0) then R.sub_t = now + 2; N.rp_equip(1, nil) end   -- no off-hand hits
    if (p.vitals and p.vitals.tp or 0) < 1000 then return true end
    -- v8.72: Amnesia (buff 16) -- no weapon skills; wait it out (the try is kept)
    if (R.amnesia_t and now < R.amnesia_t) or N.st_buff(16) then
        if not R.amn_said then R.amn_said = true; N.rp_say(R, 'red proc: Amnesia -- no weapon skills until it wears off (the try is kept).') end
        return true
    end
    R.amn_said = nil
    if R.busy_t and now < R.busy_t then   -- v8.44
        if not R.busy_said then R.busy_said = true; dbg('redproc: ' .. tostring(R.mname) .. ' is readying a move / casting -- WS held.') end
        return true
    end
    if aa_ws_hold() then return true end   -- v9.07: its damage-absorbing move
    R.busy_said = nil
    R.last_ws, R.fired_t = e.name, now
    R.hp0 = t.hpp   -- v8.19
    windower.send_command('input /ws "' .. e.name .. '" <t>')
    dbg(string.format('redproc: %s with %s on %s (try %d of %d).', e.name, e.weapon.name, tostring(R.mname), R.k, #R.tries))
    -- v8.42 (Mark, 12-29: "for redprocing, I want feedback / counter of which WS out of
    -- total redproc WS that I can do... x/12 tried... round 1... etc"): each weapon skill
    -- told: its number of the ones you can do, of the 13 in all, and the round
    do
        local per = math.max(1, math.floor(#R.tries / 2))
        local rnd = R.k <= per and 1 or 2
        local idx = (R.k - 1) % per + 1
        -- v8.46 (Mark, 12-29: "lets try a status update like this: red proc attempt 14/50:
        -- Seraph Blade (sword) - (round2)")
        if R.hint_names and R.hint_cnt then
            -- v8.99 (Mark, 12-29 14:41: "once a weakness is known on an NM, whats with the 'x/13:' I
            -- would want more focused data on which WS are being tried, and how many of each have
            -- been tried thus far, and how many until we give up on red proc... something like:
            -- Weakness Dark, trying red proc 4 more times: x/3 Sunburst, x/3 WS2, x/3 WS3")
            R.hint_cnt[e.name] = (R.hint_cnt[e.name] or 0) + 1
            local parts = {}
            for _, nm in ipairs(R.hint_names) do parts[#parts + 1] = string.format('%d/%d %s', R.hint_cnt[nm] or 0, R.hint_n, nm) end
            local left = #R.tries - R.k
            N.rp_say(R, string.format('weakness %s -- %s now; %s; %d more red proc tr%s, then full damage.', tostring(R.hint),
                e.name, table.concat(parts, ', '), left, left == 1 and 'y' or 'ies'))
        else
        N.rp_say(R, string.format('red proc attempt %d/%d: %s (%s) - (round%d)', R.k, #R.tries, e.name,
            N.rp_skname(e.skill):lower(), rnd))
        end
        dbg(string.format('redproc: %s on %s, %d of %d you can do, %d in all, %d%% HP left.', e.name, tostring(R.mname), idx, per, #N.rp_red(), t.hpp or 0))
    end
    return true
end
-- v7.43: in Abyssea (red proc on) AA calls only Trusts that do no damage (autoattack.lua call_trusts)
function aa_trust_list_override()
    if opt('redproc') == false or N.RP_OFF then return nil end
    local o = opt('redproc_trusts')
    if o == false then return nil end
    if not (N.ABYSSEA_ZONES[zone_id()] or N.RP_TRUSTS) then return nil end
    -- v8.19: the job's 'redproc' Trust set (aa_config job_config <JOB>.trusts.redproc)
    if type(o) ~= 'table' and aa_trust_set then
        local cfg = aa_trust_set('redproc')
        if type(cfg) == 'table' and #cfg > 0 then
            local out = {}
            for _, e in ipairs(cfg) do if type(e) == 'table' and e.cast then out[#out + 1] = {cast = e.cast, mob = e.mob or e.cast} end end
            if #out > 0 then return out end
        end
    end
    local names = type(o) == 'table' and o or N.RP_TRUST_DEF
    local out = {}
    for _, c in ipairs(names) do out[#out + 1] = {cast = c, mob = (tostring(c):gsub('%s*%b()', ''))} end
    return out
end
-- v8.19 (Mark, 12-28: "when trusts are called, they use job config trust set 'farm'
-- for standard mobs/nms, and job config trust set 'redproc' for mobs/nms that need
-- to be red proced"): an aa farm running -> 'farm' (autoattack.lua call_trusts)
-- v8.47 (Mark, 12-29: "also if gear is taken off by the mob, lets put it back on"):
-- a slot the server empties with no equip sent from here (AA, GearSwap, you) in the
-- 2 s before was taken by the mob -- it goes back on once you can equip it again
-- (Encumbrance, buff 259, gone); 6 tries. Not the armor a red proc took off.
N.EQ_KEYS = {[0] = 'main', 'sub', 'range', 'ammo', 'head', 'body', 'hands', 'legs', 'feet', 'neck', 'waist',
    'left_ear', 'right_ear', 'left_ring', 'right_ring', 'back'}
N.EQ_OUT_T, N.EQ_BACK = 0, {}
windower.register_event('outgoing chunk', function(id)
    if id == 0x050 or id == 0x051 or id == 0x100 then N.EQ_OUT_T = os.clock() end
end)
windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x050 or os.clock() - (N.EQ_OUT_T or 0) < 2 then return end
    local ok, pk = pcall(packets.parse, 'incoming', data)
    if not (ok and pk) or (pk['Inventory Index'] or 0) ~= 0 then return end
    local slot = pk['Equipment Slot']
    local key = slot and N.EQ_KEYS[slot]
    if not key then return end
    local eq = (windower.ffxi.get_items() or {}).equipment or {}   -- still what was on
    local idx, bag = eq[key] or 0, eq[key .. '_bag'] or 0
    if idx == 0 then return end
    local it = windower.ffxi.get_items(bag, idx)
    local r = it and it.id and aa_item and aa_item(it.id)
    N.EQ_BACK[slot] = {idx = idx, bag = bag, id = it and it.id, name = (r and r.en) or tostring(it and it.id), key = key, tries = 0, next = os.clock() + 1}
    dbg(string.format('gear: %s (%s) taken off by the server, no equip sent from here -- back on when it can be.', N.EQ_BACK[slot].name, key))
end)
function N.eq_back_tick()
    if not next(N.EQ_BACK) then return end
    local p = windower.ffxi.get_player()
    if not p then return end
    for _, b in ipairs(p.buffs or {}) do if b == 259 then return end end   -- Encumbrance: can't yet
    local eq = (windower.ffxi.get_items() or {}).equipment or {}
    local now = os.clock()
    for slot, e in pairs(N.EQ_BACK) do
        local R = N.RP
        local rp = R and not R.restored and (slot <= 3 or (R.armor and R.armor[slot]))   -- the red proc's own
        if rp or (eq[e.key] or 0) > 0 or e.tries >= 6 then
            if e.tries > 0 and (eq[e.key] or 0) > 0 and not rp then
                windower.add_to_chat(207, string.format('[AA] %s: %s back on (%s).', my_name(), e.name, e.key))
            elseif e.tries >= 6 then
                windower.add_to_chat(167, string.format('[AA] %s: could not put %s back on (%s) -- gs c update or put it on by hand.', my_name(), e.name, e.key))
            end
            N.EQ_BACK[slot] = nil
        elseif now >= e.next then
            local it = windower.ffxi.get_items(e.bag, e.idx)
            if not (it and it.id == e.id) then N.EQ_BACK[slot] = nil
            else
                e.tries, e.next = e.tries + 1, now + 2
                windower.ffxi.set_equip(e.idx, slot, e.bag)
            end
        end
    end
end
-- v8.93 (Mark, 12-29 13:51: "some mob, maybe Minhocao removed shadows weapon ... he is not
-- wearing the main axe / wrap anymore" / "we need to check for that for fights, and
-- periodically"): Minhocao's Dustvoid (13:50:03) stripped the gear with no 0x050 seen, so
-- the fight went on bare-handed and every Great Axe WS failed ("cannot use that weapon
-- ability"). Now what you wear is looked at every second: a slot that goes empty with no
-- equip sent from here (AA, GearSwap, you) in the 2 s before -- and not the red proc's
-- own swap -- goes back on the same way
N.EQ_SNAP = {}
function N.eq_watch()
    local items = windower.ffxi.get_items()
    local eq = items and items.equipment
    if not eq then return end
    local R = N.RP
    local quiet = os.clock() - (N.EQ_OUT_T or 0) < 2
    for slot = 0, 15 do
        local key = N.EQ_KEYS[slot]
        local idx, bag = eq[key] or 0, eq[key .. '_bag'] or 0
        local s = N.EQ_SNAP[slot]
        if idx == 0 and not s and slot <= 1 and not quiet and N.used and (N.used['@w' .. slot .. 'i'] or 0) > 0
           and not (N.EQ_FB or {})[slot] and not (R and not R.restored) then
            -- weapons gone before this load (a reload mid-fight): the ones kept on disk
            N.EQ_FB = N.EQ_FB or {}; N.EQ_FB[slot] = true
            local fi, fb = N.used['@w' .. slot .. 'i'], N.used['@w' .. slot .. 'b'] or 0
            local fit = windower.ffxi.get_items(fb, fi)
            if fit and fit.id and fit.id > 0 then s = {idx = fi, bag = fb, id = fit.id} end
        end
        if idx ~= 0 then
            local it = windower.ffxi.get_items(bag, idx)
            N.EQ_SNAP[slot] = {idx = idx, bag = bag, id = it and it.id}
        elseif s and not quiet and not N.EQ_BACK[slot] then
            local rp = R and not R.restored and (slot <= 3 or (R.armor and R.armor[slot]))
            if not rp then
                local it = windower.ffxi.get_items(s.bag, s.idx)
                if it and it.id == s.id then
                    local r = aa_item and aa_item(s.id)
                    N.EQ_BACK[slot] = {idx = s.idx, bag = s.bag, id = s.id, name = (r and r.en) or tostring(s.id), key = key, tries = 0, next = os.clock() + 0.5}
                    dbg(string.format('gear: %s (%s) gone with no equip from here -- putting it back on.', N.EQ_BACK[slot].name, key))
                    if slot == 0 then windower.add_to_chat(167, string.format('[AA] %s: your main weapon (%s) was taken off -- putting it back on.', my_name(), N.EQ_BACK[slot].name)) end
                end
            end
            N.EQ_SNAP[slot] = nil
        elseif quiet then
            N.EQ_SNAP[slot] = nil   -- emptied on purpose (a set, you)
        end
    end
end
windower.register_event('prerender', function()
    local now = os.clock()
    if now < (N.EQ_TICK or 0) then return end
    N.EQ_TICK = now + 0.5
    if now >= (N.EQ_WT or 0) then N.EQ_WT = now + 1; pcall(N.eq_watch) end   -- v8.93
    if next(N.EQ_BACK) then pcall(N.eq_back_tick) end
end)
-- v8.44 (Mark, 12-29: "we don't want to use FOOD to make us stronger while redproc
-- farming in Abyssea. This farm should have it excluded"): no food while a red proc
-- is under way, or a farm runs in Abyssea (nav.abyssea_food = true: food as usual)
function aa_no_food()
    if opt('abyssea_food') == true then return false end
    if N.RP and not N.RP.restored and not N.RP.done then return true end
    if N.ABYSSEA_ZONES and N.ABYSSEA_ZONES[zone_id()] and ((N.PF and N.PF.on) or (N.RF and N.RF.on)) then return true end
    return false
end
function aa_trust_group_want()
    if (N.VW and N.VW.on) or (N.RF and N.RF.on) or (N.PF and N.PF.on) then return 'farm' end
    return nil
end
-- v8.19 (Mark: "If the NM is loosing more than 10% HP per red proc WS, need to
-- un-equip 2 gear pieces to do less damage. Continue this for main pieces (head,
-- body, hands, legs, feet) so that we can get all red proc attempts in twice. If
-- dmg taken by character gets dangerous, put gear back on. Put gear back on after
-- fight is over"): nav.redproc_ws_pct (10; v8.20: 5), nav.redproc_safe_hp (50)
N.RP_ARMOR = {{4, 'head'}, {5, 'body'}, {6, 'hands'}, {7, 'legs'}, {8, 'feet'}}
function N.rp_strip(R, n, drop)
    if R.no_strip then return end
    local eq = (windower.ffxi.get_items() or {}).equipment or {}
    R.armor = R.armor or {}
    local off = {}
    for _, s in ipairs(N.RP_ARMOR) do
        if n <= 0 then break end
        if not R.armor[s[1]] and (eq[s[2]] or 0) > 0 then
            R.armor[s[1]] = {slot = eq[s[2]], bag = eq[s[2] .. '_bag'], key = s[2]}
            off[#off + 1] = s[2]
            n = n - 1
        end
    end
    if #off == 0 then return end
    windower.send_command('gs disable ' .. table.concat(off, ' '))
    for _, s in ipairs(N.RP_ARMOR) do
        for _, k in ipairs(off) do if k == s[2] then windower.ffxi.set_equip(0, s[1], 0) end end
    end
    N.rp_say(R, string.format('%s: %s lost %d%% to that weapon skill -- taking off %s to hit softer (every red proc WS twice).',
        my_name(), tostring(R.mname), drop or 0, table.concat(off, ' + ')))
end
function N.rp_dress(R, why)
    if not (R and R.armor and next(R.armor)) then return end
    local on = {}
    for sid, o in pairs(R.armor) do
        if (o.slot or 0) > 0 then windower.ffxi.set_equip(o.slot, sid, o.bag) end
        on[#on + 1] = o.key
    end
    windower.send_command('gs enable ' .. table.concat(on, ' '))
    R.armor = {}
    if why then N.rp_say(R, string.format('%s: %s -- your %s back on.', my_name(), why, table.concat(on, ' / '))) end
end
-- the Trusts in the party now that would do damage (not on the no-damage list)
function N.rp_bad_trusts()
    local L = aa_trust_list_override()
    if not L then return {} end
    local ok = {}
    for _, e in ipairs(L) do ok[e.mob:lower():gsub('[%s%p]', '')] = true end
    local bad = {}
    local pty = windower.ffxi.get_party() or {}
    for i = 1, 5 do
        local m = pty['p' .. i]
        if type(m) == 'table' and m.name and m.mob and (m.mob.is_npc or (m.mob.id or 0) >= 0x1000000) then
            if not ok[m.name:lower():gsub('[%s%p]', '')] then bad[#bad + 1] = m.name end
        end
    end
    return bad
end
-- send the damage Trusts home and call the no-damage ones (in a coroutine)
function N.rp_trust_swap(ctx)
    local bad = N.rp_bad_trusts()
    if #bad == 0 then return false end
    tell_ctx(ctx, string.format('%s: red proc -- sending home Trusts that do damage (%s), calling the no-damage ones.', my_name(), table.concat(bad, ', ')))
    windower.send_command('input /retr all')
    coroutine.sleep(4)
    N.trust_gate(ctx)
    return true
end
-- aa redproc [on | off | now | trusts]
function aa_redproc_command(ctx, words, reply)
    local a = tostring(words[1] or ''):lower()
    if a == 'off' then N.RP_OFF = true; if N.RP then N.rp_restore(N.RP, 'aa redproc off'); N.RP.done = true end
        return reply(my_name() .. ': red proc off (until aa redproc on / a reload; nav.redproc in the config to keep it).') end
    if a == 'on' then N.RP_OFF = nil; return reply(my_name() .. ': red proc on (Abyssea NMs that drop key items).') end
    if a == 'now' then
        local t = windower.ffxi.get_mob_by_target('t')
        if not t then return reply(my_name() .. ': no target.') end
        N.RP_FORCE, N.RP_REPLY, N.RP_CTX = t.id, reply, ctx
        if N.RP_SEEN then N.RP_SEEN[t.id] = nil end
        local p = windower.ffxi.get_player()
        if p and p.status ~= 1 then N.RP_SEEN = N.RP_SEEN or {}; N.RP_SEEN[t.id] = true; N.rp_begin(t.id, t.name) end
        return reply(my_name() .. ': red proc on ' .. tostring(t.name) .. ' -- low-level weapon on now, the WS once you are fighting it.')
    end
    if a == 'trusts' or a == 'trust' then
        N.RP_TRUSTS = true
        coroutine.schedule(function()
            if not N.rp_trust_swap(ctx) then N.trust_gate(ctx) end
        end, 0)
        return reply(my_name() .. ': no-damage Trusts for red proc (here too, until a reload): ' .. table.concat(N.RP_TRUST_DEF, ', ') .. '.')
    end
    N.RP_REPLY, N.RP_CTX = reply, ctx
    local p = windower.ffxi.get_player() or {}
    reply(string.format('%s: red proc weapon skills for %s/%s (main or sub job has it, your skill reaches it; lowest damage weapon in your inventory / wardrobes):',
        my_name(), tostring(p.main_job), tostring(p.sub_job)))
    local n = 0
    for _, e in ipairs(N.rp_plan()) do
        if e.weapon then n = n + 1 end
        reply(string.format('  %s (%s %d)%s: %s', e.name, N.pops_pretty(e.skill), e.level or 0, e.by and (' [' .. e.by .. ']') or '',
            e.weapon and string.format('%s (lv %d, dmg %s, %s)', e.weapon.name, e.weapon.lv, tostring(e.weapon.dmg), e.weapon.bagname) or e.why))
    end
    local subs, top, all = N.rp_subs()
    reply(string.format('%s: %d ready now (each once, then a second time).%s', my_name(), n,
        subs and #subs > 0 and string.format(' Most red WS for %s: /%s (%d of %d with the skill you have)%s.', tostring(p.main_job),
            table.concat(subs, ', /'), top, all, subs[1] == 'THF' and ' -- THF also gives Treasure Hunter' or '') or ''))
    local L = aa_trust_list_override()
    reply(my_name() .. ': Trusts in Abyssea: ' .. (L and ('no-damage list -- ' .. table.concat(N.RP_TRUST_DEF, ', ')) or
        (N.ABYSSEA_ZONES[zone_id()] and 'your usual group (nav.redproc_trusts = false)' or 'your usual group outside Abyssea; the no-damage list inside')) ..
        ' (aa redproc trusts: swap to them now).')
end
-- ===========================================================================
-- v7.43 -- pop farm, stage 3 (Mark, 12-27: "//aa farm Glavoid Shells 50 ...
-- travel / mesh walk to the camps and ??? spots, kill for the drops, trade the
-- items or use the key items at the ???" / "if the pop items are in the Mog
-- House storage ... big warnings, and the route doesn't start unless the
-- player is already in the Mog House or Garden; then AA moves them to the
-- inventory" / "without a number it keeps going forever; with a number it
-- stops when you have that many across all inventories"):
--   aa farm <pop item | key item> [N] walks the plan (aa pops) one step at a
--   time and works it out again after every step (what you have changes):
--     kill <mob> for <item>  -> aa farm <mob> until one more drops
--     kill <NM> (spawns on its own) -> aa farm <NM> once
--     pop <NM> at its ???    -> gets there (trip, PlayerNav mesh, Sneak /
--        Invisible as needed), the pop items into your inventory, trades them
--        (or clicks it with the key items and answers yes), AA fights the NM
--        (red proc in Abyssea: low-level weapon on before the pop, no-damage
--        Trusts), waits for its drops, then the next step
--   Pop items only in your safe / storage / locker / safe 2: warnings, and it
--   doesn't start unless you're in your Mog House / Mog Garden -- then AA
--   moves them to your inventory. Satchel / sack / case / wardrobes: moved
--   to your inventory when needed, anywhere. aa farm (status), aa farm stop.
-- ===========================================================================
N.PF = N.PF or {}
N.PF_BAG = {inventory = 0, safe = 1, storage = 2, locker = 4, satchel = 5, sack = 6, case = 7, wardrobe = 8, safe2 = 9,
    wardrobe2 = 10, wardrobe3 = 11, wardrobe4 = 12, wardrobe5 = 13, wardrobe6 = 14, wardrobe7 = 15, wardrobe8 = 16}
N.PF_MH = {safe = true, storage = true, locker = true, safe2 = true}
-- where an item is: {total, carried (not Mog House bags), mh = {bag = n}, stacks = {{bag, bid, slot, count}}}
function N.pf_where(id)
    local r = {n = 0, carried = 0, mh = {}, stacks = {}}
    for bag, b in pairs(windower.ffxi.get_items() or {}) do
        if type(b) == 'table' and N.PF_BAG[bag] then
            for i = 1, (tonumber(b.max) or 80) do
                local x = b[i]
                if type(x) == 'table' and x.id == id and (x.count or 0) > 0 then
                    r.n = r.n + x.count
                    if N.PF_MH[bag] then r.mh[bag] = (r.mh[bag] or 0) + x.count else r.carried = r.carried + x.count end
                    r.stacks[#r.stacks + 1] = {bag = bag, bid = N.PF_BAG[bag], slot = i, count = x.count, status = x.status or 0}
                end
            end
        end
    end
    return r
end
function N.pf_free()
    local inv = (windower.ffxi.get_items() or {}).inventory
    if not inv then return 0 end
    local used = 0
    for i = 1, (tonumber(inv.max) or 80) do if type(inv[i]) == 'table' and (inv[i].id or 0) > 0 then used = used + 1 end end
    return (tonumber(inv.max) or 80) - used
end
-- <n> of <id> into the inventory (Mog House bags only while you're in it); true when they're there
function N.pf_fetch(id, n)
    local w = N.pf_where(id)
    local inv = 0
    for _, s in ipairs(w.stacks) do if s.bag == 'inventory' then inv = inv + s.count end end
    if inv >= n then return true end
    local mh_ok = in_mog_house()
    for _, s in ipairs(w.stacks) do
        if inv >= n then break end
        if s.bag ~= 'inventory' and s.status == 0 and (mh_ok or not N.PF_MH[s.bag]) then
            if N.pf_free() < 1 then return false, 'your inventory is full' end
            local take = math.min(s.count, n - inv)
            windower.ffxi.get_item(s.bid, s.slot, take)
            inv = inv + take
            coroutine.sleep(1.2)
        end
    end
    w = N.pf_where(id)
    inv = 0
    for _, s in ipairs(w.stacks) do if s.bag == 'inventory' then inv = inv + s.count end end
    return inv >= n, inv < n and 'not enough carried' or nil
end
-- the pop items of the plan that are only in Mog House bags: {{name, where}}
function N.pf_mh_items(P, steps)
    local out, seen = {}, {}
    for _, st in ipairs(steps or {}) do
        if st.k == 'pop' then
            for _, i in ipairs(st.pop.items) do
                if not seen[i] then
                    seen[i] = true
                    local w = N.pf_where(i)
                    if w.carried == 0 and next(w.mh) then
                        local bags = {}
                        for b, c in pairs(w.mh) do bags[#bags + 1] = b .. ' ' .. c end
                        table.sort(bags)
                        out[#out + 1] = {id = i, name = N.pops_pretty(P.iname[i] or tostring(i)), where = table.concat(bags, ', ')}
                    end
                end
            end
        end
    end
    return out
end
function N.pf_warn(PF, list)
    for k = 1, 2 do
        windower.add_to_chat(167, '[AA] =============================================================')
        windower.add_to_chat(167, '[AA] !!! POP ITEMS IN YOUR MOG HOUSE STORAGE -- NOT CARRIED !!!')
    end
    for _, e in ipairs(list) do windower.add_to_chat(167, string.format('[AA] !!!   %s -- in your %s', e.name, e.where)) end
    windower.add_to_chat(167, '[AA] !!! Go to your Mog House / Mog Garden and aa farm again -- AA moves them to your inventory there.')
    windower.add_to_chat(167, '[AA] =============================================================')
    if PF.reply and PF.ctx and not PF.ctx.self then
        local names = {}
        for _, e in ipairs(list) do names[#names + 1] = e.name .. ' (' .. e.where .. ')' end
        PF.reply(string.format('%s: WARNING -- pop items only in Mog House storage: %s. Not starting -- in the Mog House / Garden AA moves them.', my_name(), table.concat(names, '; ')))
    end
end
function N.pf_say(PF, msg)
    PF.phase = msg
    if PF.reply then PF.reply(my_name() .. ': ' .. msg) else windower.add_to_chat(207, '[AA] ' .. msg) end
end
function N.pf_stop(why)
    local PF = N.PF
    if not PF.on then return false end
    PF.on = false
    if opt('th_mode') ~= false then windower.send_command('gs c th off') end   -- v8.22; v8.64: every pop farm
    if N.RF.on and PF.rf then N.rf_stop(why or 'pop farm stopped') end
    N.pf_say(PF, string.format('pop farm %s stopped (%s) -- %d step%s, %d NM%s popped, have %d%s.', PF.label, why or 'aa farm stop',
        PF.steps or 0, (PF.steps or 0) == 1 and '' or 's', PF.pops or 0, (PF.pops or 0) == 1 and '' or 's', PF.have or 0,
        PF.want and (' of ' .. PF.want) or ''))
    -- v8.78 (Mark, 12-29 08:57: "please review the logs, and see why I died"): the farm stopped by
    -- itself at 06:57 (the ??? didn't answer 3 times) and AA stood there doing nothing; Minhocao,
    -- a Vermes Carnium and an Ephemeral Limule beat on you for 10 min (07:07-07:17) until you died.
    -- Stopped by itself (not by you), AA goes on fighting whatever attacks you (assist)
    local w = tostring(why or '')
    if not (w:find('aa stop', 1, true) or w:find('aa farm stop', 1, true) or w == 'zone change') then
        coroutine.schedule(function()
            if N.PF == PF and not PF.on and not (N.RF and N.RF.on) then
                windower.send_command('aa assist')
                for _ = 1, 2 do windower.add_to_chat(167, '[AA] !!! aa farm stopped by itself -- AA keeps fighting what attacks you (assist). //aa stop to end. !!!') end
            end
        end, 3)
    end
    return true
end
-- v8.83 (Mark, 12-29 11:00: "is there a command to get a status on the current farm.. like
-- 'x/x items gathered, x/x key items gathered. 75% done with run. 26m/35m expected'"):
-- aa farm status. A run is one farmed item gained; how long runs take is kept per item
-- (N.used, your file) so the expected time is there after a reload too
function N.pf_cycle_done(PF)
    local d = os.clock() - (PF.cyc_t or PF.t0)
    PF.cyc_t, PF.runs = os.clock(), (PF.runs or 0) + 1
    if d < 60 or not N.used then return end
    local k = tostring(PF.id)
    local n = math.min(tonumber(N.used['@pfcn:' .. k]) or 0, 19)
    local a = tonumber(N.used['@pfca:' .. k]) or d
    N.used['@pfca:' .. k] = math.floor((a * n + d) / (n + 1))
    N.used['@pfcn:' .. k] = n + 1
    pcall(save_char)
end
function N.pf_mins(s) s = math.max(0, math.floor(s or 0)); return s >= 3600 and string.format('%dh%02dm', math.floor(s / 3600), math.floor(s % 3600 / 60)) or string.format('%dm', math.floor(s / 60)) end
-- v8.85 (Mark, 12-29 11:08: "I dont care about the stats from this farm/reload specifically,
-- just the stats about the full farm loop... how far along the loop (items gathers), how many
-- more to go, what step are we on, expected time to complete the loop"): the loop is the
-- whole plan for one farmed item (every step with nothing held); steps done = that minus
-- the steps still in the plan. Each kind of step's time (e.g. "pop:Alectryon") is kept
-- in your file, so the time to finish the loop is the sum of what is left
function N.pf_step_key(st) return tostring(st.k) .. ':' .. tostring(st.mob or st.nm or '?') end
function N.pf_step_txt(PF, st)
    local P = PF.P or {}
    if st.k == 'kill' then
        return string.format('kill %s for %s', N.pops_pretty(st.mob), N.pops_pretty(P.iname and P.iname[st.item] or 'its drop'))
    elseif st.k == 'camp' then return string.format('kill %s (spawns on its own)', N.pops_pretty(st.mob)) end
    return 'pop ' .. N.pops_pretty(st.nm or '?')
end
function N.pf_step_avg(st)
    return N.used and tonumber(N.used['@pfst:' .. N.pf_step_key(st)])
end
function N.pf_step_done(st, d)
    if not (N.used and d and d >= 5) then return end
    local k = N.pf_step_key(st)
    local n = math.min(tonumber(N.used['@pfsn:' .. k]) or 0, 9)
    local a = tonumber(N.used['@pfst:' .. k]) or d
    N.used['@pfst:' .. k] = math.floor((a * n + d) / (n + 1))
    N.used['@pfsn:' .. k] = n + 1
    pcall(save_char)
end
function N.pf_status(PF, reply)
    local P = PF.P or {}
    -- v8.90 (Mark, 12-29 13:25: "//aa farm status ... should still give me a status"): it gave
    -- nothing -- pops_have() returns (items, kis), read here as (_, items, kis): kis was nil
    local have, items, kis = N.pf_have(PF)
    local now = os.clock()
    local _, _, left = N.pops_plan(P, PF.q, items, kis, PF.only)
    local _, _, full = N.pops_plan(P, PF.q, {}, {}, PF.only)
    left, full = left or {}, full or {}
    local total = math.max(#full, #left)
    local done = total - #left
    -- the final NM's key items / pop items gathered
    local nm = P.nm and P.nm[1]
    local tot, got, okl, miss = 0, 0, {}, {}
    if nm then
        local function one(nmx, has, src)
            tot = tot + 1
            if has then got = got + 1; okl[#okl + 1] = nmx
            else miss[#miss + 1] = nmx .. (src and (' (' .. N.pops_pretty(src.d.name) .. ')') or '') end
        end
        for _, k in ipairs(nm.kis or {}) do one(N.pops_pretty(P.kname and P.kname[k] or ('key item ' .. k)), kis[k], P.by_ki and P.by_ki[k] and P.by_ki[k][1]) end
        for _, i in ipairs(nm.items or {}) do one(N.pops_pretty(P.iname and P.iname[i] or ('item ' .. i)), items[i] and items[i].n > 0, P.by_item and P.by_item[i] and P.by_item[i][1]) end
    end
    reply(string.format('%s: farm loop %s -- %d of %d steps done (%d%%)%s; %s: have %d%s.', my_name(), PF.label, done, total,
        total > 0 and math.floor(done * 100 / total) or 0,
        (nm and tot > 0) and string.format(', %s pop %d/%d', N.pops_pretty(nm.name), got, tot) or '',
        PF.label, have, PF.want and (' of ' .. PF.want) or ''))
    local cur = PF.cur_st
    if cur then
        local a = N.pf_step_avg(cur)
        reply(string.format('   now: step %d of %d -- %s (%s), %s in%s; %s.', done + 1, total, N.pf_step_txt(PF, cur), zname(cur.zone),
            N.pf_mins(now - (PF.cur_t or now)), a and (', usually ' .. N.pf_mins(a)) or '', tostring(PF.phase or '')))
    else
        reply('   now: ' .. tostring(PF.phase or 'starting') .. '.')
    end
    if #okl > 0 or #miss > 0 then
        reply('   ' .. (#okl > 0 and ('have: ' .. table.concat(okl, ', ')) or 'have: none yet') .. (#miss > 0 and ('; to get: ' .. table.concat(miss, ', ')) or '') .. '.')
    end
    local eta, unk, names = 0, 0, {}
    for _, st in ipairs(left) do
        local isc = cur and N.pf_step_key(st) == N.pf_step_key(cur)
        if not isc then names[#names + 1] = N.pf_step_txt(PF, st) end
        local a = N.pf_step_avg(st)
        if a then eta = eta + (isc and math.max(0, a - (now - (PF.cur_t or now))) or a) else unk = unk + 1 end
    end
    if #names > 0 then reply('   still to do: ' .. table.concat(names, ', ') .. '.') end
    local loop = N.used and tonumber(N.used['@pfca:' .. tostring(PF.id)])
    local line
    if unk == 0 then line = string.format('   loop done in about %s', N.pf_mins(eta))
    elseif eta > 0 then line = string.format('   loop done in at least %s (%d step%s not timed yet)', N.pf_mins(eta), unk, unk == 1 and '' or 's')
    else line = '   loop time: not known yet (steps are timed as they finish)' end
    if loop then line = line .. string.format('; a whole loop takes about %s', N.pf_mins(loop)) end
    if PF.want and have < PF.want and loop then
        line = line .. string.format('; all %d: about %s', PF.want, N.pf_mins(eta + loop * math.max(0, PF.want - have - 1)))
    end
    reply(line .. '.')
    if N.nmw_status then N.nmw_status(reply) end   -- v9.15
    return true
end
function N.pf_have(PF)
    local items, kis = N.pops_have()
    if PF.kind == 'ki' then return kis[PF.id] and 1 or 0, items, kis end
    if PF.kind == 'item' then return items[PF.id] and items[PF.id].n or 0, items, kis end
    return PF.kills or 0, items, kis
end
-- the live mob called <name> near you (alive)
function N.pf_mob(name, maxd)
    local ln = N.pops_norm(name)
    local me = windower.ffxi.get_mob_by_target('me')
    local best, bd
    for _, x in pairs(windower.ffxi.get_mob_array() or {}) do
        if x.spawn_type == 16 and x.name and (x.hpp or 0) > 0 and x.x and N.pops_norm(x.name) == ln then
            local d = me and me.x and math.sqrt((x.x - me.x) ^ 2 + (x.y - me.y) ^ 2) or 0
            if d <= (maxd or 50) and (not bd or d < bd) then best, bd = x, d end
        end
    end
    return best, bd
end
-- one route farm (kill / camp step): start it, wait for <until_fn> or the farm to end
-- v8.88 (Mark, 12-29 12:34: "visitant status has worn off, so now I am locked out of abyssea
-- for an hour... that needs to be handled when player is down to 10-15 min left or so..
-- teleport back to camp, extend, or if can't extend anymore,, then warp out.. get new
-- traverser stones and start the loop over"): the time was only looked at when a step
-- began, and the Hieracosphinx step ran on to 7 min left; then AA set off on foot for a
-- Surveyor 975y away. Now: 15 min or less (nav.aby_vis_min) ends a kill / camp step
-- between fights; the Surveyor is reached by conflux when far; no stones, or the
-- top-up didn't take: out to Joachim for stones, back in, the loop goes on
function N.pf_vis_low(PF)
    if not (N.SURVEYOR and N.SURVEYOR[zone_id()]) or not N.st_buff(285) then return false end
    local l = N.vis_left() or (N.AB_VIS_END and math.max(0, N.AB_VIS_END - os.clock())) or nil
    if not l then return false end
    local p = windower.ffxi.get_player()
    if p and p.status == 1 then return false end   -- the fight on now first
    return l <= (tonumber(opt('aby_vis_min')) or 15) * 60
end
function N.pf_farm(PF, start, until_fn)
    if N.RF.on then N.rf_stop('pop farm: next step') end
    if not start() then return false, 'not in the mob lists' end
    local F = N.RF
    if not F.on then return false, 'the farm did not start' end
    PF.rf = true
    while PF.on and N.RF == F and F.on do
        coroutine.sleep(2)
        if until_fn and until_fn() then N.rf_stop('pop farm: got it'); break end
        if N.pf_vis_low(PF) then   -- v8.88
            N.pf_say(PF, 'visitant time is low -- leaving this step to top it up; back to it after.')
            N.rf_stop('pop farm: visitant time low'); break
        end
        -- v9.13 (12-29 21:28-21:40: the Alectryon step stood 12+ min, no walk, no word): not moving
        -- 3y and not fighting for 3 min (waiting at a respawn spot aside) -> what it waited on
        -- goes to the log, and the step starts again
        local wm, pl = windower.ffxi.get_mob_by_target('me'), windower.ffxi.get_player()
        if wm and wm.x and pl then
            local now = os.clock()
            local W = PF.wd
            if not W or (wm.x - W.x) ^ 2 + (wm.y - W.y) ^ 2 > 9 or pl.status == 1 or F.hold or N.DEFEND or N.TRAIL_PAUSE then
                PF.wd = {x = wm.x, y = wm.y, t = now}
            elseif now - W.t > 180 then
                dbg(string.format('pop farm watchdog: %s stood 3 min at (%.0f, %.0f) -- approach %s (leg %s of %s), hold %s, rejoin %s, seek %s, busy since %s, running %s, defend %s, status %s.',
                    tostring(F.name), wm.x, wm.y, tostring(F.approach ~= nil), tostring(F.ap_i), tostring(F.approach and #F.approach), tostring(F.hold ~= nil),
                    tostring(F.rejoin), tostring(F.seek_t), tostring(F.busy_t and math.floor(now - F.busy_t)), tostring(F.running), tostring(N.DEFEND), tostring(pl.status)))
                N.pf_say(PF, 'this step has stood still for 3 min -- starting it again.')
                PF.wd = nil
                N.rf_stop('pop farm: stood still 3 min'); break
            end
        end
    end
    PF.wd = nil
    PF.rf = nil
    return PF.on
end
-- trade item stacks (inventory slots) to <mob>: the 0x036 trade packet
function N.pf_trade(mob, stacks)
    local q, ix = {}, {}
    for i = 1, 9 do q[i], ix[i] = 0, 0 end
    for i, st in ipairs(stacks) do q[i], ix[i] = st.count, st.slot end
    local pk = ('C4I11C10HI'):pack(0x36, 0x20, 0, 0, mob.id,
        q[1], q[2], q[3], q[4], q[5], q[6], q[7], q[8], q[9], 0,
        ix[1], ix[2], ix[3], ix[4], ix[5], ix[6], ix[7], ix[8], ix[9], 0,
        mob.index, #stacks)
    windower.packets.inject_outgoing(0x36, pk)
end
-- click <mob> and answer its menu with option 1 (the ???: "use the key items -- yes")
function N.pf_click_yes(mob)
    local w = {npc = mob.id, steps = {{menu = 0, opt = 1}}, t = os.clock()}
    N.RT.wait_menu = w
    set_target(mob.index)
    coroutine.sleep(0.3)
    packets.inject(packets.new('outgoing', 0x01A, {
        ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
    local t0 = os.clock()
    while os.clock() - t0 < 3 and not w.got do coroutine.sleep(0.1) end
    N.RT.wait_menu = nil
    if not w.got then return false end
    coroutine.sleep(0.6)
    local pk = packets.new('outgoing', 0x05B)
    pk['Target'] = w.got.npc
    pk['Option Index'] = 1
    pk['_unknown1'] = 0
    pk['Target Index'] = w.got.idx
    pk['Automated Message'] = false
    pk['_unknown2'] = 0
    pk['Zone'] = zone_id()
    pk['Menu ID'] = w.got.menu
    packets.inject(pk)
    return true
end
-- the pop step: get to the ???, pop it, fight it, wait for the drops
function N.pf_pop(PF, st)
    local pop = st.pop
    local nm = N.pops_pretty(st.nm)
    local pos = pop.pos[1]
    if not pos then return false, 'its ??? spot is not known' end
    -- the ??? nearest... the listed spot (several ??? IDs: the one nearest when there)
    if N.RF.on then N.rf_stop('pop farm: next step') end
    local vname = 'pop:' .. st.nm
    N.RT_VIRT[vname] = {by = 'aa_pops', legs = {{zone = pop.zone, pts = string.format('%d,%d;%d,%d', pos.x, pos.y, pos.x + 3, pos.y)}}}
    N.rf_start(PF.ctx, vname, {vname, nm}, PF.reply)
    local F = N.RF
    if not (F.on and F.name == vname) then return false, 'could not start the walk there' end
    PF.rf = true
    N.pf_say(PF, string.format('step %d: pop %s at its ??? in %s (%d, %d)%s.', (PF.steps or 0) + 1, nm, zname(pop.zone), pos.x, pos.y, N.pf_wait_txt(PF, st)))
    local t0 = os.clock()
    local up = nil
    while PF.on and F.on do   -- getting there
        coroutine.sleep(1)
        local m = windower.ffxi.get_mob_by_target('me')
        local p = windower.ffxi.get_player()
        if zone_id() == pop.zone and m and m.x then
            up = N.pf_mob(nm, 40)
            if up then break end   -- already up (ours or someone's)
            if p and (p.status == 0 or p.status == 5 or p.status == 85) and math.sqrt((m.x - pos.x) ^ 2 + (m.y - pos.y) ^ 2) <= 4.5 then break end
        end
        if os.clock() - t0 > 2400 then PF.rf = nil; N.rf_stop('pop farm: 40 min and not at the ???'); return false, 'could not get to the ???' end
        if st.wait_for and N.pf_due(PF, st.wait_for) and p and p.status ~= 1 then   -- v7.45
            PF.rf = nil
            N.rf_stop('pop farm: ' .. N.pops_pretty(st.wait_for.mob) .. ' is due')
            return true
        end
    end
    if not (PF.on and F.on) then PF.rf = nil; return false, 'stopped on the way' end
    local abyssea = N.ABYSSEA_ZONES[zone_id()]
    if not up then
        F.pause = os.clock() + 20
        windower.ffxi.run(false)
        coroutine.sleep(0.5)
        if abyssea and opt('redproc') ~= false and not N.RP_OFF and (N.rp_worth({name = st.nm}) or N.rp_worth({name = nm})) then   -- v8.69: only when it will be red procced
            N.rp_trust_swap(PF.ctx)
            F.pause = os.clock() + 20
            do
                N.RP_REPLY, N.RP_CTX = PF.reply, PF.ctx
                N.rp_begin(nil, nm)   -- the low-level weapon on before it pops
                coroutine.sleep(2)
            end
        end
        local qm, qd
        local me = windower.ffxi.get_mob_by_target('me')
        for _, id in ipairs(pop.qm) do
            local q = windower.ffxi.get_mob_by_id(id)
            if q and q.x and me and me.x then
                local d = math.sqrt((q.x - me.x) ^ 2 + (q.y - me.y) ^ 2)
                if not qd or d < qd then qm, qd = q, d end
            end
        end
        if not qm then
            for _, x in pairs(windower.ffxi.get_mob_array() or {}) do
                if x.name == '???' and x.x and me and me.x then
                    local d = math.sqrt((x.x - me.x) ^ 2 + (x.y - me.y) ^ 2)
                    if d <= 8 and (not qd or d < qd) then qm, qd = x, d end
                end
            end
        end
        if not qm then PF.rf = nil; N.rf_stop('pop farm: no ???'); return false, 'no ??? within reach here' end
        if N.mounted and N.mounted() then N.dismount_wait() end
        windower.ffxi.turn(-math.atan2(qm.y - me.y, qm.x - me.x))
        if #pop.items > 0 then
            local stacks = {}
            for _, i in ipairs(pop.items) do
                local ok, why = N.pf_fetch(i, 1)
                if not ok then PF.rf = nil; N.rf_stop('pop farm: pop item'); return false, string.format('%s: %s', N.pops_pretty(PF.P.iname[i] or tostring(i)), why or 'missing') end
            end
            for _, i in ipairs(pop.items) do
                for _, s in ipairs(N.pf_where(i).stacks) do
                    if s.bag == 'inventory' then stacks[#stacks + 1] = {slot = s.slot, count = 1}; break end
                end
            end
            set_target(qm.index)
            coroutine.sleep(0.3)
            N.no_invis()   -- v8.28: no trade with Invisible on
            do local it0 = N.pops_have(); PF.trade_n0 = {}; for _, i in ipairs(pop.items) do PF.trade_n0[i] = it0[i] and it0[i].n or 0 end end
            N.pf_trade(qm, stacks)
            dbg(string.format('pop farm: traded %d item%s to the ??? (%d) for %s.', #stacks, #stacks == 1 and '' or 's', qm.id, nm))
        else
            N.no_invis()   -- v8.28
            if not N.pf_click_yes(qm) then
                -- v8.78: 06:56-06:57 the Glavoid ??? didn't answer 3 times -- another player (Ashley)
                -- had popped Glavoid; the farm gave up and stopped. Now: the NM up (someone else's)
                -- or not -> said, the other steps meanwhile, back in 3 min (not a failed step)
                local up = N.pf_mob(nm, 60)
                local who = up and (tonumber(up.claim_id) or 0) ~= 0 and windower.ffxi.get_mob_by_id(up.claim_id)
                PF.due = PF.due or {}
                PF.due[st.nm] = os.clock() + 180
                PF.rf = nil
                N.rf_stop('pop farm: the ??? did not answer')
                N.pf_say(PF, string.format('the ??? for %s did not answer%s -- other steps meanwhile, back to try at about %s.', nm,
                    up and string.format(' (%s is up%s)', nm, who and (' -- ' .. who.name .. ' has it') or '') or ' (just popped by someone, or not back yet)',
                    os.date('%H:%M', os.time() + 180)))
                return true
            end
            dbg(string.format('pop farm: used the key items at the ??? (%d) for %s.', qm.id, nm))
        end
        local t1 = os.clock()
        while PF.on and os.clock() - t1 < 12 and not up do coroutine.sleep(0.5); up = N.pf_mob(nm, 30) end
        if not up and PF.on and PF.trade_n0 and #pop.items > 0 then
            -- v9.15 (Mark, 12-29 22:25: "someone else just popped and killed abas"): 22:18-22:19
            -- three trades of the Eft Egg, no answer, the egg still held -- "Abas did not pop"
            -- three times and the farm stopped. A ??? that took nothing didn't answer (its NM is
            -- up for someone, or just died): as for key-item ???s (v8.78), the other steps
            -- meanwhile, back in 3 min, not a failed step
            local it1, kept = N.pops_have(), true
            for i, n0 in pairs(PF.trade_n0) do if (it1[i] and it1[i].n or 0) < n0 then kept = false end end
            PF.trade_n0 = nil
            if kept then
                local up2 = N.pf_mob(nm, 80)
                local who = up2 and (tonumber(up2.claim_id) or 0) ~= 0 and windower.ffxi.get_mob_by_id(up2.claim_id)
                local w = N.nmw_get and N.nmw_get(nm)
                PF.due = PF.due or {}
                PF.due[st.nm] = os.clock() + 180
                PF.rf = nil
                N.rf_stop('pop farm: the ??? did not take the items')
                if N.RP and not N.RP.restored and not N.RP.mob then N.rp_restore(N.RP, nm .. ' did not pop') end
                N.pf_say(PF, string.format('the ??? for %s took nothing%s -- other steps meanwhile, back to try at about %s.', nm,
                    up2 and string.format(' (%s is up%s)', nm, who and (' -- ' .. who.name .. ' has it') or '')
                    or (w and w.dead and string.format(' (%s was just killed by %s at %s)', nm, w.by or 'someone', os.date('%H:%M', w.dead)))
                    or ' (popped by someone else, or not back yet)', os.date('%H:%M', os.time() + 180)))
                return true
            end
        end
        PF.trade_n0 = nil
        if not up then
            PF.rf = nil
            N.rf_stop('pop farm: no pop')
            if N.RP and not N.RP.restored and not N.RP.mob then N.rp_restore(N.RP, nm .. ' did not pop') end
            return false, nm .. ' did not pop (items / key items not taken?)'
        end
        PF.pops = (PF.pops or 0) + 1
        N.pf_say(PF, string.format('%s popped -- fighting it.', nm))
        if N.RP and not N.RP.restored and not N.RP.mob then N.RP.mob = up.id end
    end
    -- fighting it (AA pulls it by name: the farm's whitelist); its drops after
    local id, seen_t = up.id, os.clock()
    while PF.on and F.on do
        F.pause = os.clock() + 3
        coroutine.sleep(1)
        local x = windower.ffxi.get_mob_by_id(id)
        if not x or (x.hpp or 0) <= 0 or not x.valid_target then
            if x and (x.hpp or 0) > 0 and os.clock() - seen_t < 30 then   -- out of sight for a moment
            else break end
        else seen_t = os.clock() end
        if os.clock() - t0 > 3600 then break end
    end
    PF.kills = (PF.kills or 0) + 1
    coroutine.sleep(5)   -- its drops (treasure pool, key items)
    PF.rf = nil
    if N.RF == F and F.on then N.rf_stop('pop farm: ' .. nm .. ' done') end
    return PF.on
end
-- v7.45 (Mark, 12-27: "if the 15m spawn is killed and didn't get the item,
-- need to kill another NM or two until timed spawn is up" / "this function is
-- a general guide for farming any item ... make this extensible and usable for
-- any farmed item from NMs"): after an NM that spawns on its own is killed,
-- the farm knows when it's back (its respawn: what AA learned, else the NM
-- list, else nav.pop_camp_resp, 15 min) and does the other steps meanwhile --
-- another NM that drops the same thing, a drop, a ??? pop -- and goes back to
-- camp it ~90 s before it's due (a fight in progress is finished first).
function N.pf_resp(st)
    local nm = N.pops_pretty(st.mob)
    local e = N.nm_find(nm, st.zone) or N.nm_find(nm)
    local s
    for id, r in pairs(e and e.resp or {}) do
        local v = tonumber(N.learned['resp:' .. id]) or tonumber(type(r) == 'table' and r.s or r)
        if v and v > 0 then s = math.max(s or 0, v) end
    end
    return s or tonumber(opt('pop_camp_resp')) or 900
end
-- v8.45: true once you have stood near the NM's spot 20 s and it isn't there (nothing fighting)
function N.pf_camp_absent(PF, st)
    local F = N.RF
    local G = F and F.nm
    local me = windower.ffxi.get_mob_by_target('me')
    local p = windower.ffxi.get_player()
    if not (G and me and me.x and p) or zone_id() ~= G.zone then PF.camp_t = nil; return false end
    if p.status == 1 then PF.camp_t = nil; return false end
    local ln = G.name:lower()
    -- v8.74 (Mark, 12-29 03:46: "last time I was near Minhocao, there was someone else already
    -- fighting it, so I would like to see that was recognized and noticed and added to the
    -- chat log ... timestamped to come back and check it later"): up but claimed by someone
    -- outside your party -> said (who, when), other steps meanwhile, back later
    local mine = {}
    local pt = windower.ffxi.get_party() or {}
    for _, k in ipairs({'p0', 'p1', 'p2', 'p3', 'p4', 'p5'}) do
        local mm = pt[k] and pt[k].mob
        if mm and mm.id then mine[mm.id] = true end
    end
    for _, x in pairs(windower.ffxi.get_mob_array() or {}) do
        if x.spawn_type == 16 and tostring(x.name):lower() == ln and (x.hpp or 0) > 0 and x.valid_target ~= false
            and (x.distance or 0) < 2500 then
            local cid = tonumber(x.claim_id) or 0
            if cid ~= 0 and not mine[cid] then
                local who = windower.ffxi.get_mob_by_id(cid)
                PF.camp_t = PF.camp_t or os.clock()
                if os.clock() - PF.camp_t >= 10 then
                    PF.camp_wait, PF.camp_claimed = st.mob, string.format('%s is up but someone else is fighting it (%s, %d%% HP) at %s',
                        G.name, who and who.name or 'another player', x.hpp or 0, os.date('%H:%M'))
                    return true
                end
                return false
            end
            PF.camp_t = nil; return false
        end
    end
    local near = false
    for _, s in ipairs(G.spots or {}) do
        if math.sqrt((s.x - me.x) ^ 2 + (s.y - me.y) ^ 2) < 35 then near = true; break end
    end
    if not near then PF.camp_t = nil; return false end
    PF.camp_t = PF.camp_t or os.clock()
    if os.clock() - PF.camp_t >= 20 then PF.camp_wait = st.mob; return true end
    return false
end
-- v8.70 (Mark, 12-29 03:37: "it looks like it was lookign for Adze, then Minhocao,.. but I
-- need more info on its decisions and where its going"): what a step is for --
-- " -- for its key item Sticky Gnat Wing (you lack it; Glavoid pops with it)"
function N.pf_why(PF, mob)
    local P = PF and PF.P
    if not (P and P.drop and mob) then return '' end
    local nn = N.pops_norm(mob)
    for _, d in ipairs(P.drop) do
        if N.pops_norm(d.name) == nn then
            for _, ki in ipairs(d.kis or {}) do
                if not has_ki(ki) then
                    local pops
                    for _, e in ipairs(P.nm or {}) do
                        for _, k2 in ipairs(e.kis or {}) do if k2 == ki then pops = e.name end end
                    end
                    return string.format(' -- for its key item %s (you lack it%s)', N.pops_pretty(P.kname[ki] or tostring(ki)),
                        pops and ('; ' .. N.pops_pretty(pops) .. ' pops with it') or '')
                end
            end
        end
    end
    return ''
end
-- v8.98 (Mark, 12-29 14:35: "I don't think its tracking NM kills right if they accidently aggro
-- to character. Minhocao just attacked shadow as he was walking by, shadow killed, and then
-- when I restarted autoattack and started the farm again, it began to look for Minhocao
-- again"): only a kill by the farm's own step set its respawn wait, and that was kept in
-- memory only. Now every kill of an NM of the pop farm's plan (by you, a Trust or the
-- party: "... defeats the <NM>.") is kept on disk with its time; a farm started later
-- (after a reload too) waits for it the respawn time from that kill
windower.register_event('incoming text', function(original)
    local s = tostring(original or '')
    if not s:find(' defeats ', 1, true) then return end
    s = s:gsub('[%z\1-\31\127]', '')
    local who, mob = s:match('^(.-) defeats the (.-)%.')
    if not mob then who, mob = s:match('^(.-) defeats (.-)%.') end
    if not mob then return end
    local PF = N.PF
    if not N.used then return end
    local nm = N.pops_norm(mob)
    local hit = false
    -- v9.22 (Mark, 12-30 08:33: "it tried to fight Adze after the reload ... but we just killed
    -- Adze, so the system should have known adze wont be up for 15m"): this never fired for Adze
    -- or Minhocao -- the pop data doesn't flag those timed NMs as NMs ("Adze drops it", not
    -- "(NM)"), so their kills weren't kept and a reload forgot them. Now an NM of the zone's NM
    -- list (aa_nms.lua) counts too, with or without a farm running
    if PF and PF.P then
        for _, e in ipairs(PF.P.nm or {}) do if N.pops_norm(e.name) == nm then hit = true; break end end
        if not hit then for _, d in ipairs(PF.P.drop or {}) do if d.nm and N.pops_norm(d.name) == nm then hit = true; break end end end
    end
    if not hit and N.nmw_names then local zn = N.nmw_names(); if zn and zn[nm] then hit = true end end
    if not hit then return end
    N.used['@nmk:' .. nm] = os.time()
    pcall(save_char)
    dbg(string.format('pop farm: %s killed (%s) at %s -- kept for its respawn wait.', mob, tostring(who), os.date('%H:%M')))
    if PF and PF.on then
        PF.due = PF.due or {}
        for k in pairs(PF.due) do if N.pops_norm(k) == nm then PF.due[k] = nil end end   -- worked out again from the kill
    end
end)
-- the respawn wait from a kept kill (v8.98): seconds left, or nil
function N.pf_kill_left(st)
    if not (N.used and st and st.mob) then return nil end
    local k = tonumber(N.used['@nmk:' .. N.pops_norm(st.mob)])
    if not k then return nil end
    local left = k + N.pf_resp(st) - os.time()
    return left > 0 and left or nil
end
function N.pf_due(PF, st)   -- true: the NM st waits for is (nearly) back
    if st and st.mob and PF.due and PF.due[st.mob] == nil then   -- v8.98: a kill kept on disk
        local left = N.pf_kill_left(st)
        if left then
            PF.due[st.mob] = os.clock() + left
            N.pf_say(PF, string.format('%s was killed at %s -- back in about %d min (%s); other steps meanwhile.', N.pops_pretty(st.mob),
                os.date('%H:%M', tonumber(N.used['@nmk:' .. N.pops_norm(st.mob)])), math.floor(left / 60 + 0.5), os.date('%H:%M', os.time() + left)))
        end
    end
    local due = st and PF.due and PF.due[st.mob]
    return due == nil or os.clock() >= due - 90
end
-- the step to do now: an NM that spawns on its own when it's (nearly) up; while it's
-- respawning, the next other step (unless it's back within 2.5 min: go wait for it)
function N.pf_wait_txt(PF, st)
    local w = st.wait_for
    if not (w and PF.due and PF.due[w.mob]) then return '' end
    return string.format(' -- while %s respawns (~%d min)', N.pops_pretty(w.mob), math.max(0, math.floor((PF.due[w.mob] - os.clock()) / 60 + 0.5)))
end
-- v9.10 (Mark, 12-29 18:35: "How's the farm going?" -- it stopped at 17:34): with Minhocao
-- respawning (Sodden Sandworm Husk missing) "while Minhocao respawns" picked "pop Glavoid" --
-- 3 tries at the ??? with 3 of its 4 key items, "Glavoid did not pop", the farm stopped. A pop
-- step is only picked once everything its NM pops with is held
function N.pf_pop_ready(PF, s)
    if s.k ~= 'pop' or not s.nm then return true end
    local P = PF.P or {}
    local e
    for _, x in ipairs(P.nm or {}) do if N.pops_norm(x.name) == N.pops_norm(s.nm) then e = x; break end end
    if not e then return true end
    local _, items, kis = N.pf_have(PF)
    for _, k in ipairs(e.kis or {}) do if not kis[k] then return false end end
    for _, i in ipairs(e.items or {}) do if not (items[i] and items[i].n > 0) then return false end end
    return true
end
function N.pf_pick(PF, steps)
    PF.due = PF.due or {}
    do   -- v9.10: pops not ready yet left out
        local keep = {}
        for _, s in ipairs(steps or {}) do if N.pf_pop_ready(PF, s) then keep[#keep + 1] = s end end
        steps = keep
    end
    for _, s in ipairs(steps or {}) do if s.k == 'camp' then N.pf_due(PF, s) end end   -- v8.98: kept kills first
    if PF.prefer then   -- v8.92: a timed NM seen up nearby: it first
        local want = PF.prefer
        PF.prefer = nil
        for _, s in ipairs(steps or {}) do
            if s.k == 'camp' and s.mob == want then PF.due[s.mob] = nil; return s end
        end
    end
    local wait
    local popwait
    for _, s in ipairs(steps or {}) do
        if PF.nodata and (PF.nodata[s.mob] or 0) > os.clock() then   -- v8.48: no spots for it yet
        elseif s.k == 'pop' and s.nm and (PF.due[s.nm] or 0) > os.clock() then   -- v8.78: its ??? didn't answer -- later
            if not popwait or PF.due[s.nm] < PF.due[popwait.nm] then popwait = s end
        elseif s.k == 'camp' then
            if N.pf_due(PF, s) then return s end
            if not wait or PF.due[s.mob] < PF.due[wait.mob] then wait = s end
        else
            if wait and PF.due[wait.mob] - os.clock() < 150 then return wait end
            s.wait_for = wait
            return s
        end
    end
    return wait or popwait
end
-- ===========================================================================
-- v8.28 ABYSSEA FARM FRAMEWORK (Mark, 12-28: "check how many traverser stones in
-- stock when the command starts in town, then get more from Joachim as needed, then
-- use the Horst teleport to abyssea, then enter abyssea, do NOT get atma reinfused
-- ... get visitant status. Then use reused time if there is any. Then add 60
-- minutes to the time if its at 60 or less. Otherwise don't add. If no previous
-- time, then get 120m time. All of this needs to be without menus ... use the
-- teleports in Abyssea to go to the closest teleport ... If the needed teleport is
-- not unlocked, make is VERY LOUD ... Note that you can't interact or trade to
-- objects if INVIS is on" / "this will be the framework for all abyssea farms").
-- Built from the server project's Abyssea scripts: Joachim (Port Jeuno) event 328,
-- finish option 6 = claim traverser stones; Conflux Surveyor event 2001, its
-- parameters (visitant?, time left, stored time, stones held, Rhapsody in Mauve),
-- finish option 2 + (stones << 16) = visitant status with the stored time and
-- that many stones (30 min each, 60 with Rhapsody; 120 min at most).
-- ===========================================================================
N.TRAV = {1271, 1272, 1273, 1274, 1275, 1276}   -- traverser stone key items
-- v8.30: how many you can hold (3, +1 for each Abyssite of Avarice)
function N.trav_cap()
    local n = 3
    for _, k in ipairs({1388, 1389, 1390}) do if has_ki(k) then n = n + 1 end end
    return n
end
-- v8.30 (Mark, 12-28: "Joachim is right next to Horst, so anytime you are about to
-- teleport with Horst for Abyssea, talk to joachim first to max out on traverser
-- stones (unless already maxed)"): in Port Jeuno, an Abyssea warp (Horst) with
-- fewer stones than you can hold -> Joachim first (no menu), then the trip
function N.joachim_gate(o, ctx, label, code)
    if opt('aby_auto') == false or zone_id() ~= 246 then return false end
    if not (o.kind == 'device' and o.map == 'abyssea' and o.dev and o.dev.kind == 'warp') then return false end
    if N.trav_held() >= N.trav_cap() or os.clock() - (N.JOA_T or -9999) < 300 then return false end
    N.JOA_T = os.clock()
    coroutine.schedule(function()
        N.STOCKING = true
        local have = N.trav_held()
        tell_ctx(ctx, string.format('%s: %d of %d traverser stones -- Joachim first (he is by Horst).', my_name(), have, N.trav_cap()))
        if not N.near_name('Joachim', 6) then
            local q = '#n246:-53:-10:Joachim'
            local oj, lj = best_for(q)
            if oj then run_option(oj, ctx, lj, q) end
            local t0 = os.clock()
            while os.clock() - t0 < 60 and not N.near_name('Joachim', 6) do coroutine.sleep(1) end
        end
        local w = N.near_name('Joachim', 6) and N.npc_open('Joachim')
        if w then
            local L = N.learned and N.learned['npcseq:246:Joachim']
            for i, st in ipairs(seq_parse(type(L) == 'string' and L or '328,6,0,0')) do
                coroutine.sleep(i == 1 and 0.5 or 0.7)
                N.npc_answer(w, st.opt, st.unk, st.auto)
            end
            local t1 = os.clock()
            while os.clock() - t1 < 4 and N.trav_held() <= have do coroutine.sleep(0.3) end
            N.npc_done(w)   -- v8.81
        end
        local now = N.trav_held()
        tell_ctx(ctx, string.format('%s: traverser stones %d of %d%s -- on to %s.', my_name(), now, N.trav_cap(),
            now > have and (' (+' .. (now - have) .. ')') or ' (none to claim right now)', tostring(label)))
        N.STOCKING = nil
        coroutine.sleep(1)
        run_option(best_for(code), ctx, label, code)
    end, 0)
    return true
end
function N.trav_held()
    local n = 0
    for _, k in ipairs(N.TRAV) do if has_ki(k) then n = n + 1 end end
    return n
end
function N.st_buff(id)
    local p = windower.ffxi.get_player()
    for _, b in ipairs(p and p.buffs or {}) do if b == id then return true end end
    return false
end
-- Invisible off (no talking / trading to an NPC or ??? with it on)
function N.no_invis()
    if not N.st_buff(69) then return false end
    packets.inject(packets.new('outgoing', 0x0F1, {['Buff'] = 69}))
    coroutine.sleep(1)
    return true
end
function N.near_name(name, r)
    for idx, nm in pairs(windower.ffxi.get_mob_list() or {}) do
        if nm == name then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and math.sqrt(m.distance or 9999) <= (r or 6) then return m end
        end
    end
end
-- the menu parameters of the last NPC event (0x034)
windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x034 or not N.AB_WANT or #data < 0x30 then return end
    local P = {}
    for i = 0, 7 do
        local o = 9 + i * 4
        P[i + 1] = data:byte(o) + data:byte(o + 1) * 256 + data:byte(o + 2) * 65536 + data:byte(o + 3) * 16777216
    end
    N.AB_EVT = {menu = data:byte(0x2D) + data:byte(0x2E) * 256, p = P, t = os.clock()}
end)
-- talk to npc (within 6y); w.got when its menu opened (Invisible taken off first)
function N.npc_open(npc, show)
    local mob = N.near_name(npc, 6)
    if not mob then return nil, npc .. ' is not within 6y' end
    windower.ffxi.run(false)
    if N.mounted and N.mounted() then N.dismount_wait() end
    N.no_invis()
    local w = {npc = mob.id, steps = {}, t = os.clock()}
    -- v8.81 (Mark, 12-29 09:20: "failed to get visitant status.. NO proceeding until we can get
    -- visitant status, and extension automatically bypassing menu"): your answer by hand to the
    -- Surveyor (06:15:54) and AA's (06:15:28) were the SAME bytes, and the server took only
    -- yours -- as with Joachim. The difference: AA let the menu be drawn on your screen and
    -- answered under it. Everywhere AA's answers work (Horst, gates, ???s, SuperWarp) the menu
    -- is never drawn. Now these menus aren't drawn either (show = true only for a pick by hand),
    -- and any menu the server opens after AA's answer is hidden and closed for you
    N.NPC_HIDE = (not show) and {npc = mob.id, t = os.clock(), w = w} or nil
    N.RT.wait_menu = w
    N.AB_EVT = nil
    N.AB_WANT = true
    set_target(mob.index)
    coroutine.sleep(0.2)
    packets.inject(packets.new('outgoing', 0x01A, {
        ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
    local t0 = os.clock()
    while os.clock() - t0 < 3 and not w.got do coroutine.sleep(0.1) end
    if N.RT.wait_menu == w then N.RT.wait_menu = nil end
    coroutine.sleep(0.3)
    N.AB_WANT = nil
    if not w.got then return nil, npc .. ' did not answer' end
    return w
end
function N.npc_answer(w, opt_i, unk, auto)
    -- v8.79 (Mark, 12-29 09:04: "failed to get stones from Joachim. Can we learn the packets for
    -- his menus so this works?"): your answer by hand (09:06:59) and AA's (09:04:02) are the same
    -- bytes (5B0A.. 93600F01 0600 0000 9300 0000 F600 4801) -- the server answered yours (0x052
    -- release) and not AA's. Your client sends an "update request" (0x016, your own index)
    -- around its answers, as the warp code (SuperWarp) does before every answer that works --
    -- AA sends it now too, a moment before the answer
    local me = windower.ffxi.get_player()
    if me and me.index then
        local up = packets.new('outgoing', 0x016)
        up['Target Index'] = me.index
        packets.inject(up)
        if coroutine.running() then coroutine.sleep(0.3) end
    end
    local pk = packets.new('outgoing', 0x05B)
    pk['Target'] = w.got.npc
    pk['Option Index'] = opt_i
    pk['_unknown1'] = unk or 0
    pk['Target Index'] = w.got.idx
    pk['Automated Message'] = auto and true or false
    pk['_unknown2'] = 0
    pk['Zone'] = zone_id()
    pk['Menu ID'] = w.got.menu
    local h = N.NPC_HIDE
    if h and h.w == w then h.t, h.answered, h.reopened = os.clock(), true, false end
    packets.inject(pk)
end
-- v8.81: done with a hidden NPC menu: a menu the server opened after AA's last answer is
-- closed the way your client closes it (option 0, 0x4000 -- your 06:16:06 / 09:20:13 answers)
function N.npc_done(w)
    local h = N.NPC_HIDE
    if not (h and h.w == w) then return end
    if h.reopened and w and w.got then
        coroutine.sleep(0.5)
        N.npc_answer(w, 0, 0x4000, false)
        dbg('npc menu: ' .. tostring(w.got.menu) .. ' closed after the answer (option 0, 0x4000)')
        coroutine.sleep(0.8)
    end
    if N.NPC_HIDE == h then N.NPC_HIDE = nil end
end
function N.aby_loud(PF, msg)
    for _ = 1, 3 do windower.add_to_chat(167, '[AA] !!! ' .. msg .. ' !!!') end
    N.pf_say(PF, msg)
end
-- walk to an NPC of zone z at x, y (in a coroutine); true when within 6y
function N.aby_walk_npc(PF, z, x, y, name)
    if N.near_name(name, 6) then return true end
    local q = string.format('#n%d:%d:%d:%s', z, x, y, name)
    local o, label = best_for(q)
    if not o then return false end
    run_option(o, PF.ctx, label, q)
    local t0 = os.clock()
    while N.PF == PF and PF.on and os.clock() - t0 < 1200 do
        coroutine.sleep(1)
        if N.near_name(name, 6) then coroutine.sleep(1); N.seek = nil; return true end   -- v8.32: no more cursor tries
    end
    return false
end
-- traverser stones: claimed from Joachim when fewer than nav.aby_stones (4)
function N.aby_stones(PF)
    local need = math.min(tonumber(opt('aby_stones')) or 99, N.trav_cap())   -- v8.30: as many as you can hold
    local have = N.trav_held()
    if have >= need then return true end
    N.pf_say(PF, string.format('%d traverser stone%s -- claiming more from Joachim (Port Jeuno) first.', have, have == 1 and '' or 's'))
    if not N.aby_walk_npc(PF, 246, -53, -10, 'Joachim') then N.pf_say(PF, 'did not get to Joachim -- going on with ' .. have .. '.'); return false end
    -- v8.58 (Mark, 12-29 02:46: "I just manually claimed a traverser stone from Joachim ...
    -- please capture that so it can be done without menus in the future"): his answer is
    -- menu 328 option 6 (kept as "kibuy:246:Joachim:1275"), the same AA sent -- but AA sent
    -- it 0.5 s into the menu and the server ignored it (02:45:51 "none to claim"), as with the
    -- Conflux Surveyor. Now 2 s in, and once more if no stone shows.
    local L = N.learned and (N.learned['npcseq:246:Joachim'] or N.learned['kibuy:246:Joachim:1275'])
    local steps = seq_parse(type(L) == 'string' and L or '328,6,0,0')
    for attempt = 1, 2 do
        local w = N.npc_open('Joachim')
        if not w then N.pf_say(PF, 'Joachim did not answer -- going on with ' .. have .. '.'); return false end
        for i, st in ipairs(steps) do coroutine.sleep(i == 1 and 3.5 or 0.7); N.npc_answer(w, st.opt, st.unk, st.auto) end   -- v8.79: 3.5 s in
        dbg(string.format('abyssea: Joachim stones answer %d sent (%s)', attempt, type(L) == 'string' and L or '328,6,0,0'))
        local t1 = os.clock()
        while os.clock() - t1 < 4 and N.trav_held() <= have do coroutine.sleep(0.3) end
        N.npc_done(w)   -- v8.81
        if N.trav_held() > have then break end
        coroutine.sleep(1.5)
    end
    local now = N.trav_held()
    N.pf_say(PF, string.format('traverser stones: %d (%s).', now, now > have and ('+' .. (now - have)) or 'none to claim right now'))
    return now > have
end
-- visitant status from the Conflux Surveyor of this Abyssea zone
-- v8.34: the Conflux Surveyor answered by hand -> its answers learned once visitant status shows
-- ("npcseq:surveyor:reuse" with no stones, ":stones" with some; the stones are filled in each time)
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if id ~= 0x05B or injected then return end
    local p = packets.parse('outgoing', data)
    local mob = p['Target Index'] and windower.ffxi.get_mob_by_index(p['Target Index'])
    if not (mob and mob.name == 'Conflux Surveyor') then return end
    local c = N.SV_CAP
    if not c or os.clock() - c.t > 60 then c = {seq = {}, t = os.clock(), had = N.st_buff(285)}; N.SV_CAP = c end
    c.seq[#c.seq + 1] = {menu = p['Menu ID'] or 0, opt = p['Option Index'] or 0, unk = p['_unknown1'] or 0, auto = p['Automated Message'] and true or false}
    if p['Automated Message'] then return end
    N.SV_CAP = nil
    coroutine.schedule(function()
        local t0 = os.clock()
        while os.clock() - t0 < 6 and not N.st_buff(285) do coroutine.sleep(0.3) end
        if not N.st_buff(285) or not N.learned then return end
        local last = c.seq[#c.seq]
        -- v8.39: only an answer that gave status / time: not closing the menu (option 0)
        -- and, for "reuse", only when you weren't visitant before
        if (last.opt or 0) == 0 or ((last.unk or 0) == 0 and c.had) then return end
        local k = 'npcseq:surveyor:' .. ((last.unk or 0) > 0 and 'stones' or 'reuse')
        N.learned[k] = seq_str(c.seq)
        if N.save_learned then pcall(N.save_learned) end
        dbg('learned: Conflux Surveyor (' .. k .. ') = ' .. N.learned[k])
        say('learned the Conflux Surveyor\'s visitant answers -- AA gets visitant status by itself from now on.')
    end, 0)
end)
-- v8.62: every menu packet to / from the Conflux Surveyor, Joachim and Horst (yours and AA's)
-- goes to the debug log as hex, to find what makes the server take yours and not AA's
N.SNIFF_NPC = {['Conflux Surveyor'] = true, ['Joachim'] = true, ['Horst'] = true}
-- v8.67: "Your visitant status will wear off in 119 minutes." / "...has been set to 68
-- minutes." / "...extended by 51 minutes." -- the end time kept from chat (yours by hand too)
windower.register_event('incoming text', function(original)
    local s = tostring(original or '')
    if not s:find('isitant status', 1, true) then return end
    local m = tonumber(s:match('wear off in (%d+) minute')) or tonumber(s:match('has been set to (%d+) minute'))
    if not m then return end
    N.AB_VIS_END = os.clock() + m * 60
    if N.used then
        N.used['@visitant_end'] = os.time() + m * 60
        if os.clock() - (N.VIS_SAVE_T or -999) > 60 then N.VIS_SAVE_T = os.clock(); pcall(save_char) end
    end
end)
-- v8.82 (Mark, 12-29 10:12: "I can't enter abyssea right now... we need to be able to see that
-- message, and pause for that amount of time ... but still with a heartbeat"): the Maw said
-- "Your body cannot cope with further strain.You must rest for another 13 minutes." (10:07:41)
-- and AA went on "on the way to Abyssea - Tahrongi" for 5+ min. Now the time is read from
-- chat (kept on disk for a reload), and AA waits it out with a line every 30 s
windower.register_event('incoming text', function(original)
    local s = tostring(original or '')
    if not s:find('cannot cope with further strain', 1, true) then return end
    -- v8.89 (Mark, 12-29 12:44: red "waiting 52 min 19 s", then blue "0 min 50 s left"): the
    -- line comes 2-3 times and one copy has colour codes round the number -- not read, it
    -- counted as 1 min and cut the wait to 80 s. Codes taken out; the wait only ever grows
    local c = s:gsub('[%z\1-\31\127-\255]', ' ')
    local m = tonumber(c:match('rest for another%s+(%d+)%s*minute'))
    local e = os.clock() + (m or 1) * 60 + 20
    if not m and (N.ABY_REST_END or 0) > os.clock() then return end
    if e <= (N.ABY_REST_END or 0) then return end
    N.ABY_REST_END = e
    if N.used then N.used['@aby_rest_end'] = os.time() + (m or 1) * 60 + 20; pcall(save_char) end
end)
function N.aby_rest_left()
    local l = (N.ABY_REST_END or 0) - os.clock()
    if l <= 0 and N.used and tonumber(N.used['@aby_rest_end']) then   -- after a reload
        l = N.used['@aby_rest_end'] - os.time()
        if l > 0 then N.ABY_REST_END = os.clock() + l end
    end
    return math.max(0, l)
end
-- wait out the Abyssea re-entry rest (in a coroutine), a heartbeat every 30 s
function N.aby_rest_wait(PF)
    local l = N.aby_rest_left()
    if l <= 0 then return true end
    if N.armed then walk_stop(N.armed); N.armed = nil end
    if N.cur then release_menu(N.cur); N.cur = nil end
    N.pending, N.goal, N.seek = nil, nil, nil
    windower.ffxi.run(false)
    -- v8.89: said loudly once per lockout; then a plain line once a minute
    local msg = string.format('Abyssea re-entry lockout ("your body cannot cope with further strain") -- waiting %d min %02d s, then going in', math.floor(l / 60), math.floor(l % 60))
    if os.clock() - (N.ABY_REST_LOUD or -9999) > 1800 then N.ABY_REST_LOUD = os.clock(); N.aby_loud(PF, msg) else N.pf_say(PF, msg .. '.') end
    local hb = os.clock()
    while N.PF == PF and PF.on do
        l = N.aby_rest_left()
        if l <= 0 then break end
        if os.clock() - hb >= 60 then   -- v8.89: once a minute
            hb = os.clock()
            N.pf_say(PF, string.format('waiting out the Abyssea re-entry lockout: %d min %02d s left.', math.floor(l / 60), math.floor(l % 60)))
        end
        coroutine.sleep(1)
    end
    if not (N.PF == PF and PF.on) then return false end
    if N.used then N.used['@aby_rest_end'] = nil; pcall(save_char) end
    N.pf_say(PF, 'Abyssea re-entry lockout over -- going in.')
    return true
end
-- v9.07 (Mark, 12-29 15:19: "I notice that Glavoid absorbs a bunch of HP.. is there a way to
-- avoid that?"): from when Glavoid readies Gorge / Disgorge until a few s after, every hit
-- heals it ("The Glavoid recovers 13090 hit points!", Upheaval: "recovers 41147 HP"). A move
-- like that is learned (absorb:<mob>:<move>, shipped: a hit "recovers" within 15 s of the
-- move) and from then on AA holds weapon skills (red proc ones too) from its "readies" until
-- 7 s after it goes off
N.ABS_HOLD, N.ABS_MOB = 0, nil
windower.register_event('action', function(act)
    if type(act) ~= 'table' or not act.actor_id then return end
    local cat = act.category
    if cat ~= 7 and cat ~= 11 then return end
    local t = windower.ffxi.get_mob_by_target('t')
    if not (t and t.id == act.actor_id and t.name) then return end
    if cat == 7 and tonumber(act.param) == 28787 then return end   -- interrupted
    local a1 = act.targets and act.targets[1] and act.targets[1].actions and act.targets[1].actions[1]
    local id = cat == 7 and (a1 and a1.param) or act.param
    local mv = aa_mab and aa_mab(id)
    if not mv then return end
    N.LAST_MOVE = {id = t.id, name = t.name, move = mv, t = os.clock()}
    if N.learned and N.learned['absorb:' .. t.name .. ':' .. mv] then
        N.ABS_HOLD, N.ABS_MOB = os.clock() + (cat == 7 and 12 or 7), t.id
        if cat == 7 then windower.add_to_chat(207, string.format('[AA] %s: %s readies %s (your damage heals it) -- weapon skills held until it is over.', my_name(), t.name, mv)) end
    end
end)
windower.register_event('incoming text', function(original)
    local L = N.LAST_MOVE
    if not (L and os.clock() - L.t < 15 and N.learned) then return end
    local s = tostring(original or ''):gsub('[%z\1-\31\127]', '')
    local me = my_name()
    if not (s:find(me, 1, true) and s:find('recovers', 1, true) and s:find(L.name, 1, true)) then return end
    local k = 'absorb:' .. L.name .. ':' .. L.move
    if N.learned[k] then return end
    N.learned[k] = true
    pcall(save_learned)
    N.ABS_HOLD, N.ABS_MOB = os.clock() + 7, L.id
    windower.add_to_chat(207, string.format('[AA] %s: learned -- after %s, %s heals from your damage; weapon skills held through it from now on.', my_name(), L.move, L.name))
end)
-- ===========================================================================
-- v9.19 (Mark, 12-30 07:57: "find out why Shadow died in abyssea, see if there is a fix"):
-- 06:46:35 "[Tefenet] Mortal Blast" readied, 06:46:36 "Shadowhammer was defeated by Tefenet" --
-- at full HP. Mortal Blast is a gaze: instant KO for whoever faces Tefenet; turning around
-- avoids it (the first one in 23 Tefenet fights). Now: a mob that is your target or is on you
-- (25y) readies a gaze move -> AA stops running and turns its back to it until the move goes
-- off (6 s at most), weapon skills held, AA's own facing (and "Unable to see" re-facing)
-- held; then it faces the mob again. Gaze moves: N.GAZE_MOVES (shipped) + learned
-- gaze:<move> = true (nav_learned). nav.gaze_turn = false: off.
-- ===========================================================================
N.GAZE_MOVES = {['Mortal Blast'] = true, ['Blink of Peril'] = true, ['Chaotic Eye'] = true, ['Mortal Ray'] = true,
                ['Petro Eyes'] = true, ['Blank Gaze'] = true, ['Baleful Gaze'] = true, ['Death Gaze'] = true}
N.GAZE_UNTIL, N.GAZE_MOB = 0, nil
function aa_gaze_hold() return os.clock() < (N.GAZE_UNTIL or 0) end
function N.is_gaze(mv)
    return mv and (N.GAZE_MOVES[mv] or (N.learned and N.learned['gaze:' .. mv])) and true or false
end
function N.gaze_turn(mob_id, secs)
    N.GAZE_UNTIL, N.GAZE_MOB = os.clock() + secs, mob_id
    if N.GAZE_BUSY then return end
    N.GAZE_BUSY = true
    coroutine.schedule(function()
        windower.ffxi.run(false)
        local m
        while os.clock() < (N.GAZE_UNTIL or 0) do
            local me = windower.ffxi.get_mob_by_target('me')
            m = windower.ffxi.get_mob_by_id(N.GAZE_MOB)
            if not (m and me and m.x and me.x) or (m.hpp or 0) <= 0 or (me.hpp or 0) <= 0 then break end
            windower.ffxi.turn(-math.atan2(m.y - me.y, m.x - me.x) + math.pi)
            coroutine.sleep(0.15)
        end
        N.GAZE_UNTIL, N.GAZE_BUSY = 0, nil
        local me = windower.ffxi.get_mob_by_target('me')
        m = windower.ffxi.get_mob_by_id(N.GAZE_MOB)
        if m and me and m.x and me.x and (m.hpp or 0) > 0 then windower.ffxi.turn(-math.atan2(m.y - me.y, m.x - me.x)) end
    end, 0)
end
windower.register_event('action', function(act)
    if type(act) ~= 'table' or not act.actor_id or opt('gaze_turn') == false then return end
    local cat = act.category
    if cat ~= 7 and cat ~= 11 then return end
    if cat == 11 and act.actor_id == N.GAZE_MOB and aa_gaze_hold() then   -- it went off: face back in a moment
        N.GAZE_UNTIL = math.min(N.GAZE_UNTIL, os.clock() + 0.6)
        return
    end
    if cat ~= 7 then return end
    if tonumber(act.param) == 28787 then   -- interrupted
        if act.actor_id == N.GAZE_MOB then N.GAZE_UNTIL = 0 end
        return
    end
    local a1 = act.targets and act.targets[1] and act.targets[1].actions and act.targets[1].actions[1]
    local mv = aa_mab and aa_mab(a1 and a1.param)
    if not N.is_gaze(mv) then return end
    local me = windower.ffxi.get_mob_by_target('me')
    local mob = windower.ffxi.get_mob_by_id(act.actor_id)
    if not (me and mob and me.x and mob.x) or mob.spawn_type ~= 16 then return end
    local t = windower.ffxi.get_mob_by_target('t')
    local on_me = act.targets[1] and act.targets[1].id == me.id
    local d = math.sqrt((mob.x - me.x) ^ 2 + (mob.y - me.y) ^ 2)
    if not ((t and t.id == mob.id) or (on_me and d <= 25)) then return end
    N.gaze_turn(mob.id, 6)
    windower.add_to_chat(207, string.format('[AA] %s: %s readies %s (gaze) -- turning away until it is over.', my_name(), mob.name, mv))
    dbg(string.format('GAZE: %s readies %s (%.1fy) -- back turned.', mob.name, mv, d))
end)
function aa_ws_hold()
    if aa_gaze_hold() then return true end   -- v9.19: back turned to a gaze
    if os.clock() >= (N.ABS_HOLD or 0) then return false end
    local t = windower.ffxi.get_mob_by_target('t')
    return t ~= nil and t.id == N.ABS_MOB
end
-- v9.11 (Mark, 12-29 18:38: "Can we build some integration where Claude can reload and restart
-- AA, and the restart the farm? I'm not at home"): a remote inbox. Every 3 s AA reads
-- data/remote/<you>.txt (or data/remote/cmd.txt): one command a line --
--   aa <anything>          an AA command (aa farm Glavoid Shell, aa stop, aa farm status ...)
--   lua r autoattack       reload AA (the lines after it run in the new AA)
--   gs <anything>          a GearSwap command
--   wait <seconds>         a pause
-- Anything else is refused. The file is emptied as it is read; what ran (and what AA said in
-- chat for 20 s after) goes to data/remote/<you>_out.txt, for the one who sent it
N.RMT = {t = 0}
function N.rmt_dir() return windower.addon_path .. 'data/remote/' end
function N.rmt_out(s)
    local f = io.open(N.rmt_dir() .. my_name() .. '_out.txt', 'a')
    if f then f:write(os.date('%Y-%m-%d %H:%M:%S ') .. s .. '\n'); f:close() end
end
function N.rmt_ok(l)
    l = l:lower()
    return l:match('^aa%s') or l == 'aa' or l:match('^lua r autoattack$') or l:match('^lua reload autoattack$')
        or l:match('^gs%s') or l:match('^wait%s+%d+%.?%d*$')
        or l:match('^lua [lr] bridge$') or l:match('^lua load bridge$') or l:match('^lua reload bridge$')   -- v9.14: the Bridge addon
end
function N.rmt_read()
    for _, nm in ipairs({my_name() .. '.txt', 'cmd.txt'}) do
        local p = N.rmt_dir() .. nm
        local f = io.open(p, 'r')
        if f then
            local s = f:read('*a') or ''
            f:close()
            if s:find('%S') then
                local w = io.open(p, 'w'); if w then w:close() end   -- emptied: run once
                local lines = {}
                for l in s:gmatch('[^\r\n]+') do l = l:gsub('^%s+', ''):gsub('%s+$', ''); if l ~= '' and not l:match('^#') then lines[#lines + 1] = l end end
                return lines, p
            end
        end
    end
end
function N.rmt_run(lines, path)
    N.RMT.busy = true
    coroutine.schedule(function()
        for i, l in ipairs(lines) do
            if not N.rmt_ok(l) then
                N.rmt_out('REFUSED: ' .. l)
            elseif l:lower():match('^wait') then
                coroutine.sleep(math.min(tonumber(l:match('(%d+%.?%d*)')) or 1, 600))
            elseif l:lower():match('^lua r') then
                -- the rest after the reload: back into the file for the new AA
                local rest = {}
                for k = i + 1, #lines do rest[#rest + 1] = lines[k] end
                if #rest > 0 then
                    local f = io.open(path, 'w'); if f then f:write(table.concat(rest, '\n') .. '\n'); f:close() end
                end
                N.rmt_out('ran: lua r autoattack' .. (#rest > 0 and string.format(' (%d line%s after it run in the new AA)', #rest, #rest == 1 and '' or 's') or ''))
                windower.add_to_chat(207, '[AA] remote: reloading AA.')
                coroutine.sleep(0.5)
                windower.send_command('lua r autoattack')
                return
            else
                windower.add_to_chat(207, '[AA] remote: ' .. l)
                N.rmt_out('ran: ' .. l)
                N.RMT.echo = os.clock() + 20
                windower.send_command(l)
                coroutine.sleep(1)
            end
        end
        N.RMT.busy = nil
    end, 0)
end
windower.register_event('prerender', function()
    local now = os.clock()
    if now < (N.RMT.t or 0) or N.RMT.busy then return end
    N.RMT.t = now + 3
    if not N.RMT.ready then   -- the folder, and a few s after load first
        N.RMT.ready = now + 5
        if windower.create_dir and not (windower.dir_exists and windower.dir_exists(N.rmt_dir())) then pcall(windower.create_dir, N.rmt_dir()) end
        return
    end
    if now < N.RMT.ready then return end
    local lines, p = N.rmt_read()
    if lines then N.rmt_run(lines, p) end
end)
-- v9.14 (Mark, 12-29 21:39: "let's build bridge"): the farm status for the Bridge addon (and
-- anything else outside the game) -- data/remote/<you>_farm.txt, every 30 s while a pop farm
-- is known: the lines of aa farm status (pf_status does not sleep)
windower.register_event('prerender', function()
    local now = os.clock()
    if now < (N.FST_T or 0) then return end
    N.FST_T = now + 30
    local PF = N.PF
    local nm = my_name()
    if not (PF and PF.P and nm ~= '') then return end
    local lines = {os.date('%Y-%m-%d %H:%M:%S') .. (PF.on and ' running' or ' not running')}
    local ok = pcall(N.pf_status, PF, function(s) lines[#lines + 1] = tostring(s):gsub('^%[AA%]%s*', '') end)
    if not ok then return end
    local f = io.open(N.rmt_dir() .. nm .. '_farm.txt', 'w')
    if f then f:write(table.concat(lines, '\n') .. '\n'); f:close() end
end)
-- what AA says in chat for 20 s after a remote command goes to the out file too
windower.register_event('incoming text', function(text)
    if not (N.RMT.echo and os.clock() < N.RMT.echo) then return end
    local s = tostring(text or ''):gsub('[%z\1-\31\127]', '')
    if s:find('[AA]', 1, true) and not s:find('remote:', 1, true) then N.rmt_out('  ' .. s) end
end)
function N.sniff_hex(s) return (tostring(s or ''):gsub('.', function(c) return string.format('%02X', c:byte()) end)) end
windower.register_event('outgoing chunk', function(id, data, modified, injected)
    if id ~= 0x05B and id ~= 0x05C and id ~= 0x01A and id ~= 0x016 then return end
    local ok, p = pcall(packets.parse, 'outgoing', data)
    local idx = ok and p and (p['Target Index'] or p['Target index'])
    local mob = idx and windower.ffxi.get_mob_by_index(idx)
    if id ~= 0x016 and not (mob and N.SNIFF_NPC[mob.name]) then return end
    if id == 0x016 and os.clock() - (N.SNIFF_T or -99) > 30 then return end
    if id ~= 0x016 then N.SNIFF_T = os.clock() end
    dbg(string.format('sniff out 0x%03X %s %s: %s', id, injected and 'AA' or 'you', tostring(mob and mob.name or ''), N.sniff_hex(data)))
end)
windower.register_event('incoming chunk', function(id, data)
    if os.clock() - (N.SNIFF_T or -99) > 30 then return end
    if id ~= 0x034 and id ~= 0x032 and id ~= 0x052 and id ~= 0x05C and id ~= 0x033 then return end
    dbg(string.format('sniff in 0x%03X: %s', id, N.sniff_hex(data:sub(1, 64))))
end)
N.SURVEYOR = {[15] = {133, -824}, [45] = {1, -682}, [132] = {-470, 786}, [215] = {-147, -176}, [216] = {642, 321},
    [217] = {-316, 684}, [218] = {411, 331}, [253] = {-222, -526}, [254] = {-530, -778}}
-- v8.37: visitant time left (s): the buff timer, else the end time kept on disk; 0 = no status
function N.vis_left()
    if not N.st_buff(285) then return 0 end
    local l = aa_buff_left and aa_buff_left(285)
    if l and l <= 7300 then return l end   -- v8.40: "574718 min left" -- that timer isn't Visitant's real one
    local e = N.used and N.used['@visitant_end']
    if e then return math.max(0, e - os.time()) end
    return nil
end
function N.aby_visitant(PF, top)
    local z = zone_id()
    local sp = N.SURVEYOR[z]
    if not sp then return false end
    N.pf_say(PF, 'visitant status first -- to the Conflux Surveyor.')
    do   -- v8.88: 975y on foot at 12:26 -- by conflux when it is far
        local m = windower.ffxi.get_mob_by_target('me')
        if m and m.x and math.sqrt((m.x - sp[1]) ^ 2 + (m.y - sp[2]) ^ 2) > 150 then
            N.aby_hop(PF, sp[1], sp[2])
            if not (N.PF == PF and PF.on) then return false end
        end
    end
    if not N.aby_walk_npc(PF, z, sp[1], sp[2], 'Conflux Surveyor') then N.pf_say(PF, 'did not get to the Conflux Surveyor.'); return false end
    local w, why = N.npc_open('Conflux Surveyor')
    if not w then N.pf_say(PF, tostring(why)); return false end
    local t0 = os.clock()
    while os.clock() - t0 < 2 and not N.AB_EVT do coroutine.sleep(0.1) end
    local E = N.AB_EVT
    if not E then N.npc_answer(w, 0, 0x4000, false); N.npc_done(w); N.pf_say(PF, 'the Conflux Surveyor menu gave no numbers -- get visitant status by hand.'); return false end
    local P = E.p
    local real = P[1] == 3
    local cur = real and P[2] or P[3]
    -- v9.05 (Mark, 12-29 15:02: "can you validate that it successfully added visitant time from
    -- conflux surveyor? I didn't see the time go up... I think we are still at 34m left"): with
    -- visitant on, the menu's number is the status's full length (7200 at 14:59:12 with 37 min
    -- left), not the time left -- read as 120 min, nothing was added. The time left is the
    -- buff's own (the "wears off in N minutes" lines / the buff timer)
    if real then
        local l = N.vis_left() or (N.AB_VIS_END and math.max(0, N.AB_VIS_END - os.clock())) or nil
        if l then
            if math.abs(l - cur) > 120 then dbg(string.format('visitant: the menu says %d s, your status has %d s left -- going by your status.', cur, l)) end
            cur = math.floor(l)
        end
    end
    local held, per = P[4] or 0, ((P[6] or 0) ~= 0) and 3600 or 1800
    local want = (cur <= 0 and 7200) or (cur <= 3600 and 3600) or 0
    if top then want = math.max(0, 7200 - cur) end   -- v8.29: topping up for another loop: as far as 120 min
    local stones = math.min(math.ceil(want / per), held)
    if want > 0 and stones * per < want then
        N.aby_loud(PF, string.format('only %d traverser stone%s -- visitant status short of %d min', held, held == 1 and '' or 's', math.floor((cur + want) / 60)))
    end
    coroutine.sleep(0.6)
    if real and stones == 0 then
        N.npc_answer(w, 0, 0x4000, false)   -- enough time left: close the menu (v8.81: as your client does)
        N.npc_done(w)
        N.pf_say(PF, string.format('visitant status: %d min left -- nothing added.', math.floor(cur / 60)))
        N.AB_VIS_END = os.clock() + cur   -- v8.29
        N.used['@visitant_end'] = os.time() + cur; pcall(save_char)   -- v8.37: kept for a reload
        return true
    end
    if not real and cur <= 0 and stones == 0 then
        N.npc_answer(w, 0, 0x4000, false); N.npc_done(w)
        N.aby_loud(PF, 'NO VISITANT STATUS -- no stored time and no traverser stones (Joachim, Port Jeuno)')
        return false
    end
    -- v8.34: the answers you gave by hand (learned), the stones put in the last one;
    -- else the server project's (option 2 + stones)
    -- v8.35 (Mark's answers, 12-29 00:20: "2001,2,0,0" to take the stored time, then
    -- "2001,3,1,0" to add a stone once visitant): option 2 (+ stones) when you aren't
    -- visitant yet, option 3 + stones when you are -- and his first answer came 8 s
    -- into the menu (AA's at 0.6 s was ignored): AA waits 2 s, and sends it once more
    -- if no status shows
    local function lopt(k, d)
        local L = N.learned and N.learned['npcseq:surveyor:' .. k]
        local s = type(L) == 'string' and seq_parse(L) or nil
        local o = s and s[#s] and s[#s].opt
        if not o or o == 0 then return d end   -- v8.39: option 0 = closing the menu (learned by mistake)
        return o
    end
    local optn = real and lopt('stones', 3) or lopt('reuse', 2)
    -- v8.54 (Mark, 12-29 02:22: "I had to manually get visitant status again, and had to
    -- then extend it ... do it automatically next time without menus"): retail takes the
    -- stored time with option 2 and NO stones (his answer "2001,2,0,0": "Traverser stones
    -- expended: 0") -- AA sent option 2 with 1 stone, which the server ignored. Stones
    -- go in a second talk once visitant: option 3 + stones ("2001,3,1,0": "extended by
    -- 69 minutes"). Option 2 + stones only when there is no stored time.
    local first = real and stones or ((cur > 0) and 0 or stones)
    local later = (not real and cur > 0) and stones or 0
    coroutine.sleep(2)
    for attempt = 1, 2 do
        N.npc_answer(w, optn, first, false)
        dbg(string.format('voidwalker/abyssea: Conflux Surveyor answer %d: menu %s option %d stones %d', attempt, tostring(w.got.menu), optn, first))
        local t1 = os.clock()
        while os.clock() - t1 < 5 and not N.st_buff(285) do coroutine.sleep(0.3) end
        if N.st_buff(285) then break end
    end
    N.npc_done(w)   -- v8.81: the menu the server opens after it (your visitant time) closed
    if real and first > 0 then   -- v9.05: did it go up?
        coroutine.sleep(2.5)
        local l2 = N.vis_left()
        if l2 and l2 > cur + 300 then
            N.pf_say(PF, string.format('visitant status topped up: %d min left now (was %d), %d stone%s used.', math.floor(l2 / 60), math.floor(cur / 60), first, first == 1 and '' or 's'))
        else
            N.aby_loud(PF, string.format('visitant status did not go up (%s min left) -- the Surveyor took no stones', l2 and tostring(math.floor(l2 / 60)) or '?'))
        end
    end
    if N.st_buff(285) and later > 0 then   -- v8.54: then the stones, in a second talk
        coroutine.sleep(2)
        local w2 = N.npc_open('Conflux Surveyor')
        if w2 then
            local t2 = os.clock()
            while os.clock() - t2 < 2 and not N.AB_EVT do coroutine.sleep(0.1) end
            coroutine.sleep(2)
            local o3 = lopt('stones', 3)
            N.npc_answer(w2, o3, later, false)
            dbg(string.format('voidwalker/abyssea: Conflux Surveyor extend: menu %s option %d stones %d', tostring(w2.got.menu), o3, later))
            coroutine.sleep(3)
            N.npc_done(w2)   -- v8.81
        else
            N.aby_loud(PF, string.format('visitant status taken, but the Conflux Surveyor did not answer the second time -- %d min only (add stones by hand)', math.floor(cur / 60)))
            stones = 0
        end
    end
    N.AB_VIS_END = os.clock() + math.min(7200, cur + stones * per)   -- v8.29
    N.used['@visitant_end'] = os.time() + math.min(7200, cur + stones * per); pcall(save_char)   -- v8.37
    if not N.st_buff(285) then
        -- v8.62 (Mark, 12-29 03:00: "i also just had to get visitant status by hand, and then
        -- extend by hand"): AA's answer (02:59:11, menu 2001 option 2, 0 stones) is the very
        -- one you gave (02:59:33) and the server still ignored it. Until the difference is
        -- found (every packet of these menus goes to the debug log now), the farm doesn't
        -- stop: the menu is opened for you, AA waits up to 3 min for visitant status (your
        -- pick, then your extension if you add stones) and carries on by itself.
        N.aby_loud(PF, 'pick visitant status in the Conflux Surveyor menu now (then talk to him again to add stones if you want) -- AA waits up to 3 min and carries on')
        N.npc_open('Conflux Surveyor', true)   -- v8.81: drawn, for your pick
        local t3 = os.clock()
        while N.PF == PF and PF.on and os.clock() - t3 < 180 and not N.st_buff(285) do coroutine.sleep(0.5) end
        if not N.st_buff(285) then
            N.aby_loud(PF, 'NO VISITANT STATUS from the Conflux Surveyor -- aa farm stopped')
            N.pf_stop('no visitant status')
            return false
        end
        local t4 = os.clock()   -- a little time for the second talk (stones)
        while N.PF == PF and PF.on and os.clock() - t4 < 25 do coroutine.sleep(0.5) end
        local l = N.vis_left()
        if l and l > 0 then N.AB_VIS_END = os.clock() + l; N.used['@visitant_end'] = os.time() + l; pcall(save_char) end
        N.pf_say(PF, string.format('visitant status: %s min -- going on.', l and tostring(math.floor(l / 60)) or '?'))
        return true
    end
    N.pf_say(PF, string.format('visitant status: %d min%s%s (Atma left as it is).', math.floor(math.min(7200, cur + stones * per) / 60),
        cur > 0 and string.format(' -- %d min reused', math.floor(cur / 60)) or '', stones > 0 and string.format(', %d stone%s used', stones, stones == 1 and '' or 's') or ''))
    return true
end
-- in this Abyssea zone: a Veridical Conflux closer to (x, y) when that beats running;
-- one that isn't unlocked but would be faster: VERY LOUD, once per farm
-- v8.52 (Mark, 12-29: "#2 conflux appears to be faster to the Canyon Eft"): the walk
-- lengths are straight lines -- from #1 (by the Maw) the Canyon Eft is 414y as the
-- crow flies but far round the cliffs. The best few ways get the PlayerNav mesh's
-- real walking length (walk from you, or the walk on from where a conflux lands)
function N.mesh_len(z, a, b)
    local M = N.mesh()
    if not (M and M.has(z)) then return nil end
    local w = M.detour(z, a, b, nil, true)
    if not (w and #w > 0) then return nil end
    local len, px, py = 0, a.x, a.y
    for _, p in ipairs(w) do len = len + math.sqrt((p.x - px) ^ 2 + (p.y - py) ^ 2); px, py = p.x, p.y end
    return len + math.sqrt((b.x - px) ^ 2 + (b.y - py) ^ 2)
end
function N.aby_mesh_times(z, opts, x, y)
    local me = windower.ffxi.get_mob_by_target('me')
    if not (me and me.x) then return end
    local spd = speed()
    local n = 0
    for _, o in ipairs(opts) do
        if n >= 5 then break end
        if not o.locked and o.arrive and o.arrive > 40 then
            local a
            if o.kind == 'here' then a = {x = me.x, y = me.y, z = tonumber(me.z) or 0}
            elseif o.kind == 'device' and o.map == 'abyssea' then
                local lx, ly = land_spot(o.map, o.entry)
                if lx then a = {x = lx, y = ly, z = tonumber(o.entry and o.entry.z) or tonumber(me.z) or 0} end
            end
            if a then
                n = n + 1
                local L = N.mesh_len(z, a, {x = x, y = y})
                if L and L > o.arrive then
                    o.time = o.time + (L - o.arrive) / spd
                    o.arrive = L
                    o.meshed = true
                elseif not L and o.kind == 'here' then
                    -- v8.63: the mesh finds no way from where you stand -- walking straight
                    -- there runs into the walls (03:00, the camp by the Maw): a conflux first
                    o.time = o.time * 2.5 + 60
                    o.nomesh = true
                end
            end
        end
    end
    table.sort(opts, function(p, q) return (p.time or 0) < (q.time or 0) end)
end
function N.aby_hop(PF, x, y)
    local z = zone_id()
    local opts = route(z, nil, nil, {x = x, y = y})
    -- v9.03 (Mark, 12-29 14:56: "use the Veridical Conflux #08 is not working"): the hop picked
    -- "-> Abyssea - Tahrongi - Cavernous Maw" (14:42 at #06, 14:56 at #08) -- in the conflux menu
    -- that is the way OUT of Abyssea (the warp data's exit, a zone change), not a spot inside;
    -- it didn't go off, but would have put you out (and the re-entry lockout on). Never for a
    -- hop inside the zone
    do
        local keep = {}
        for _, o in ipairs(opts) do
            local lbl = tostring(o.entry and (o.entry.label or o.entry.name) or '')
            if not (o.kind == 'device' and o.map == 'abyssea' and lbl:find('Cavernous Maw', 1, true)) then keep[#keep + 1] = o end
        end
        opts = keep
    end
    N.aby_mesh_times(z, opts, x, y)   -- v8.52
    local best = nil
    for _, o in ipairs(opts) do if not o.locked then best = o; break end end
    -- v8.41 (Mark, 12-29: "it again tried to run 959y instead of going back 50y to the
    -- vertical conflux. can it tell where I am?"): what it weighed, in the log and chat
    local me_p = windower.ffxi.get_mob_by_target('me')
    local lines = {}
    for k = 1, math.min(#opts, 4) do
        local o = opts[k]
        lines[#lines + 1] = string.format('%s [%ds%s]', opt_how(o), math.floor((o.time or 0) + 0.5), o.locked and ', locked' or '')
    end
    local where = me_p and me_p.x and string.format('you at (%d, %d), next step at (%d, %d), %dy', me_p.x, me_p.y, x, y,
        math.sqrt((me_p.x - x) ^ 2 + (me_p.y - y) ^ 2)) or '?'
    dbg('aby hop: ' .. where .. ' -- ' .. table.concat(lines, ' | '))
    N.pf_say(PF, 'ways (' .. where .. '): ' .. (#lines > 0 and table.concat(lines, ' | ') or 'none'))
    -- v9.18: the last step failed on the way (stuck): a conflux this time, if there is one
    if PF.force_hop and not (best and best.kind == 'device' and best.map == 'abyssea') then
        for _, o in ipairs(opts) do
            if not o.locked and o.kind == 'device' and o.map == 'abyssea' then
                N.pf_say(PF, string.format('the last walk got stuck -- %s this time instead of walking.', opt_how(o)))
                best = o
                break
            end
        end
    end
    -- the nearest conflux beats running by its own sums (walk to it + its menu + walk on)
    if not (best and best.kind == 'device' and best.map == 'abyssea') then
        local spd = speed()
        for _, o in ipairs(opts) do
            if not o.locked and o.kind == 'device' and o.map == 'abyssea' and best and o.time + 20 < (best.time or 1e9) then best = o; break end
        end
    end
    PF.warned = PF.warned or {}
    for _, o in ipairs(opts) do
        if o.locked and o.map == 'abyssea' and (not best or o.time < best.time - 15) then
            local nm = (o.entry and (o.entry.label or o.entry.zone_name)) or 'a Veridical Conflux'
            if not PF.warned[nm] then
                PF.warned[nm] = true
                N.aby_loud(PF, string.format('%s in %s is NOT UNLOCKED -- unlock it to make these farms faster (using the next closest way)', nm, zname(z)))
            end
        end
    end
    if not (best and best.kind == 'device' and best.map == 'abyssea') then
        -- v8.70: why no teleport
        local alt
        for _, o in ipairs(opts) do if not o.locked and o ~= best and o.kind == 'device' then alt = o; break end end
        if best then
            N.pf_say(PF, string.format('walking there: %s [%ds]%s.', opt_how(best), math.floor((best.time or 0) + 0.5),
                alt and string.format(' -- quicker than %s [%ds]', opt_how(alt), math.floor((alt.time or 0) + 0.5)) or ''))
        end
        return false
    end
    local m0 = windower.ffxi.get_mob_by_target('me')
    if not (m0 and m0.x) then return false end
    N.pf_say(PF, string.format('teleport: %s (faster than running).', opt_how(best)))
    N.no_invis()
    local q = string.format('#n%d:%d:%d', z, x, y)
    run_option(best, PF.ctx, 'the next step', q)
    -- v9.18 (Mark, 12-30 01:16: "the farm just stalled ... see if we can fix any of those stalls so
    -- I can self-recover"): 01:02:00 "teleport: Abyssea 394y away" -- the walk to the conflux
    -- was still going when this gave up (60y from the start counted as "teleported": walked in
    -- 14 s), so the step's own walk to Adze started too. Two walks steering one character:
    -- "stuck" over and over from 01:02 to 01:17, 20 wedges learned that weren't there, 3 steps
    -- "stopped on the way", the farm stopped. Now: a teleport is a jump (30y+ in a second);
    -- the walk to the conflux is waited for while it gets on (5 min at most, 45 s without
    -- headway = given up); given up, the walk is called off before the step starts
    local t0, lt = os.clock(), os.clock()
    local hp, lp = {x = m0.x, y = m0.y}, {x = m0.x, y = m0.y}
    while N.PF == PF and PF.on and os.clock() - t0 < 300 do
        coroutine.sleep(1)
        local m = windower.ffxi.get_mob_by_target('me')
        if m and m.x then
            if math.sqrt((m.x - hp.x) ^ 2 + (m.y - hp.y) ^ 2) > 30 then coroutine.sleep(2); PF.force_hop = nil; return true end
            hp.x, hp.y = m.x, m.y
            if math.sqrt((m.x - lp.x) ^ 2 + (m.y - lp.y) ^ 2) >= 3 then lp.x, lp.y, lt = m.x, m.y, os.clock() end
        end
        -- v9.20: no "trip ended" check -- 12-30 08:09:31 it fired between reaching Conflux #06 and
        -- talking to it; the step's walk started and the teleport went off under it 4 s later
        if os.clock() - lt > 30 then
            N.pf_say(PF, 'the walk to the conflux made no headway for 30 s -- called off; the step goes on from here.')
            break
        end
    end
    if aa_nav_stop then pcall(aa_nav_stop) end
    windower.ffxi.run(false)
    return false
end
-- v9.18: the wedges / escapes learned 12-30 01:02-01:17 while two walks fought over one
-- character (see above) -- not real; taken out once
-- v9.22: a purged spot came back -- the shipped aa_navdata.lua has it, and what isn't in your own
-- file is filled in from there at each load (12-30 08:21: esc:45:132,-668 again). Purged spots are
-- now kept as false ("not here"): nothing fills them in, and the release leaves them out of the
-- shipped file too
function N.purge_922()
    if not N.learned or N.learned['@purge922'] then return end
    local list = {'286,-566', '246,-572', '243,-581', '236,-590', '213,-627', '216,-625', '209,-626', '213,-626', '220,-624',
                  '206,-631', '176,-636', '142,-665', '138,-671', '118,-671', '124,-672', '122,-671', '180,-633', '179,-633',
                  '176,-632', '133,-665', '138,-660', '133,-666', '137,-661', '128,-666', '132,-668'}
    for _, s in ipairs(list) do
        for _, p in ipairs({'wedge:45:', 'esc:45:'}) do N.learned[p .. s] = false end
    end
    N.WEDGE_V, N.ESC_V = (N.WEDGE_V or 0) + 1, (N.ESC_V or 0) + 1
    N.learned['@purge922'] = true
    pcall(save_learned)
end
function N.purge_921()
    if N.purge_922 then pcall(N.purge_922) end
    if not N.learned or N.learned['@purge921'] then return end
    for _, s in ipairs({'132,-668', '137,-661', '133,-665', '133,-666', '128,-666', '138,-660'}) do
        N.learned['wedge:45:' .. s], N.learned['esc:45:' .. s] = nil, nil
    end
    N.ESC_V = (N.ESC_V or 0) + 1
    N.learned['@purge921'] = true
    pcall(save_learned)
end
function N.purge_920()
    if N.purge_921 then pcall(N.purge_921) end
    if not N.learned or N.learned['@purge920'] then return end
    for _, s in ipairs({'133,-665', '138,-660', '133,-666', '137,-661', '128,-666', '122,-671'}) do
        N.learned['wedge:45:' .. s], N.learned['esc:45:' .. s] = nil, nil
    end
    N.learned['@purge920'] = true
    pcall(save_learned)
end
function N.purge_918()
    if N.purge_920 then pcall(N.purge_920) end
    if not N.learned or N.learned['@purge918'] then return end
    local n = 0
    for _, s in ipairs({'286,-566', '246,-572', '243,-581', '236,-590', '213,-627', '216,-625', '209,-626', '213,-626', '220,-624',
                        '206,-631', '176,-636', '142,-665', '138,-671', '118,-671', '124,-672', '122,-671', '180,-633', '179,-633', '176,-632'}) do
        for _, k in ipairs({'wedge:45:' .. s, 'esc:45:' .. s}) do
            if N.learned[k] ~= nil then N.learned[k] = nil; n = n + 1 end
        end
    end
    N.learned['@purge918'] = true
    pcall(save_learned)
    dbg(string.format('NAV: v9.18 -- %d wedge / escape spots from 12-30 01:02-01:17 (two walks at once) taken out.', n))
end
-- where a step happens (x, y) in its zone
function N.aby_step_xy(st)
    if st.k == 'pop' and st.pop and st.pop.pos and st.pop.pos[1] then return st.pop.pos[1].x, st.pop.pos[1].y end
    local nm = st.mob and N.pops_pretty(st.mob)
    local D = nm and N.mob_zone_read and N.mob_zone_read(st.zone)
    local e = D and D.by and D.by[nm:lower()]
    local sp = e and e.spots and e.spots[1]
    if sp then return sp.x, sp.y end
    return nil
end
-- before each step of an aa farm whose step is in Abyssea: stones (in town), the
-- trip in, visitant status, a teleport toward it
function N.aby_prep(PF, st)
    if not (st and st.zone and N.ABYSSEA_ZONES[st.zone]) or opt('aby_auto') == false then return end
    if N.purge_918 then pcall(N.purge_918) end   -- v9.18
    if zone_id() ~= st.zone then
        -- v8.31 (Mark, 12-28: "it should not walk to abyssea, lets always go through
        -- joaqim to top off traverser stones as needed, then always go through horst
        -- to teleport to the Maw"): unless you're already in the zone of its Maw,
        -- the way in is Port Jeuno: Joachim (stones up to your cap), then Horst
        local at_maw = false
        for _, ez in ipairs({102, 103, 104, 106, 107, 108, 112, 117, 118, 126}) do
            if ez == zone_id() and enter_dest('abyssea', 'enter', ez) == st.zone then at_maw = true end
        end
        if not at_maw then
            -- v8.59 (12-29 02:47: the stock-up when leaving town took Shadowhammer to Asrahd in
            -- Aht Urhgan Whitegate, then "Dim. Ring (Mea) -> Tahrongi Canyon" -- past Joachim
            -- and Horst): in a town the stock-up comes first, then Port Jeuno: Joachim, Horst
            if opt('stock_up') ~= false and N.TOWN and N.TOWN[zone_id()] and os.clock() - (N.STOCK_T or -9999) >= 600 then
                local short = N.stock_short()
                if #short > 0 then
                    N.STOCK_T, N.STOCKING = os.clock(), true
                    N.stock_up(PF.ctx, function(s) N.pf_say(PF, s) end, short)
                    N.STOCKING = nil
                    if not (N.PF == PF and PF.on) then return end
                end
            end
            if not N.near_name('Horst', 8) and not N.near_name('Joachim', 8) then
                N.pf_say(PF, 'into ' .. zname(st.zone) .. ' by way of Port Jeuno: Joachim (traverser stones), then Horst to the Maw.')
                N.aby_walk_npc(PF, 246, -53, -10, 'Joachim')
            end
            if not (N.PF == PF and PF.on) then return end
            if N.trav_held() < N.trav_cap() then N.aby_stones(PF) end
            N.JOA_T = os.clock()   -- the Joachim stop before Horst is done
        end
        if not (N.PF == PF and PF.on) then return end
        local q = '#z' .. st.zone
        local o, label = best_for(q)
        -- v8.31: by Horst: his teleport (an Abyssea warp) whenever it is one of the ways
        if N.near_name('Horst', 30) then
            -- v8.80 (Mark, 12-29 09:14: "its asking me to pick abyssea grauberg, and abyssea tahrongi,
            -- and I thought we already learned this menu option like 3x"): the first Abyssea way was
            -- "Horst -> Abyssea - Grauberg #1, then ... -> Abyssea - Tahrongi #1" -- a detour through
            -- another Abyssea that isn't learned. Horst straight to the zone wanted comes first
            local first
            for _, oo in ipairs(route(st.zone)) do
                if oo.kind == 'device' and oo.map == 'abyssea' and not oo.locked then
                    local ez = oo.entry and (oo.entry.zone_id or oo.entry.zone)
                    local en = oo.entry and oo.entry.zone_name
                    if ez == st.zone or en == zname(st.zone) then o = oo; first = nil; break end
                    first = first or oo
                end
            end
            if first then o = first end
        end
        if not o then return end
        if not N.aby_rest_wait(PF) then return end   -- v8.82: re-entry lockout first
        N.pf_say(PF, 'going into ' .. zname(st.zone) .. '.')
        run_option(o, PF.ctx, label, q)
        local t0, z0, retried = os.clock(), zone_id(), false
        while N.PF == PF and PF.on and zone_id() ~= st.zone and os.clock() - t0 < 1500 do
            coroutine.sleep(2)
            if N.aby_rest_left() > 0 then   -- v8.82: the Maw said rest first: wait, then again
                if not N.aby_rest_wait(PF) then return end
                local o2, l2 = best_for(q)
                if o2 then run_option(o2, PF.ctx, l2, q) end
                t0, retried = os.clock(), false
            end
            -- v8.32 (Mark, 12-29: "it got stuck trying to talk to HORST"): Horst's menu said
            -- "Destination Zone is not unlocked yet!" (00:03) and AA waited on. No warp
            -- going and still here after 15 s: VERY LOUD, and the next best way
            if not retried and zone_id() == z0 and os.clock() - t0 > 15 and not N.cur and not N.MW and not N.armed and not N.seek
               and os.clock() - (N.HORST_PICK or -999) > 120 then   -- v8.61: not while you pick in Horst's menu
                retried = true
                if o.kind == 'device' and o.map == 'abyssea' then
                    N.aby_loud(PF, string.format("Horst's teleport for %s is NOT UNLOCKED (its Maw's Abyssea quest) -- going another way", zname(st.zone)))
                end
                local o2, l2 = best_for(q)
                if o2 then run_option(o2, PF.ctx, l2, q) end
                t0 = os.clock()
            end
        end
        if zone_id() ~= st.zone then return end
        coroutine.sleep(6)
        PF.vis_zone = nil
    end
    -- v8.37 (Mark, 12-29: "visitant status needs to be stored in storage, so as we restart
    -- the script it can see it there" / "can visitant status be seen anywhere that the LUA
    -- script can read?"): yes -- the Visitant buff and its timer come with the buff
    -- packet (0x063, read by aa_party.lua), and the end time is also kept in
    -- data/nav_<you>.lua. With more than 60 min on it: no Surveyor trip
    if PF.vis_zone ~= zone_id() and N.st_buff(285) then
        local l = N.vis_left()
        -- v8.67: visitant on and its time not known (just reloaded): no 800y trip to the
        -- Surveyor for it (03:17) -- the "wears off in N minutes" lines keep the time now
        -- v9.00 (Mark, 12-29 14:42: "why did it try to go to the vertical conflux to jump back to
        -- camp, when 54 min remained"): after a reload only 60+ min skipped the Surveyor (v8.37);
        -- the rule since v8.88 is 15 min (nav.aby_vis_min) -- above that, no Surveyor trip
        if l == nil or l > (tonumber(opt('aby_vis_min')) or 15) * 60 then
            l = l or 3601
            PF.vis_zone, N.AB_VIS_END = zone_id(), os.clock() + l
            N.pf_say(PF, string.format('visitant status: %d min left -- no Conflux Surveyor needed.', math.floor(l / 60)))
        end
    end
    if PF.vis_zone ~= zone_id() or not N.st_buff(285) then
        if N.aby_visitant(PF) then PF.vis_zone = zone_id() end
        if not (N.PF == PF and PF.on) then return end   -- v8.35: stopped (no status): no teleport on
    end
    -- v8.29 (Mark, 12-28: "if time is getting low in Abyssea, can we back to the
    -- visitant guy and extend more? If not ... back to joaqim for more traverser
    -- stones ... Possibly the whole loop should completed and then if not enough
    -- time to complete another loop ... warp out / restock, and then go back in"):
    -- a loop = from one gain of the farmed item to the next. At the start of a loop
    -- with less time left than a loop takes (the last one, at least nav.aby_loop_min,
    -- 45 min) -- or under 10 min at any step: the Conflux Surveyor tops it up to 120
    -- min with your stones; no stones: out to Joachim, then back in for the next loop
    local left = N.vis_left() or (N.AB_VIS_END and math.max(0, N.AB_VIS_END - os.clock())) or nil   -- v8.37: the buff's own timer first
    local boundary = PF.loop_have ~= PF.have
    if boundary then
        if PF.loop_start then PF.loop_secs = os.clock() - PF.loop_start end
        PF.loop_have, PF.loop_start = PF.have, os.clock()
    end
    local need = math.max((tonumber(opt('aby_loop_min')) or 45) * 60, PF.loop_secs or 0)
    -- v9.13 (12-29 21:41: restarted with 3 of 4 key items held -- 2 steps left, ~8 min -- and 0
    -- stones, the farm warped out for stones because "a loop takes about 45"): a loop already
    -- under way needs only what is left of it (each step's usual time, 4 min for one never
    -- timed) + 5 min
    if boundary and PF.P then
        local _, it, ki = N.pf_have(PF)
        local _, _, lft = N.pops_plan(PF.P, PF.q, it, ki, PF.only)
        local _, _, full = N.pops_plan(PF.P, PF.q, {}, {}, PF.only)
        if lft and full and #lft < #full then
            local eta = 0
            for _, s in ipairs(lft) do eta = eta + (N.pf_step_avg(s) or 240) end
            need = eta + 300
            dbg(string.format('visitant: a loop under way -- %d of %d steps left, about %d min to finish it.', #lft, #full, math.floor(eta / 60)))
        end
    end
    local vmin = (tonumber(opt('aby_vis_min')) or 15) * 60   -- v8.88: was 10 min
    if left and ((boundary and left < need) or left < vmin) then
        N.pf_say(PF, string.format('visitant status: %d min left, a loop takes about %d -- %s.', math.floor(left / 60), math.floor(need / 60),
            N.trav_held() > 0 and 'topping it up' or 'no traverser stones: out for more, then back in'))
        -- v9.08 (Mark, 12-29 15:21: "warp out to restock because time is low and out of pots"):
        -- low on Prism Powder / Silent Oil (nav.pots_low) as well: out for pots and stones, back in
        if N.restock_need and N.restock_need() and os.clock() - (PF.restock_t or -9999) >= 1800 then
            PF.restock_t = os.clock()
            N.aby_loud(PF, string.format('visitant time low (%d min) and low on Prism Powder / Silent Oil -- out to restock pots and traverser stones, then back in', math.floor(left / 60)))
            N.restock_trip(PF.ctx, PF.reply, function() return N.PF == PF and PF.on end)
            if not (N.PF == PF and PF.on) then return end
            N.aby_stones(PF)
            PF.vis_zone = nil
            return N.aby_prep(PF, st)
        end
        local topped = false
        if N.trav_held() > 0 then
            N.aby_visitant(PF, true)
            local l2 = N.vis_left() or (N.AB_VIS_END and math.max(0, N.AB_VIS_END - os.clock())) or 0
            topped = l2 > vmin
            if not topped then N.aby_loud(PF, string.format('visitant status not topped up (%d min left)', math.floor(l2 / 60))) end
        end
        if topped or not (N.PF == PF and PF.on) then
        elseif os.clock() - (PF.restock_t or -9999) < 1800 then
            N.aby_loud(PF, 'visitant time low and no traverser stones to claim yet -- going on with what is left')
        else
            PF.restock_t = os.clock()
            N.aby_stones(PF)   -- the trip out to Joachim (Port Jeuno) and his stones
            PF.vis_zone = nil
            return N.aby_prep(PF, st)   -- back in, visitant status (the stored time + the new stones)
        end
    end
    local x, y = N.aby_step_xy(st)
    local m = windower.ffxi.get_mob_by_target('me')
    dbg(string.format('aby prep: step %s %s at %s, %s', tostring(st.k), tostring(st.mob or st.nm), x and string.format('(%d, %d)', x, y) or 'no spot known',
        (x and m and m.x) and string.format('%dy from you', math.sqrt((m.x - x) ^ 2 + (m.y - y) ^ 2)) or '?'))
    if x and m and m.x and math.sqrt((m.x - x) ^ 2 + (m.y - y) ^ 2) > 150 then N.aby_hop(PF, x, y) end
end
function N.pf_loop(PF)
    local fails = 0
    if PF.mh and #PF.mh > 0 then   -- in the Mog House / Garden: every stack of them into the inventory
        local names = {}
        for _, e in ipairs(PF.mh) do
            local ok = N.pf_fetch(e.id, N.pf_where(e.id).n)
            names[#names + 1] = e.name .. (ok and '' or ' (not all moved -- inventory full?)')
        end
        N.pf_say(PF, 'moved from Mog House storage to your inventory: ' .. table.concat(names, ', ') .. '.')
        PF.mh = nil
    end
    while N.PF == PF and PF.on do
        local have, items, kis = N.pf_have(PF)
        PF.have = have
        if not PF.have0 then PF.have0, PF.cyc_t = have, os.clock() end   -- v8.83: for aa farm status
        if PF.last_have and have > PF.last_have then N.pf_cycle_done(PF) end
        if PF.want and have >= PF.want then N.pf_stop(string.format('done: you have %d %s', have, PF.label)); break end
        if PF.kind == 'ki' and have > 0 then N.pf_stop('done: you have the key item ' .. PF.label); break end
        if PF.last_have and have > PF.last_have then
            N.pf_say(PF, string.format('%s: %d%s now.', PF.label, have, PF.want and (' of ' .. PF.want) or ''))
        end
        PF.last_have = have
        local _, _, steps = N.pops_plan(PF.P, PF.q, items, kis, PF.only)
        local st = N.pf_pick(PF, steps)   -- v7.45
        if not st then N.pf_stop(PF.nodata and next(PF.nodata) and 'nothing left that AA has spots for -- see the message above'
            or ('nothing in the plan to do (aa pops ' .. PF.q .. ')')); break end
        local mh = N.pf_mh_items(PF.P, {st})
        if #mh > 0 then
            if in_mog_house() then
                for _, e in ipairs(mh) do N.pf_fetch(e.id, 1) end
            else N.pf_warn(PF, mh); N.pf_stop('pop items in Mog House storage'); break end
        end
        if not (PF.cur_st and N.pf_step_key(PF.cur_st) == N.pf_step_key(st)) then PF.cur_t = os.clock() end   -- v8.85
        PF.cur_st = st
        N.aby_prep(PF, st)   -- v8.28: Abyssea -- stones, the trip in, visitant status, teleports
        if not PF.on or N.PF ~= PF then break end
        local ok, why
        -- v8.64 (Mark, 12-29 03:05: "shouldnt TH mode be on when killing mobs/nms for physical
        -- drops?"): yes -- GearSwap's TH mode (TH gear until the first hit lands on each new
        -- mob) for every step that kills something: the mobs for pop items (Canyon Eft's Eft
        -- Egg, Hieracosphinx's Resilient Mane), the NMs popped or camped; off after the step
        local th_all = opt('th_mode') ~= false and (st.k == 'kill' or st.k == 'camp' or st.k == 'pop')
        if th_all then windower.send_command('gs c th on') end
        -- v8.48 (Mark, 12-29: "what data is missing for Hierocosphinx? how can we add this
        -- missing data?"): a mob AA has no spots for -> how to add them, the other steps meanwhile
        local nd = st.k == 'kill' and N.mob_find(N.pops_pretty(st.mob))
        if st.k == 'kill' and not (nd and #nd.spots > 0) then
            PF.nodata = PF.nodata or {}
            PF.nodata[st.mob] = os.clock() + 600
            local nm = N.pops_pretty(st.mob)
            N.pf_say(PF, string.format('!!! %s: AA has no spawn spots for it in %s. Walk to where one is (or target one) and type //aa farm spot %s -- or just get near one while aa farm runs: AA learns it on sight. Other steps meanwhile; trying it again in 10 min. !!!',
                nm, zname(st.zone), nm))
            ok = true
        elseif st.k == 'kill' then
            local before = (N.pf_where(st.item).n)
            N.pf_say(PF, string.format('step %d: kill %s (%s) for %s%s.', (PF.steps or 0) + 1, N.pops_pretty(st.mob), zname(st.zone), N.pops_pretty(PF.P.iname[st.item]),
                N.pf_wait_txt(PF, st)))
            ok, why = N.pf_farm(PF, function() return N.mob_farm(PF.ctx, {N.pops_pretty(st.mob)}, PF.reply) end,
                function()
                    if N.pf_where(st.item).n > before then return true end
                    local p = windower.ffxi.get_player()
                    return st.wait_for and N.pf_due(PF, st.wait_for) and p and p.status ~= 1   -- v7.45: back to the timed NM
                end)
        elseif st.k == 'camp' then
            N.pf_say(PF, string.format('step %d: kill %s (%s) -- it spawns on its own%s.', (PF.steps or 0) + 1, N.pops_pretty(st.mob), zname(st.zone), N.pf_why(PF, st.mob)))
            -- v8.45 (Mark, 12-29: "If NM is not up yet, it would be probably best to work on
            -- other pop items / mobs / nms and come back and try again later for the timed NM"):
            -- at its spot for 20 s with no sign of it -> the other steps, back in 5 min
            -- (nav.pop_camp_recheck, seconds)
            PF.camp_wait, PF.camp_t = nil, nil
            ok, why = N.pf_farm(PF, function()
                return N.nm_farm(PF.ctx, {N.pops_pretty(st.mob), 'once'}, PF.reply) or N.mob_farm(PF.ctx, {N.pops_pretty(st.mob)}, PF.reply)
            end, function() return N.pf_camp_absent(PF, st) end)
            if ok and PF.camp_wait then
                PF.due = PF.due or {}
                local r = tonumber(opt('pop_camp_recheck')) or 300
                PF.due[st.mob] = os.clock() + r
                PF.camp_wait = nil
                if PF.camp_claimed then   -- v8.74
                    N.pf_say(PF, string.format('%s -- other steps meanwhile, back to look at about %s.', PF.camp_claimed, os.date('%H:%M', os.time() + r)))
                    PF.camp_claimed = nil
                else
                    N.pf_say(PF, string.format('%s is not up at its spot -- other steps meanwhile, back to look in about %d min (%s).', N.pops_pretty(st.mob), math.floor(r / 60 + 0.5), os.date('%H:%M', os.time() + r)))
                end
            elseif ok then   -- v7.45: killed -- when it's back; the other steps meanwhile
                PF.due = PF.due or {}
                local r = N.pf_resp(st)
                PF.due[st.mob] = os.clock() + r
                N.pf_say(PF, string.format('%s killed -- back in about %d min; other steps meanwhile.', N.pops_pretty(st.mob), math.floor(r / 60 + 0.5)))
            end
        else
            -- v8.22 (Mark, 12-28: "will the //aa farm Glavoid Shell, will it switch to TH
            -- mode for the 1st hit or two, and then turn TH mode back off?"): farming an
            -- item, the NM that drops it gets GearSwap's TH mode (gs c th on: TH gear
            -- until the first hit lands), off again after that fight (nav.th_mode = false: never)
            local th = false
            if PF.kind == 'item' and opt('th_mode') ~= false and PF.P and PF.P.by_item then   -- only the NM that drops it (not the key item NMs)
                for _, s in ipairs(PF.P.by_item[PF.id] or {}) do if s.d and s.d.name == st.nm then th = true end end
            end
            if th and not th_all then windower.send_command('gs c th on') end
            if st.nm and (PF.due and PF.due[st.nm] or 0) > os.clock() then   -- v8.78: nothing else to do -- wait for it
                N.pf_say(PF, string.format('waiting to try the ??? for %s again (about %s).', N.pops_pretty(st.nm), os.date('%H:%M', os.time() + (PF.due[st.nm] - os.clock()))))
                windower.send_command('aa assist')   -- fighting what attacks you meanwhile
                while PF.on and N.PF == PF and os.clock() < PF.due[st.nm] do coroutine.sleep(1) end
            end
            ok, why = N.pf_pop(PF, st)
            if th and not th_all then windower.send_command('gs c th off') end
        end
        if th_all then windower.send_command('gs c th off') end   -- v8.64
        if not PF.on or N.PF ~= PF then break end
        PF.steps = (PF.steps or 0) + 1
        if ok then   -- v8.85: the step is done when it isn't in the plan any more
            local _, it2, ki2 = N.pf_have(PF)
            local _, _, nxt = N.pops_plan(PF.P, PF.q, it2, ki2, PF.only)
            local still = false
            for _, s2 in ipairs(nxt or {}) do if N.pf_step_key(s2) == N.pf_step_key(st) then still = true end end
            if not still then N.pf_step_done(st, os.clock() - (PF.cur_t or os.clock())); PF.cur_st = nil end
        end
        -- v9.12 (20:25:40 "step did not work: stopped on the way -- trying again" right after
        -- "Minhocao is up ... going for it now"): a step left for a timed NM seen nearby (v8.92) is
        -- not a failure -- 3 of those in a row stopped the farm
        if not ok and PF.prefer then ok = true end
        if ok then fails = 0; PF.walk_fails = 0
        else
            fails = fails + 1
            -- v9.18 (Mark, 12-30 01:16: "so I can self-recover"): a step that failed on the way
            -- (stuck, no headway) is the way's fault, not the step's: the next one goes by
            -- conflux if it can, the second in a row puts that step back 5 min (other steps
            -- meanwhile), and it takes 5 of those in a row (not 3) to stop the farm
            local walk = tostring(why or ''):find('on the way', 1, true) ~= nil
            local lim = 3
            if walk then
                PF.walk_fails = (PF.walk_fails or 0) + 1
                PF.force_hop = true
                lim = 5
                if PF.walk_fails >= 2 and st then
                    PF.due = PF.due or {}
                    PF.due[st.mob or st.nm or '?'] = os.clock() + 300
                end
            end
            N.pf_say(PF, string.format('step did not work: %s%s', tostring(why or '?'),
                fails < lim and (walk and (PF.walk_fails >= 2 and ' -- that step waits 5 min, the others meanwhile; the next walk by conflux if one is near.' or ' -- trying again, by conflux if one is near.') or ' -- trying again.') or ''))
            if fails >= lim then N.pf_stop(fails .. ' steps in a row did not work'); break end
            coroutine.sleep(5)
        end
        coroutine.sleep(1)
    end
end
-- aa farm <pop item | key item> [N]: true when it took the command
-- v7.48 (Mark, 12-27: "So the full mob DB is pulled into memory, not just the
-- mobs needed for the farm?"): the pop farm kept the whole parsed pop list
-- (about 3.9 MB) for as long as it ran. Now it keeps only the part its plan
-- can reach -- the item / key item, every mob and NM that drops it, their ???
-- pops, those pop items' / key items' droppers, and so on (a few KB).
function N.pops_subset(P, kind, id)
    local S = {nm = {}, drop = {}, red = P.red, iname = {}, kname = {}, by_item = {}, by_ki = {}}
    local seen_i, seen_k, seen_d, seen_n = {}, {}, {}, {}
    local qi, qk = {}, {}
    if kind == 'item' then qi[1] = id else qk[1] = id end
    local function add_d(d)
        if seen_d[d] then return end
        seen_d[d] = true
        S.drop[#S.drop + 1] = d
        for _, it in ipairs(d.items) do S.iname[it.id] = P.iname[it.id] end
        for _, k in ipairs(d.kis) do S.kname[k] = P.kname[k] end
        if d.nm then
            for _, n in ipairs(P.nm) do
                if n.name == d.name and n.zone == d.zone and not seen_n[n] then
                    seen_n[n] = true
                    S.nm[#S.nm + 1] = n
                    for _, i in ipairs(n.items) do qi[#qi + 1] = i end
                    for _, k in ipairs(n.kis) do qk[#qk + 1] = k end
                end
            end
        end
    end
    while #qi > 0 or #qk > 0 do
        local i = table.remove(qi)
        if i and not seen_i[i] then
            seen_i[i] = true
            S.iname[i] = P.iname[i]
            for _, s in ipairs(P.by_item[i] or {}) do add_d(s.d) end
        end
        local k = table.remove(qk)
        if k and not seen_k[k] then
            seen_k[k] = true
            S.kname[k] = P.kname[k]
            for _, s in ipairs(P.by_ki[k] or {}) do add_d(s.d) end
        end
    end
    for _, d in ipairs(S.drop) do
        for _, it in ipairs(d.items) do local l = S.by_item[it.id] or {}; l[#l + 1] = {d = d, ch = it.ch, tr = it.tr, kills = it.kills}; S.by_item[it.id] = l end
        for _, k in ipairs(d.kis) do local l = S.by_ki[k] or {}; l[#l + 1] = {d = d}; S.by_ki[k] = l end
    end
    return S
end
function N.pf_start(ctx, words, reply)
    local ws = {}
    for _, w in ipairs(words) do ws[#ws + 1] = tostring(w) end
    local from
    if #ws >= 2 and ws[#ws - 1]:lower() == 'from' then from = ws[#ws]; ws[#ws], ws[#ws - 1] = nil, nil end   -- v7.47
    local want = tonumber(ws[#ws])
    if want then ws[#ws] = nil end
    local q = table.concat(ws, ' ')
    local P = N.pops_read()
    if not P then return false end
    local items, kis = N.pops_have()
    local lines, order, steps, kind, id = N.pops_plan(P, q, items, kis)
    if not lines or (kind ~= 'item' and kind ~= 'ki') then return false end
    -- v7.47: more than one mob / NM drops it -- the player picks (a list with the rates)
    local only
    if kind == 'item' then
        local src = N.pf_sources(P, id)
        if #src > 1 and not from then
            if N.PF.on then reply(my_name() .. ': pop farm ' .. N.PF.label .. ' is already running (aa farm stop).'); return true end
            local base = {}
            for _, w in ipairs(ws) do base[#base + 1] = w end
            if want then base[#base + 1] = tostring(want) end
            N.pf_choose(src, N.pops_pretty(P.iname[id]), function(k)
                local w2 = {}
                for _, w in ipairs(base) do w2[#w2 + 1] = w end
                w2[#w2 + 1] = 'from'
                w2[#w2 + 1] = tostring(k)
                N.pf_start(ctx, w2, reply)
            end, reply)
            return true
        end
        if from and from:lower() ~= 'all' then
            local s = src[tonumber(from) or 0]
            if not s then for _, x in ipairs(src) do if N.pops_norm(x.d.name):find(N.pops_norm(from), 1, true) then s = x; break end end end
            if not s then reply(string.format('%s: no source "%s" for %s -- aa farm %s shows the list.', my_name(), from, N.pops_pretty(P.iname[id]), q)); return true end
            only = N.pops_norm(s.d.name)
            lines, order, steps = N.pops_plan(P, q, items, kis, only)
            reply(string.format('%s: farming %s from %s (%s, %s).', my_name(), N.pops_pretty(P.iname[id]), N.pops_pretty(s.d.name), zname(s.d.zone), N.pop_rate_txt(s.ch, s.tr, s.kills)))
        end
    end
    if N.PF.on then reply(my_name() .. ': pop farm ' .. N.PF.label .. ' is already running (aa farm stop).'); return true end
    if N.RF.on then reply(my_name() .. ': farm ' .. N.RF.name .. ' is running -- aa farm stop first.'); return true end
    local label = N.pops_pretty(kind == 'item' and P.iname[id] or P.kname[id])
    local PF = {on = true, q = q, want = want, kind = kind, id = id, label = label, P = P, ctx = ctx, reply = reply, t0 = os.clock(), steps = 0, only = only}
    reply(string.format('%s: plan for %s --', my_name(), label))
    for _, l in ipairs(lines) do reply(l) end
    local mh = N.pf_mh_items(P, steps)
    if #mh > 0 and not in_mog_house() then N.pf_warn(PF, mh); return true end
    PF.mh = mh
    PF.P = N.pops_subset(P, kind, id)   -- v7.48: only what this plan can reach
    P = nil
    collectgarbage('collect')
    N.PF = PF
    reply(string.format('%s: pop farm %s -- %s; step by step, the plan worked out again after each (aa farm stop ends it).', my_name(), label,
        want and string.format('until you have %d (every bag; %d now)', want, N.pf_have(PF)) or (kind == 'ki' and 'until you have the key item' or 'no count: keeps going')))
    -- v7.52: not inside pcall -- the loop sleeps, and Windower's Lua can't yield across pcall
    -- ("attempt to yield across metamethod/C-call boundary", Mark 12-27 20:18)
    coroutine.schedule(function() N.pf_loop(PF) end, 0)
    return true
end
-- ===========================================================================
-- v7.47 (Mark, 12-27: "please crawl the interwebs to find and populate the
-- nm/mob DBs to populate drops" / "What happened with '//aa farm xxxx' item
-- and multiple mobs drop the item... Do we get a gui with drop rates so player
-- can make a decision?"):
--   * aa drops crawl [missing | nms | all]: AA reads ffxidb.com (players'
--     tracked kills: drop counts and rates) from your PC -- one page every
--     few seconds while you're not fighting / zoning -- and keeps what it
--     finds in data/pops_web.lua ("W" lines: name, zone, item:rate%, ...),
--     shipped with AA at release. missing (default) = NMs with no drops
--     known; nms = every NM; all = every mob on the zone pages too.
--     aa drops stop | aa drops (progress) | aa drops <mob name> (one now) |
--     aa drops raw <zone id> [mob] (saves the page to data/ to check).
--   * aa farm <item> with more than one mob / NM that drops it: a list to
--     pick from (click a line, or aa farm <item> [N] from <#>), with the
--     drop rate (tracked % when known, else the server's grade ~%), NM or
--     mob, zone, and how it comes (??? pop / spawns on its own / any one).
--     "all" (the last line) keeps the mixed plan (every source, the
--     respawn gaps filled).
-- ===========================================================================
N.DW = N.DW or {on = false}
N.DW_BASE = 'https://ffxidb.com/zones/'
-- the server's drop grades as rough percents (LandSandBoat: per 1000)
N.POP_PCT = {A = 100, VC = 24, C = 15, U = 10, R = 5, VR = 1, SR = 0.5, UR = 0.1}
N.POP_CHN = {A = 'always', VC = 'very common', C = 'common', U = 'uncommon', R = 'rare', VR = 'very rare', SR = 'super rare', UR = 'ultra rare'}
-- v7.53: a tracked rate from fewer than nav.drops_min_kills kills is weighed down for sorting
function N.pop_pct(ch, kills)
    local v = tonumber(ch)
    if not v then return N.POP_PCT[ch] or 0 end
    local m = tonumber(opt('drops_min_kills')) or 25
    if kills and kills < m then return v * kills / m end
    return v
end
function N.pop_rate_txt(ch, tr, kills)   -- v7.53: + the tracked kills / a tracked rate from too few
    local function pc(v) return (v >= 10 or v == math.floor(v)) and string.format('%.0f', v) or string.format('%.1f', v) end
    local v = tonumber(ch)
    local m = tonumber(opt('drops_min_kills')) or 25
    if v then
        if kills and kills > 0 then return string.format('%s%% (%d kill%s%s)', pc(v), kills, kills == 1 and '' or 's', kills < m and ', few' or '') end
        return pc(v) .. '% (tracked)'
    end
    local p = N.POP_PCT[ch]
    local s = string.format('%s%s', N.POP_CHN[ch] or tostring(ch), p and string.format(' ~%s%%', p >= 1 and string.format('%.0f', p) or tostring(p)) or '')
    if tr and kills then s = s .. string.format(' (%s%% in %d)', pc(tr), kills) end
    return s
end
-- v7.50 (Mark, 12-27: "could not read ffxidb (HTTP 301)"): ffxidb answers with a
-- redirect, which LuaSec doesn't follow -- AA follows it (up to 5 hops, http or
-- https, relative or full addresses) and goes to the new address from then on
function N.dw_get(url)
    local ltn12 = require('ltn12')
    local cur = url
    for hop = 1, 5 do
        local secure = cur:find('^https:') ~= nil
        local ok, mod = pcall(require, secure and 'ssl.https' or 'socket.http')
        if not ok then return nil, (secure and 'Windower is missing ssl.https' or 'Windower is missing socket.http') end
        mod.TIMEOUT = 15
        local out = {}
        local req = {url = cur, sink = ltn12.sink.table(out), redirect = false,
                     headers = {['User-Agent'] = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AutoAttack/' .. tostring(_addon and _addon.version),
                                ['Accept'] = 'text/html'}}
        local pok, r, code, hdr = pcall(mod.request, req)
        if not pok then return nil, tostring(r) end
        if not r then return nil, tostring(code) end
        code = tonumber(code) or 0
        if code == 200 then
            if cur ~= url then   -- moved for good: use the new place from now on
                local a, b = url:find(N.DW_BASE, 1, true)
                local tail = a and url:sub(b + 1) or nil
                if tail and cur:sub(-#tail) == tail and #cur > #tail then
                    local nb = cur:sub(1, #cur - #tail)
                    if nb ~= N.DW_BASE then dbg('drops: ffxidb moved to ' .. nb); N.DW_BASE = nb end
                end
            end
            return table.concat(out)
        end
        local loc = hdr and (hdr.location or hdr.Location)
        if (code == 301 or code == 302 or code == 303 or code == 307 or code == 308) and loc then
            if loc:find('^//') then loc = (secure and 'https:' or 'http:') .. loc
            elseif loc:find('^/') then loc = cur:match('^(https?://[^/]+)') .. loc
            elseif not loc:find('^https?://') then loc = cur:gsub('[^/]*$', '') .. loc end
            cur = loc
        else
            return nil, 'HTTP ' .. tostring(code) .. (loc and (' -> ' .. loc) or '')
        end
    end
    return nil, 'too many redirects (last: ' .. cur .. ')'
end
-- a zone page: {norm name -> {slug, name}}
function N.dw_zone(z)
    local body, e = N.dw_get(N.DW_BASE .. z .. '/')
    if not body then return nil, e end
    local out = {}
    for zz, slug, inner in body:gmatch('href="[^"]-/zones/(%d+)/([^"/#?]+)"[^>]*>(.-)</a>') do
        local name = inner:gsub('<[^>]+>', ''):gsub('^%s+', ''):gsub('%s+$', ''):gsub('&#0?39;', "'"):gsub('&amp;', '&')   -- v7.51
        if tonumber(zz) == z and name ~= '' then
            local k = N.pops_norm(name)
            if k ~= '' and not out[k] then out[k] = {slug = slug, name = name} end
        end
    end
    return out, nil, body
end
-- a mob page: {kills = n, items = {{id, name, rate, count}}}
function N.dw_mob(z, slug)
    local body, e = N.dw_get(N.DW_BASE .. z .. '/' .. slug)
    if not body then return nil, e end
    return N.dw_parse(body), nil, body
end
-- v7.51: the real ffxidb page (Mark's aa drops raw 51 ameretat): the drops table is
-- <div id="dropped-by">; a row is
--   <td><a href="/items/2307" ...><img .../>Vial of Jody's acid</a></td>
--   <td>1304 <span class="muted">out of 4601</span></td>
--   <td><span ... title="Confidence interval: &plusmn; 0.12%...">28.3%</span></td>  (Average, then TH0..TH3+)
-- (v7.47 took the confidence interval for the rate and the empty text before <img> for the name)
function N.dw_parse(body)
    local r = {items = {}}
    local a = body:find('id="dropped%-by"')
    if not a then return r end
    local b = body:find('</table>', a, true) or #body
    local sec = body:sub(a, b)
    local seen = {}
    for row in sec:gmatch('<tr.-</tr>') do
        local id = tonumber(row:match('/items/(%d+)'))
        if id and not seen[id] then
            local link = row:match('<a[^>]-/items/%d+.-</a>') or ''
            local name = link:gsub('<[^>]+>', ''):gsub('^%s+', ''):gsub('%s+$', ''):gsub('&#0?39;', "'"):gsub('&amp;', '&')
            local count, of = row:match('<td>%s*(%d+)%s*<span[^>]*>%s*out of%s*(%d+)')
            local rate = tonumber((row:match('>%s*([%d%.]+)%%%s*</span>')))
            if rate then
                seen[id] = true
                r.items[#r.items + 1] = {id = id, name = name ~= '' and name or nil, rate = rate, count = tonumber(count)}
                if of and (not r.kills or tonumber(of) > r.kills) then r.kills = tonumber(of) end
            end
        end
    end
    return r
end
function N.dw_file() return windower.addon_path .. 'data/pops_web.lua' end
function N.dw_state_file() return windower.addon_path .. 'data/drops_crawl.lua' end
-- what's kept: lines (W / I) by key
function N.dw_load()
    if N.DWD then return N.DWD end
    local D = {w = {}, i = {}, order = {}}
    local c = loadfile(N.dw_file())
    if c then
        setfenv(c, {})
        local ok, txt = pcall(c)
        for line in (ok and type(txt) == 'string' and txt or ''):gmatch('[^\n]+') do
            local f = {}
            for v in (line .. '\t'):gmatch('([^\t]*)\t') do f[#f + 1] = v end
            if f[1] == 'W' then D.w[f[2] .. '|' .. f[3]] = line; D.order[#D.order + 1] = f[2] .. '|' .. f[3]
            elseif f[1] == 'I' then D.i[tonumber(f[2]) or 0] = line end
        end
    end
    N.DWD = D
    return D
end
function N.dw_save()
    local D = N.DWD
    if not D then return end
    local out = {'-- AutoAttack: NM / mob drops read from ffxidb.com (tracked kills) by aa drops crawl.',
                 '-- W name zone nm item:rate%,... kills -- I id key. Shipped with AA at release.', 'return [==['}
    local keys = {}
    for k in pairs(D.w) do keys[#keys + 1] = k end
    table.sort(keys)
    for _, k in ipairs(keys) do out[#out + 1] = D.w[k] end
    local ids = {}
    for id in pairs(D.i) do ids[#ids + 1] = id end
    table.sort(ids)
    for _, id in ipairs(ids) do out[#out + 1] = D.i[id] end
    out[#out + 1] = ']==]'
    local fh = io.open(N.dw_file(), 'w')
    if fh then fh:write(table.concat(out, '\n') .. '\n'); fh:close() end
    N.POPS_C = nil
end
function N.dw_add(name, z, nm, r)
    local D = N.dw_load()
    local its = {}
    for _, it in ipairs(r.items) do
        its[#its + 1] = string.format('%d:%s', it.id, it.rate == math.floor(it.rate) and string.format('%d', it.rate) or string.format('%.1f', it.rate))
        if it.name and not D.i[it.id] then
            D.i[it.id] = string.format('I\t%d\t%s', it.id, it.name:lower():gsub('%s+', '_'))
        end
    end
    D.w[name .. '|' .. z] = string.format('W\t%s\t%d\t%d\t%s\t%s', name, z, nm and 1 or 0, table.concat(its, ','), tostring(r.kills or ''))
end
-- the crawl queue: zones with the mobs to read
function N.dw_queue(mode)
    local P = N.pops_read()
    if not P then return nil end
    local D = N.dw_load()
    local Z, zones = {}, {}
    for _, d in ipairs(P.drop) do
        local want = (mode == 'all') or (d.nm and (mode == 'nms' or #d.items == 0))
        if want and d.zone and d.zone > 0 and not D.w[d.name .. '|' .. d.zone] then
            if not Z[d.zone] then Z[d.zone] = {}; zones[#zones + 1] = d.zone end
            Z[d.zone][N.pops_norm(d.name)] = {name = d.name, nm = d.nm}
        end
    end
    table.sort(zones)
    return {zones = zones, want = Z, mode = mode}
end
function N.dw_busy()
    local p = windower.ffxi.get_player()
    if not p or p.status == 1 then return true end
    local i = windower.ffxi.get_info()
    if not i or i.zone == 0 then return true end
    return false
end
function N.dw_loop(W)
    local Q = W.q
    local gap = tonumber(opt('drops_gap')) or 4
    for zi = W.zi or 1, #Q.zones do
        if not (N.DW == W and W.on) then return end
        W.zi = zi
        local z = Q.zones[zi]
        local want = Q.want[z]
        while N.dw_busy() and N.DW == W and W.on do coroutine.sleep(5) end
        local zok, list, e = pcall(N.dw_zone, z)   -- v7.52: the web read alone is guarded
        if not zok then list, e = nil, list end
        W.pages = W.pages + 1
        coroutine.sleep(gap)
        if not list then
            W.errs = W.errs + 1
            dbg(string.format('drops: zone %d page not read (%s).', z, tostring(e)))
        else
            local names = {}
            if Q.mode == 'all' then
                for k, v in pairs(list) do names[#names + 1] = {k = k, name = (want[k] and want[k].name) or v.name:gsub(' ', '_'), nm = want[k] and want[k].nm, slug = v.slug} end
            else
                for k, v in pairs(want) do if list[k] then names[#names + 1] = {k = k, name = v.name, nm = v.nm, slug = list[k].slug} else W.nf = W.nf + 1 end end
            end
            for _, m in ipairs(names) do
                if not (N.DW == W and W.on) then N.dw_save(); return end
                while N.dw_busy() and N.DW == W and W.on do coroutine.sleep(5) end
                local mok, r = pcall(N.dw_mob, z, m.slug)   -- v7.52
                if not mok then dbg('drops: ' .. m.name .. ': ' .. tostring(r)); r = nil end
                W.pages = W.pages + 1
                if r and #r.items > 0 then N.dw_add(m.name, z, m.nm, r); W.got = W.got + 1
                elseif r then W.none = W.none + 1
                else W.errs = W.errs + 1 end
                if W.got % 10 == 0 then N.dw_save() end
                coroutine.sleep(gap)
            end
        end
        N.dw_save()
        local fh = io.open(N.dw_state_file(), 'w')
        if fh then fh:write(string.format('return {mode = %q, zi = %d}\n', Q.mode, zi + 1)); fh:close() end
    end
    N.dw_save()
    W.on = false
    local msg = string.format('%s: drops crawl done -- %d mob%s with drops read, %d with none tracked, %d not on ffxidb, %d page errors (%d pages).',
        my_name(), W.got, W.got == 1 and '' or 's', W.none, W.nf, W.errs, W.pages)
    if W.reply then W.reply(msg) else windower.add_to_chat(207, '[AA] ' .. msg) end
    os.remove(N.dw_state_file())
end
-- aa drops [crawl [missing|nms|all] | stop | raw <zone> [mob] | <mob name>]
function aa_drops_command(ctx, words, reply)
    local a = tostring(words[1] or ''):lower()
    if a == 'stop' then
        if N.DW.on then N.DW.on = false; N.dw_save(); return reply(my_name() .. ': drops crawl stopped (aa drops crawl picks it up again).') end
        return reply(my_name() .. ': no drops crawl running.')
    end
    if a == 'crawl' then
        if N.DW.on then return reply(my_name() .. ': the drops crawl is already running (aa drops for progress).') end
        local mode = tostring(words[2] or ''):lower()
        if mode ~= 'nms' and mode ~= 'all' then mode = 'missing' end
        local q = N.dw_queue(mode)
        if not q then return reply(my_name() .. ': the pop list (aa_pops.lua) is missing -- aa update.') end
        local zi = 1
        local sc = loadfile(N.dw_state_file())
        if sc then local ok, s = pcall(sc); if ok and type(s) == 'table' and s.mode == mode then zi = 1 end end   -- the queue skips what's read
        local W = {on = true, q = q, zi = zi, pages = 0, got = 0, none = 0, nf = 0, errs = 0, reply = reply, t0 = os.clock()}
        N.DW = W
        local n = 0
        for _, z in ipairs(q.zones) do for _ in pairs(q.want[z]) do n = n + 1 end end
        reply(string.format('%s: drops crawl (%s) -- %d mob%s in %d zone%s to look up on ffxidb.com, one page every %ds while you are not fighting (aa drops stop).',
            my_name(), mode, n, n == 1 and '' or 's', #q.zones, #q.zones == 1 and '' or 's', tonumber(opt('drops_gap')) or 4))
        coroutine.schedule(function() N.dw_loop(W) end, 0)   -- v7.52: no pcall round a loop that sleeps
        return
    end
    if a == 'raw' then
        local z = tonumber(words[2]) or zone_id()
        local slug = words[3]
        coroutine.schedule(function()
            local body, e = N.dw_get(N.DW_BASE .. z .. '/' .. (slug or ''))
            if not body then return reply(my_name() .. ': could not read ffxidb (' .. tostring(e) .. ').') end
            local path = windower.addon_path .. 'data/ffxidb_' .. z .. (slug and ('_' .. slug:gsub('[^%w]', '')) or '') .. '.html'
            local fh = io.open(path, 'wb')
            if fh then fh:write(body); fh:close() end
            local mobs, items = 0, 0
            if slug then local r = N.dw_mob(z, slug); items = r and #r.items or 0 else local l = N.dw_zone(z); for _ in pairs(l or {}) do mobs = mobs + 1 end end
            reply(string.format('%s: saved %s (%d bytes) -- %s.', my_name(), path, #body, slug and (items .. ' drops read') or (mobs .. ' mobs listed')))
        end, 0)
        return
    end
    if a ~= '' then   -- one mob now (this zone first, then wherever the pop list has it)
        local q = table.concat(words, ' ')
        local nq = N.pops_norm(q)
        local P = N.pops_read()
        local z, nm, name = zone_id(), false, q:gsub(' ', '_')
        for _, d in ipairs(P and P.drop or {}) do
            if N.pops_norm(d.name) == nq then name, nm = d.name, d.nm; if d.zone == zone_id() then z = d.zone; break end; z = d.zone end
        end
        coroutine.schedule(function()
            local list, e = N.dw_zone(z)
            if not list then return reply(my_name() .. ': could not read ffxidb (' .. tostring(e) .. ').') end
            local m = list[nq]
            if not m then return reply(string.format('%s: ffxidb has no %s in %s.', my_name(), q, zname(z))) end
            local r = N.dw_mob(z, m.slug)
            if not (r and #r.items > 0) then return reply(string.format('%s: ffxidb has no tracked drops for %s.', my_name(), m.name)) end
            N.dw_add(name, z, nm, r)
            N.dw_save()
            local parts = {}
            for _, it in ipairs(r.items) do parts[#parts + 1] = string.format('%s %s%%', it.name or it.id, it.rate) end
            reply(string.format('%s: %s (%s, %s kills tracked): %s -- kept.', my_name(), m.name, zname(z), tostring(r.kills or '?'), table.concat(parts, ', ')))
        end, 0)
        return
    end
    local W = N.DW
    if W.on then
        local n = 0
        for _, z in ipairs(W.q.zones) do for _ in pairs(W.q.want[z]) do n = n + 1 end end
        return reply(string.format('%s: drops crawl (%s) -- zone %d of %d; %d mob%s read, %d with none tracked, %d not found, %d errors, %d min.', my_name(), W.q.mode,
            W.zi or 1, #W.q.zones, W.got, W.got == 1 and '' or 's', W.none, W.nf, W.errs, math.floor((os.clock() - W.t0) / 60)))
    end
    local D = N.dw_load()
    local n = 0
    for _ in pairs(D.w) do n = n + 1 end
    reply(string.format('%s: %d mob%s with drops from ffxidb kept (data/pops_web.lua). aa drops crawl [missing|nms|all] | aa drops <mob> | aa drops stop | aa drops raw <zone> [mob].', my_name(), n, n == 1 and '' or 's'))
end
-- v7.47: the sources of an item, best rate first: {d, ch, pct, how}
function N.pf_sources(P, id)
    local src, seen = {}, {}
    for _, s in ipairs(P.by_item[id] or {}) do
        local k = s.d.name .. '|' .. tostring(s.d.zone)
        if not seen[k] or N.pop_pct(s.ch, s.kills) > seen[k].pct then
            if seen[k] then for i, x in ipairs(src) do if x == seen[k] then table.remove(src, i); break end end end
            local how = 'any one (no wait)'
            if s.d.nm then
                how = 'spawns on its own'
                for _, n in ipairs(P.nm) do if n.name == s.d.name and n.zone == s.d.zone then how = '??? pop'; break end end
            end
            local e = {d = s.d, ch = s.ch, tr = s.tr, kills = s.kills, pct = N.pop_pct(s.ch, s.kills), how = how}
            seen[k] = e
            src[#src + 1] = e
        end
    end
    table.sort(src, function(a, b) if a.pct ~= b.pct then return a.pct > b.pct end return a.d.name < b.d.name end)
    return src
end
-- the pick list (window + chat); pick(n | 'all')
function N.pf_choose(src, label, pick, reply)
    reply(string.format('%s: %d mobs / NMs drop %s -- pick one (click it, or aa farm %s from <#>):', my_name(), #src, label, label:lower()))
    local rows = {title = string.format(' aa farm %s -- who drops it (click one)        [X] close ', label)}
    for k, s in ipairs(src) do
        local line = string.format(' %2d  %-26s %-20s %-26s %-18s ', k, N.pops_pretty(s.d.name):sub(1, 26), zname(s.d.zone):sub(1, 20),
            N.pop_rate_txt(s.ch, s.tr, s.kills), (s.d.nm and 'NM, ' or '') .. s.how)
        if k <= 15 then reply(line) elseif k == 16 then reply(string.format('  ... %d more in the window (mouse wheel for pages).', #src - 15)) end   -- v7.49
        rows[#rows + 1] = {text = line, trade = function() pick(k) end}
    end
    local la = ' all -- every one of them (the most common first, the rest in the respawn waits) '
    rows[#rows + 1] = {text = la, trade = function() pick('all') end, hot = true}
    reply(' ' .. la)
    pcall(gui_show, 'farm', rows, 1)
end
-- v7.25: the sync folder (nav.sync_dir) -- every PC's learning in one place
function N.sync_dir()
    local d = opt('sync_dir')
    if type(d) ~= 'string' or d == '' then return nil end
    if not d:find('[/\\]$') then d = d .. '\\' end
    return d
end
function N.sync_write(name, text)
    local d = N.sync_dir()
    if not d then return end
    local fh = io.open(d .. name, 'w')
    if not fh then return end
    fh:write(text)
    fh:close()
end
-- this PC's NM learning (placeholders, respawn times) to the sync folder
function N.sync_nav_save()
    local keys = {}
    for k in pairs(N.learned) do
        if k:find('^resp:') or k:find('^respn:') or k:find('^resppos:') or k:find('^nmph:') then keys[#keys + 1] = k end
    end
    table.sort(keys)
    local out = {'-- AutoAttack: NM learning from ' .. my_name() .. ' (merged into the shipped lists at release)', 'return {'}
    for _, k in ipairs(keys) do
        local v = N.learned[k]
        out[#out + 1] = string.format('    [%q] = %s,', k, type(v) == 'number' and string.format('%d', v) or string.format('%q', tostring(v)))
    end
    out[#out + 1] = '}'
    N.sync_write('nav_' .. my_name() .. '.lua', table.concat(out, '\n') .. '\n')
end
-- the other PCs' NM learning: better (more timed pops) wins
function N.sync_nav_load()
    local d = N.sync_dir()
    if not (d and windower.get_dir) then return end
    for _, n in pairs(windower.get_dir(d) or {}) do
        n = tostring(n)
        if n:find('^nav_.+%.lua$') and n ~= 'nav_' .. my_name() .. '.lua' then
            local c = loadfile(d .. n)
            local ok, t = false, nil
            if c then setfenv(c, {}); ok, t = pcall(c) end
            if ok and type(t) == 'table' then
                for k, v in pairs(t) do
                    local id = k:match('^respn:(%d+)$')
                    if id and tonumber(v) and tonumber(v) > (tonumber(N.learned[k]) or 0) then
                        N.learned[k] = tonumber(v)
                        if t['resp:' .. id] then N.learned['resp:' .. id] = t['resp:' .. id] end
                        if t['resppos:' .. id] then N.learned['resppos:' .. id] = t['resppos:' .. id] end
                    elseif k:find('^nmph:') and type(v) == 'string' then
                        local have = tostring(N.learned[k] or '')
                        for i in v:gmatch('%d+') do
                            if not (',' .. have .. ','):find(',' .. i .. ',', 1, true) then have = (have ~= '' and (have .. ',') or '') .. i end
                        end
                        N.learned[k] = have
                    end
                end
            end
        end
    end
end
function N.mesh_cmd(reply)
    local M = N.mesh()
    if not M then return reply('nav: mesh is off (nav.mesh = false) or nav_mesh.lua is missing.') end
    local z = zone_id()
    -- v7.54: not on this PC yet: downloaded now (and why not, if it can't be)
    if not M.has(z) then
        return reply(string.format('nav: no walk mesh for %s (zone %d)%s -- straight lines here.', zname(z), z, M.err and M.err[z] and (': ' .. M.err[z]) or ''))
    end
    local me = windower.ffxi.get_mob_by_target('me')
    if not me then return end
    M.with(z, function(nav, g) return nav.probe(g, {x = me.x, y = me.y, z = me.z}, function() end) end, function(h, why)   -- v7.08: in the background
        local f = M.file(z)
        if not f then return reply(string.format('nav: no walk mesh for %s (zone %d): %s -- straight lines here.', zname(z), z, tostring(why or (M.err and M.err[z]) or '?'))) end
        if not h and why then return reply('nav: mesh for ' .. zname(z) .. ': ' .. tostring(why)) end
        local L = M.last or {}
        reply(string.format('nav: mesh for %s: %s -- you are %s. %s ms (%s); kept %d s after its last use, then dropped.',
            zname(z), f:match('[^/\\]+$') or f, h and (h.id and string.format('on it (floor %.1f)', h.z) or 'off it (no floor here)') or '?',
            tostring(L.ms or 0), L.loaded and string.format('loaded it, %d KB', L.kb or 0) or 'it was already loaded', M.keep or 60))
    end)
end
function N.rt_begin(name, ctx)
    local r = N.rt_get(name)
    local m = N.rt_here()
    if not (r and m) then return end
    local z = zone_id()
    for li, l in ipairs(r.legs) do
        if l.zone == z then
            local pts, uses = N.rt_pts(l.pts), l.uses or {}   -- v7.08: mesh fill-in in the background (N.rt_mesh)
            local pi, part = N.rt_start(pts, uses, m)
            if aa_running and aa_running() then N.stop_guard = os.clock(); send('aa stop') end
            N.RT.run = {name = name, r = r, li = li, pts = pts, pi = pi, ctx = ctx, best = math.huge, best_t = os.clock(), tries = 0,
                        uses = uses, used = {}}
            N.rt_mesh(N.RT.run)
            local total = 0
            for _, l2 in ipairs(r.legs) do total = total + #N.rt_pts(l2.pts) end
            if part then tell_ctx(ctx, string.format('%s: route %s -- you are %s, so it starts there.', my_name(), name, part)) end
            return tell_ctx(ctx, string.format('%s: walking route %s -- %d points%s, from point %d of %d here (aa stop stops it).',
                my_name(), name, total, #r.legs > 1 and (' in ' .. #r.legs .. ' zones') or '', pi, #pts))
        end
    end
end
function N.rt_go(name, ctx)
    local r = N.rt_get(name)
    local z = zone_id()
    for _, l in ipairs(r.legs) do
        if l.zone == z then return N.rt_begin(name, ctx) end
    end
    -- not in any of its zones: aa nav to where it starts first
    local z1 = r.legs[1] and r.legs[1].zone
    if not z1 then return tell_ctx(ctx, 'route ' .. name .. ' has no points.') end
    -- v6.15 (Mark, 12-16: "when using '//aa nav king1' please also add in
    -- steps to HP/Waypoint/Book to King Ranperre's tomb if not already
    -- there"): aim for the route's first point, so the warp that lands
    -- closest to it (the tomb's Survival Guide) wins, with every leg of the
    -- trip (Home Point -> Northern San d'Oria, walk to the book, book -> tomb)
    -- (Mark: "the BOOK is the place to go to in King Ranperre's tomb"): the
    -- route starts by the book, so its Survival Guide is where the trip lands
    local p1 = N.rt_pts(r.legs[1].pts)[1]
    local code = p1 and string.format('#n%d:%d:%d:', z1, math.floor(p1.x + 0.5), math.floor(p1.y + 0.5)) or code_for(zname(z1))
    -- v6.82: the way that lands nearest ANY point of the route wins (the walk
    -- left from there), not just the one nearest its first point
    local o, label
    if p1 then code = '#r' .. name; o, label = best_for(code) end
    if not o then
        code = p1 and string.format('#n%d:%d:%d:', z1, math.floor(p1.x + 0.5), math.floor(p1.y + 0.5)) or code_for(zname(z1))
        o, label = best_for(code)
    end
    if not o then o, label = best_for(zname(z1)); code = code_for(zname(z1)) end
    if not o or o.kind == 'none' then return tell_ctx(ctx, string.format('%s: route %s starts in %s -- no way there known from here.', my_name(), name, zname(z1))) end
    N.RT.resume = {name = name, zone = z1, ctx = ctx, t = os.clock()}
    tell_ctx(ctx, string.format('%s: route %s starts in %s -- getting there first (%s), then walking it.', my_name(), name, zname(z1), opt_how(o)))
    return run_option(o, ctx, zname(z1), code)
end
-- v6.85 (Mark, 12-26: "it tried to use the Unity Warp too soon after zoning
-- into S. San Doria.. we need a short wait"): before the next warp of a trip,
-- wait until the zone has loaded -- you are there and standing (status 0) for
-- 2 s in a row -- then nav.zone_settle seconds more (default 3). 20 s at most.
-- Runs inside a coroutine.
function N.zone_settle(z)
    local t0, ok_since = os.clock(), nil
    while os.clock() - t0 < 20 do
        local p = windower.ffxi.get_player()
        local m = windower.ffxi.get_mob_by_target('me')
        local info = windower.ffxi.get_info()
        local ready = p and m and tonumber(m.x) and info and info.zone == z and p.status == 0
        if ready then
            ok_since = ok_since or os.clock()
            if os.clock() - ok_since >= 2 then break end
        else
            ok_since = nil
        end
        coroutine.sleep(0.5)
    end
    local extra = tonumber(opt('zone_settle')) or 3
    if extra > 0 then coroutine.sleep(extra) end
end
-- v6.82 (Mark, 12-26: "with 'aa nav behemoth1' it is still favoring Book
-- instead of Unity warp. Isn't Unity warp faster?"): every way into the
-- route's first zone, scored as the trip there + the walk from where it lands
-- to the nearest route point + the rest of the route from that point. A warp
-- whose landing spot isn't known yet (Unity, first time) gets 60 s + the whole
-- route; AA learns its landing spot the first time it is used.
function N.rt_pick(name)
    local r = N.rt_get(name)
    if not (r and r.legs and r.legs[1]) then return nil, name end
    local z1 = r.legs[1].zone
    local pts = N.rt_pts(r.legs[1].pts)
    if not (z1 and pts and pts[1]) then return nil, name end
    local rem, total = {}, 0
    rem[#pts] = 0
    for i = #pts - 1, 1, -1 do
        rem[i] = rem[i + 1] + math.sqrt((pts[i + 1].x - pts[i].x) ^ 2 + (pts[i + 1].y - pts[i].y) ^ 2)
    end
    total = rem[1]
    local spd = speed()
    local best, bc = nil, math.huge
    for _, o in ipairs(route(z1)) do
        if o.kind ~= 'none' then
            local lx, ly
            if o.ww_map and o.into then lx, ly = land_spot(o.ww_map, o.into)
            elseif o.kind == 'device' and o.entry and o.entry.zone_id == z1 then lx, ly = land_spot(o.map, o.entry) end
            local c = o.time or 0
            if lx then
                local bi, bd = 1, math.huge
                for i, p in ipairs(pts) do
                    local d = math.sqrt((p.x - lx) ^ 2 + (p.y - ly) ^ 2)
                    if d < bd then bi, bd = i, d end
                end
                c = c + (bd + rem[bi]) / spd
            else
                c = c + 60 + total / spd
            end
            if N.preferred(o) then c = c - 100000 end   -- v6.83: nav.prefer_warp wins
            if not o.locked and c < bc then best, bc = o, c end
        end
    end
    return best, zname(z1) .. ' (route ' .. name .. ')'
end
-- the command words; true = handled here
function N.rt_cmd(ctx, q, low, reply)
    local R = N.RT
    local w1, rest = low:match('^(%S+)%s*(.-)%s*$')
    if w1 == 'rec' or w1 == 'record' then
        if rest == 'cancel' then
            if not R.rec then return true, reply('nav: not recording a route.') end
            local n = R.rec.name
            R.rec = nil
            AA_NAV_REC = nil   -- v6.48
            return true, reply('nav: recording of route ' .. n .. ' thrown away.')
        end
        if rest == 'done' or rest == 'stop' or rest == 'save' or rest == 'end' then
            local rc = R.rec
            if not rc then return true, reply('nav: not recording a route -- aa nav rec <name> to start one.') end
            local m = N.rt_here()
            local leg = rc.legs[#rc.legs]
            if m and leg.zone == zone_id() then N.rt_add(leg, m, true) end
            local out, total = {}, 0
            for _, l in ipairs(rc.legs) do
                if #l.raw >= 1 then
                    local s = N.rt_simplify(l.raw, 1.0)
                    local t, uses = {}, nil
                    for i, p in ipairs(s) do
                        t[#t + 1] = string.format('%g,%g', p.x, p.y)
                        if p.use then
                            uses = uses or {}
                            local sq = {}
                            for _, st in ipairs(p.use.seq) do
                                if st.c then   -- v6.15: a same-zone move (0x05C: where the ??? puts you)
                                    sq[#sq + 1] = string.format('c:%.3f,%.3f,%.3f,%d,%d', st.x, st.y, st.z, st.unk, st.rot)
                                else
                                    sq[#sq + 1] = string.format('%d,%d,%d,%d', st.menu, st.opt, st.unk, st.auto and 1 or 0)
                                end
                            end
                            uses[i] = {name = p.use.name, idx = p.use.idx, seq = table.concat(sq, ';')}
                            rc.nuse = (rc.nuse or 0) + 1
                        end
                    end
                    out[#out + 1] = {zone = l.zone, pts = table.concat(t, ';'), uses = uses}
                    total = total + #t
                end
            end
            R.rec = nil
            AA_NAV_REC = nil   -- v6.48
            if total < 2 then return true, reply('nav: route ' .. rc.name .. ' has under 2 points -- not saved.') end
            N.rt_load()[rc.name] = {by = my_name(), made = os.date('%Y-%m-%d'), legs = out}
            N.rt_save()
            local zs = {}
            for _, l in ipairs(out) do zs[#zs + 1] = zname(l.zone) end
            return true, reply(string.format('nav: route %s saved -- %d points%s (%s). Walk it: aa nav %s', rc.name, total,
                rc.nuse and string.format(', %d door%s / NPC%s clicked', rc.nuse, rc.nuse == 1 and '' or 's', rc.nuse == 1 and '' or 's') or '',
                table.concat(zs, ' > '), rc.name))
        end
        if rest == '' then
            if R.rec then
                local n = 0
                for _, l in ipairs(R.rec.legs) do n = n + #l.raw end
                return true, reply(string.format('nav: recording route %s -- %d trail points, %d set by you. aa nav pt | rec done | rec cancel', R.rec.name, n, R.rec.marks))
            end
            return true, reply('aa nav rec <name> -- then aa nav pt at each turn, aa nav rec done at the end.')
        end
        local name = rest:match('^([%w_%-]+)$')
        if not name then return true, reply('nav: a route name is letters, numbers, - or _ (aa nav rec king1).') end
        if name == 'done' or name == 'cancel' or name == 'routes' or name == 'pt' or name == 'help' then
            return true, reply('nav: pick another route name.')
        end
        local m = N.rt_here()
        if not m then return true, reply('nav: no position yet -- try again in a moment.') end
        R.rec = {name = name, legs = {{zone = zone_id(), raw = {}}}, marks = 1}
        N.rt_add(R.rec.legs[1], m, true)
        -- v6.48 (Mark, 12-22: "I have to fight the navigation to build new the nav
        -- points... When trying to record a nav it needs to stop pushing me
        -- around"): while you record, nothing of AA moves you -- the fight, aa
        -- nav / routes, aa follow / stacking and aa farm beads wait until rec done
        AA_NAV_REC = os.clock()
        if R.run then N.rt_stop(true) end
        walk_stop(N.armed)
        N.armed, N.goal, N.seek = nil, nil, nil
        windower.ffxi.run(false)
        if aa_running and aa_running() then N.stop_guard = os.clock(); send('aa stop') end
        local old = N.rt_load()[name] and ' (replaces the saved one when you finish)' or ''
        return true, reply(string.format('nav: recording route %s from here (X %d, Y %d)%s -- run along; aa nav pt at turns, aa nav rec done at the end.',
            name, math.floor(m.x + 0.5), math.floor(m.y + 0.5), old))
    end
    if low == 'pt' or low == 'point' then
        local rc = R.rec
        if not rc then return true, reply('nav: not recording -- aa nav rec <name> first.') end
        local m = N.rt_here()
        if not m then return true end
        local leg = rc.legs[#rc.legs]
        if leg.zone ~= zone_id() then leg = {zone = zone_id(), raw = {}}; rc.legs[#rc.legs + 1] = leg end
        N.rt_add(leg, m, true)
        rc.marks = rc.marks + 1
        return true, reply(string.format('nav: point %d (X %d, Y %d).', rc.marks, math.floor(m.x + 0.5), math.floor(m.y + 0.5)))
    end
    if low == 'routes' then
        local all, base, n = N.rt_load(), N.rt_base(), 0
        reply('nav: ' .. select(2, N.rt_base_info()))   -- v6.70
        local keys, seen = {}, {}
        for k in pairs(all) do keys[#keys + 1] = k; seen[k] = true end
        for k in pairs(base) do if not seen[k] then keys[#keys + 1] = k end end
        table.sort(keys)
        for _, k in ipairs(keys) do
            local r, zs, pts = N.rt_get(k), {}, 0
            for _, l in ipairs(r.legs or {}) do zs[#zs + 1] = zname(l.zone); pts = pts + #N.rt_pts(l.pts) end
            reply(string.format('route %s: %s, %d points (by %s, %s)%s', k, table.concat(zs, ' > '), pts, tostring(r.by), tostring(r.made),
                all[k] and '' or ' [shipped]'))
            n = n + 1
        end
        return false   -- the learned NPC routes list carries on
    end
    local fq = low:match('^forget%s+([%w_%-]+)$')
    if fq and N.rt_load()[fq] then
        N.rt_load()[fq] = nil
        N.rt_save()
        return true, reply('nav: route ' .. fq .. ' forgotten.' .. (N.rt_base()[fq] and ' (the shipped one is used again)' or ''))
    end
    if fq and N.rt_base()[fq] then
        return true, reply('nav: ' .. fq .. ' is a shipped route (aa_routes.lua) -- aa nav rec ' .. fq .. ' records your own over it.')
    end
    if low ~= '' and N.rt_get(low) then
        if R.rec then return true, reply('nav: recording route ' .. R.rec.name .. ' -- aa nav rec done first.') end
        N.rt_go(low, ctx)
        return true
    end
    -- v6.70: a route-like name (king1, behemoth1) that is not here: say why
    -- instead of looking for a place called that
    if low:match('^[%a_]+[%a_%-]*%d+$') then
        local n, info = N.rt_base_info()
        return true, reply(string.format('nav: no route %s on this PC (v%s). %s; yours: %d. aa nav routes lists them.',
            low, tostring(_addon and _addon.version or '?'), info, (function() local c = 0; for _ in pairs(N.rt_load()) do c = c + 1 end; return c end)()))
    end
    return false
end
-- ===========================================================================
-- v6.42: MOUNT FOR AA NAV (Mark, 12-21: "for aa nav, if you are in a zone that
-- can use a mount, please hop on mount for the navigations"). Before a walk
-- of nav.mount_min (40) yalms or more -- a recorded route (to its next door /
-- ??? or the end of the zone's part) or the walk to a warp -- AA calls your
-- mount (party.mount, else Raptor) and rides. Off it again before clicking a
-- door / ??? / warp NPC and at the end of a route. A zone where mounting
-- doesn't work is not tried again this session; when the game says it can't
-- be used there, that is kept (data/nav_learned.lua "nomount:<zone>", shipped).
-- nav.mount = false turns it off.
-- ===========================================================================
N.MT = {nomount = {}, try_z = {}, busy = nil, watch = nil}
function N.mounted() local p = me(); return p ~= nil and (p.status == 5 or p.status == 85) end
function N.mount_name()
    local c = AA_CFG and AA_CFG.party
    local n = type(c) == 'table' and c.mount or nil
    return (type(n) == 'string' and n ~= '') and n or 'Raptor'
end
function N.mount_busy() return N.MT.busy ~= nil and os.clock() < N.MT.busy end
-- a walk of dist yalms is starting / going on: true = stop this tick (mounting)
function N.mount_wanted(dist)
    if opt('mount') == false then return false end
    if N.mount_busy() then return true end
    local p = me()
    if not p or p.status ~= 0 then return false end
    if (dist or 0) < (tonumber(opt('mount_min')) or 40) then return false end
    local z = zone_id()
    if N.MT.nomount[z] or (N.learned and N.learned['nomount:' .. z]) then return false end
    if in_mog_house() then return false end
    if os.clock() - (N.MT.try_z[z] or -100) < 30 then return false end
    N.MT.try_z[z] = os.clock()
    N.MT.busy = os.clock() + 7
    windower.ffxi.run(false)
    coroutine.schedule(function()
        coroutine.sleep(0.5)
        N.MT.watch = {z = z, till = os.clock() + 5}
        send('input /mount "' .. N.mount_name() .. '"')
        local t0 = os.clock()
        while os.clock() - t0 < 5 and not N.mounted() do coroutine.sleep(0.25) end
        if N.mounted() then
            dbg('mounted (' .. N.mount_name() .. ') in ' .. zname(z))
            coroutine.sleep(0.5)
        else
            N.MT.nomount[z] = true
            dbg('no mount in ' .. zname(z) .. ' -- walking (not tried again here this session)')
        end
        N.MT.watch = nil
        N.MT.busy = nil
    end, 0)
    return true
end
-- the game's "can't use that here" while AA mounts: kept for the zone (shipped with aa_navdata)
windower.register_event('incoming text', function(original)
    local w = N.MT.watch
    if not w or type(original) ~= 'string' or os.clock() > w.till then return end
    local t = original:lower()
    if t:find('cannot', 1, true) and (t:find('area', 1, true) or t:find('here', 1, true)) then
        N.MT.nomount[w.z] = true
        if N.learned and not N.learned['nomount:' .. w.z] then
            N.learned['nomount:' .. w.z] = 1
            pcall(save_learned)
            dbg('no mounts in ' .. zname(w.z) .. ' (the game said so) -- remembered')
        end
    end
end)
-- before a click / warp / at the end: off the mount (in a coroutine)
function N.dismount_wait()
    if not N.mounted() then return end
    windower.ffxi.run(false)
    send('input /dismount')
    local t0 = os.clock()
    while os.clock() - t0 < 3 and N.mounted() do coroutine.sleep(0.2) end
    coroutine.sleep(0.6)
end

-- recording and walking, 10x a second
N.RT.next_t, N.RT.zone = 0, 0
windower.register_event('prerender', function()
    local R = N.RT
    if not (R.rec or R.run or R.resume) then return end
    local now = os.clock()
    if now < R.next_t then return end
    R.next_t = now + 0.1
    local z = zone_id()
    local m = N.rt_here()
    if z ~= R.zone then R.zone, R.zone_t = z, now end
    -- recording: a trail point every 1.5y; a new zone = a new leg
    local rc = R.rec
    if rc and m then
        local leg = rc.legs[#rc.legs]
        if leg.zone ~= z then leg = {zone = z, raw = {}}; rc.legs[#rc.legs + 1] = leg end
        N.rt_add(leg, m, #leg.raw == 0)
    end
    -- from another zone: walk once aa nav has landed in the first one
    local rs = R.resume
    if rs then
        if now - rs.t > 900 then R.resume = nil   -- v6.15: 15 min for a trip of several legs
        elseif z == rs.zone and m and not (N.armed or N.cur or N.pending or N.seek) and now - (R.zone_t or now) > 3 then
            R.resume = nil
            pcall(N.rt_begin, rs.name, rs.ctx)
        end
    end
    local a = R.run
    if not a then return end
    if not m then
        if a.running then windower.ffxi.run(false); a.running = false end
        return
    end
    local p = me()
    local st = p and p.status or 0
    if st == 2 or st == 3 then N.rt_stop(); return tell_ctx(a.ctx, my_name() .. ': route ' .. a.name .. ' stopped (KO).') end
    if st == 1 then   -- fighting: wait, carry on after
        if a.running then windower.ffxi.run(false); a.running = false end
        a.best_t = now
        return
    end
    local leg = a.r.legs[a.li]
    if leg.zone ~= z then
        -- crossed a zone line: the next leg in this zone
        local nl = a.r.legs[a.li + 1]
        if nl and nl.zone == z then
            if now - (R.zone_t or now) < 2 then return end
            local np, nu = N.rt_pts(nl.pts), nl.uses or {}   -- v7.08: mesh fill-in in the background
            a.li, a.pts, a.uses, a.used = a.li + 1, np, nu, {}
            a.pi = N.rt_nearest(a.pts, m)
            N.rt_mesh(a, true)
            a.exit, a.best, a.best_t, a.tries, a.det = nil, math.huge, now, 0, nil
            leg = nl
        else
            N.rt_stop()
            return tell_ctx(a.ctx, string.format('%s: route %s stopped -- %s is not on it.', my_name(), a.name, zname(z)))
        end
    end
    -- v7.25 / v7.26 (Mark, 12-27: "//aa nav king1 -- add stealth tactics to nav
    -- routes" ... "only use tools when getting to mobs that have ability to
    -- agro, not for the full route"): as they come up along the leg
    if opt('stealth') ~= false and not a.busy then
        a.stj = a.stj or {}
        local r = N.stealth_jit(a.stj, a.ctx, N.nav_force, N.st_ahead(a.pts, a.pi))
        if r == 'stop' then if N.RT.run == a then N.rt_stop() end; return end
        if r == 'wait' then
            if a.running then windower.ffxi.run(false); a.running = false end
            a.best, a.best_t = math.huge, now
            return
        end
    end
    if a.busy then   -- clicking a door / answering its menu
        if os.clock() - (a.busy_t or os.clock()) < 40 then return end
        a.busy = false
        dbg('route ' .. a.name .. ': click on point ' .. a.pi .. ' took over 40s -- walking on')
    end
    local pt = a.pts[a.pi]
    local last = (a.pi >= #a.pts)
    while pt and math.sqrt((m.x - pt.x) ^ 2 + (m.y - pt.y) ^ 2) <= (last and 1.0 or a.uses[a.pi] and 1.5 or 2.0) do
        if a.uses[a.pi] and not a.used[a.pi] then
            a.used[a.pi] = true
            if a.running then windower.ffxi.run(false); a.running = false end
            a.busy = true
            coroutine.schedule(function()
                -- v6.22: no pcall around rt_use -- it sleeps (coroutine.sleep), and a
                -- yield inside pcall fails on Windower ("attempt to yield across a
                -- C-call boundary"): the click died right after "clicking ??? (try 1)"
                -- and the walk ran on toward the downstairs points (12-16 01:40 and
                -- Scracheebrat 02:17). A click that hangs is let go after 40s.
                a.busy_t = os.clock()
                local ok, err = true, N.rt_use(a, a.uses[a.pi])
                if a.skip_to and N.RT.run == a then a.pi, a.skip_to = a.skip_to, nil end   -- v6.23
                if ok and err == 'nomove' and N.RT.run == a then   -- v6.17: don't run on past the ???
                    -- v6.18 (Mark: "try to access the ??? a 2nd and 3rd time, moving
                    -- back to the ??? location and stopping"): back to its spot, click again
                    a.use_tries = a.use_tries or {}
                    local n = (a.use_tries[a.pi] or 1) + 1
                    a.use_tries[a.pi] = n
                    local nm = tostring(a.uses[a.pi] and a.uses[a.pi].name)
                    if n <= 3 then
                        a.used[a.pi] = nil   -- walks back to the spot, stops, clicks again
                        dbg(string.format('route %s: %s did not move you -- try %d of 3', a.name, nm, n))
                        tell_ctx(a.ctx, string.format('%s: route %s -- the %s did not move you, trying again (%d of 3).', my_name(), a.name, nm, n))
                    else
                        N.rt_stop()
                        tell_ctx(a.ctx, string.format('%s: route %s stopped at the %s -- it did not move you after 3 tries. Click it yourself, then aa nav %s carries on from there.',
                            my_name(), a.name, nm, a.name))
                    end
                end
                a.busy = false; a.best, a.best_t, a.tries = math.huge, os.clock(), 0
            end, 0)
            return
        end
        a.pi = a.pi + 1; pt = a.pts[a.pi]; last = (a.pi >= #a.pts)
        a.best, a.best_t, a.tries = math.huge, now, 0
    end
    if not pt then
        if a.r.legs[a.li + 1] then
            -- end of this zone's leg: keep running the same way through the zone line
            if not a.exit then
                local p1, p2 = a.pts[#a.pts - 1] or {x = m.x, y = m.y}, a.pts[#a.pts]
                a.exit = {dx = p2.x - p1.x, dy = p2.y - p1.y, t = now}
            end
            if now - a.exit.t > 8 then
                N.rt_stop()
                return tell_ctx(a.ctx, string.format('%s: route %s -- no zone change at the end of the %s part; walk on and aa nav %s again.', my_name(), a.name, zname(z), a.name))
            end
            windower.ffxi.run(a.exit.dx, a.exit.dy)
            a.running = true
            return
        end
        N.rt_stop()
        if N.mounted() then coroutine.schedule(N.dismount_wait, 0) end   -- v6.42
        return tell_ctx(a.ctx, string.format('%s: route %s done -- at the end spot (X %d, Y %d).', my_name(), a.name, math.floor(m.x + 0.5), math.floor(m.y + 0.5)))
    end
    -- v6.42: a long way to the next door / ??? (or the end of this part): ride
    if N.mount_busy() then a.best_t = now; return end
    if st == 0 and opt('mount') ~= false and not a.det then
        local rem, prev = 0, m
        for i = a.pi, #a.pts do
            local q = a.pts[i]
            rem = rem + math.sqrt((q.x - prev.x) ^ 2 + (q.y - prev.y) ^ 2); prev = q
            if a.uses[i] or rem > 200 then break end
        end
        if N.mount_wanted(rem) then a.best_t = now; a.running = false; return end
    end
    local gd = math.sqrt((m.x - pt.x) ^ 2 + (m.y - pt.y) ^ 2)
    local dx, dy = pt.x - m.x, pt.y - m.y
    if a.det and now < a.det.t_end then   -- going around something
        local th = math.rad(a.det.deg)
        windower.ffxi.run(dx * math.cos(th) + dy * math.sin(th), -dx * math.sin(th) + dy * math.cos(th))
        a.running = true
        return
    end
    if a.det then a.det = nil; a.best, a.best_t = gd, now end
    if gd < a.best - 1 then a.best, a.best_t = gd, now end
    if a.mesh_wait then a.best_t = now; return end   -- v7.08: the way round is being worked out
    if now - a.best_t > 2 and not pt.mesh_tried then   -- v7.02: the way round on the mesh first
        pt.mesh_tried = true
        local M = N.mesh()
        if M and M.has(z) then   -- v7.08: in the background, standing still meanwhile
            a.mesh_wait = true
            windower.ffxi.run(false)
            a.running = false
            local pi0 = a.pi
            N.mesh_detour(pt, 'stuck', nil, function(w)
                a.mesh_wait = nil
                a.best, a.best_t = math.huge, os.clock()
                if N.RT.run ~= a or a.pi ~= pi0 or not (w and #w > 1) then return end
                local n = #w - 1
                local nu, nd = {}, {}
                for k, u in pairs(a.uses) do nu[k >= a.pi and k + n or k] = u end
                for k, u in pairs(a.used) do nd[k >= a.pi and k + n or k] = u end
                for k = 1, n do table.insert(a.pts, a.pi + k - 1, {x = w[k].x, y = w[k].y, mesh = true}) end
                a.uses, a.used = nu, nd
            end)
            return
        end
    end
    if now - a.best_t > 2 then
        a.tries = a.tries + 1
        local dt = ({{50, 1.2}, {-50, 1.5}, {80, 2}, {-80, 2}, {110, 2.5}, {-110, 2.5}})[a.tries]   -- v8.68: 50 deg first
        if not dt then
            N.rt_stop()
            return tell_ctx(a.ctx, string.format('%s: route %s stopped -- stuck %dy from point %d. Walk past it and aa nav %s again.',
                my_name(), a.name, math.floor(gd + 0.5), a.pi, a.name))
        end
        a.det = {deg = dt[1], t_end = now + dt[2]}
        dbg(string.format('route %s: stuck %dy from point %d -- going around (%d deg)', a.name, math.floor(gd + 0.5), a.pi, dt[1]))
        return
    end
    windower.ffxi.run(dx, dy)
    a.running = true
end)


-- v6.11: a door / NPC on a route: click it, answer its menu with the recorded choices
function N.rt_use(a, u)
    local mob = windower.ffxi.get_mob_by_index(tonumber(u.idx) or 0)
    if not (mob and mob.name == u.name) then
        mob = nil
        local bd = nil
        for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
            if name == u.name then
                local m2 = windower.ffxi.get_mob_by_index(idx)
                if m2 and (m2.id or 0) > 0 and m2.distance and (not bd or m2.distance < bd) then mob, bd = m2, m2.distance end
            end
        end
    end
    if not mob then
        return tell_ctx(a.ctx, string.format('%s: route %s -- no %s here to click, walking on.', my_name(), a.name, tostring(u.name)))
    end
    if N.mounted() then N.dismount_wait() end   -- v6.42: off the mount to click
    local steps = {}
    for tok in tostring(u.seq or ''):gmatch('[^;]+') do
        local cx, cy, cz, cu, cr = tok:match('^c:(%-?[%d%.]+),(%-?[%d%.]+),(%-?[%d%.]+),(%-?%d+),(%-?%d+)$')
        local mn, op, uk, au = tok:match('^(%d+),(%d+),(%d+),(%d)$')
        if cx then steps[#steps + 1] = {c = true, x = tonumber(cx), y = tonumber(cy), z = tonumber(cz), unk = tonumber(cu), rot = tonumber(cr)}
        elseif mn then steps[#steps + 1] = {menu = tonumber(mn), opt = tonumber(op), unk = tonumber(uk), auto = au == '1'} end
    end
    local w = {npc = mob.id, steps = steps, t = os.clock()}
    N.RT.wait_menu = w
    tell_ctx(a.ctx, string.format('%s: route %s -- at the %s (point %d), clicking it%s.', my_name(), a.name, mob.name, a.pi,
        #steps > 0 and ' and answering its menu' or ''))   -- v6.21
    windower.ffxi.turn(-math.atan2(mob.y - (N.rt_here() or mob).y, mob.x - (N.rt_here() or mob).x))
    for try = 1, 2 do
        if w.got or N.RT.run ~= a then break end
        dbg(string.format('route %s: clicking %s (try %d)', a.name, mob.name, try))
        set_target(mob.index)
        coroutine.sleep(0.2)
        packets.inject(packets.new('outgoing', 0x01A, {
            ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
        local t0 = os.clock()
        while os.clock() - t0 < 2.5 and not w.got do coroutine.sleep(0.1) end
        if w.got or #steps == 0 then break end   -- a door with no menu: one click
    end
    N.RT.wait_menu = nil
    if w.got and #steps > 0 then
        local here0 = N.rt_here()
        for i, st in ipairs(steps) do
            coroutine.sleep(i == 1 and 0.3 or 0.6)
            if st.c then   -- v6.15: the same-zone move the ??? does (downstairs)
                local pk = packets.new('outgoing', 0x05C)
                pk['Target ID'] = w.got.npc
                pk['Target Index'] = w.got.idx
                pk['Zone'] = zone_id()
                pk['Menu ID'] = w.got.menu
                pk['X'], pk['Y'], pk['Z'] = st.x, st.y, st.z
                pk['_unknown1'] = st.unk or 0
                pk['Rotation'] = st.rot or 0
                N.RT.ack = nil
                packets.inject(pk)
                local t1 = os.clock()
                while os.clock() - t1 < 2 and not N.RT.ack do coroutine.sleep(0.1) end
                dbg(string.format('route %s: %s move to %.1f, %.1f, %.1f sent (%s)', a.name, mob.name, st.x, st.y, st.z, N.RT.ack and 'answered' or 'no answer'))
            else
                local pk = packets.new('outgoing', 0x05B)
                pk['Target'] = w.got.npc
                pk['Option Index'] = st.opt
                pk['_unknown1'] = st.unk or 0
                pk['Target Index'] = w.got.idx
                pk['Automated Message'] = st.auto and true or false
                pk['_unknown2'] = 0
                pk['Zone'] = zone_id()
                pk['Menu ID'] = w.got.menu
                packets.inject(pk)
                dbg(string.format('route %s: %s menu %s option %s%s', a.name, mob.name, tostring(w.got.menu), tostring(st.opt), st.auto and ' (step)' or ''))
            end
        end
        coroutine.sleep(1.5)
        local here1 = N.rt_here()
        if here0 and here1 then
            dbg(string.format('route %s: after %s you are %.1fy from where you clicked', a.name, mob.name,
                math.sqrt((here1.x - here0.x) ^ 2 + (here1.y - here0.y) ^ 2)))
        end
        -- v6.17: a move that didn't happen: stop here (not run on toward the next floor)
        for _, st in ipairs(steps) do
            if st.c then
                local t2 = os.clock()
                local h = N.rt_here()
                while os.clock() - t2 < 4 and not (h and math.sqrt((h.x - st.x) ^ 2 + (h.y - st.y) ^ 2) <= 6) do
                    coroutine.sleep(0.25); h = N.rt_here()
                end
                if not (h and math.sqrt((h.x - st.x) ^ 2 + (h.y - st.y) ^ 2) <= 6) then return 'nomove' end
                tell_ctx(a.ctx, string.format('%s: route %s -- the %s moved you (X %d, Y %d), walking on.', my_name(), a.name, mob.name,
                    math.floor(h.x + 0.5), math.floor(h.y + 0.5)))   -- v6.21
                -- v6.23 (Mark: "the king1 nav goes backwards a bit [after the ???]"):
                -- carry on from the nearest point ahead of where the move put you
                local bi, bd = nil, nil
                for i = a.pi + 1, math.min(#a.pts, a.pi + 8) do
                    if a.uses[i] then break end
                    local d = math.sqrt((h.x - a.pts[i].x) ^ 2 + (h.y - a.pts[i].y) ^ 2)
                    if not bd or d < bd then bi, bd = i, d end
                end
                if bi then
                    local n = a.pts[bi + 1]
                    if n and not a.uses[bi] and math.sqrt((h.x - n.x) ^ 2 + (h.y - n.y) ^ 2) <
                       math.sqrt((a.pts[bi].x - n.x) ^ 2 + (a.pts[bi].y - n.y) ^ 2) then bi = bi + 1 end
                    a.skip_to = bi
                end
                return
            end
        end
        tell_ctx(a.ctx, string.format('%s: route %s -- %s done, walking on.', my_name(), a.name, mob.name))   -- v6.21
    elseif #steps > 0 then
        tell_ctx(a.ctx, string.format('%s: route %s -- %s did not open its menu; walking on.', my_name(), a.name, mob.name))
    end
    coroutine.sleep(2.5)   -- the door opens
end
-- ===========================================================================
-- v7.78 GATES ON THE WAY (Mark, 12-28: "aa nav didn't open banishing gate #3.
-- Please add that"). A gate / door inside a zone (Garlaige Citadel's Banishing
-- Gates: open with the Pouch of weighted stones, or 4 on the switches) is
-- clicked when an AA walk (nav, farm, route, to a warp) stands stuck within 6y
-- of it: once per gate per 20 s, and its menu answered the way you answered it
-- by hand -- every gate / door / lever you click yourself is learned
-- ("open:<zone>:<name>" = its menu answers, "-" = a plain click). A gate whose
-- menu AA doesn't know yet is left open on screen for you to answer once.
-- ===========================================================================
N.GT = {clicked = {}, busy = false}
function N.is_opener(name, z)
    if type(name) ~= 'string' or name == '' then return false end
    if name:find('^Banishing Gate') then return true end
    -- v8.06 (Mark, 12-28: "in Xarcabard S, it didn't open the Iron Bar Gate to get to
    -- the zone ... please add that to zone connections systems"): a gate / door /
    -- grate in the way of an AA walk is clicked, learned or not (Castle Zvahl
    -- Baileys [S]'s Iron Bar Gate stands in front of the way into Xarcabard [S]);
    -- a menu not learned yet is left for you to answer once
    if name:find('Gate$') or name:find('Door$') or name:find('Grate$') or name:find('Gate %d+$') or name:find('Door %d+$') then return true end
    return N.learned ~= nil and N.learned['open:' .. tostring(z or zone_id()) .. ':' .. name] ~= nil
end
function N.walking_aa()
    return N.MW ~= nil or N.armed ~= nil or (N.RT and N.RT.run ~= nil) or (N.RF ~= nil and N.RF.on == true)
end
-- v8.18 (Mark, 12-28: "//aa move target, this should be on by default with
-- walking.. //aa nav, //aa farm"): while an aa nav trip / walk or a Voidwalker /
-- pop-item farm runs, move_to_target is nav.farm_move ('melee': run in and hit
-- what you fight); the setting you had comes back when it ends. (The route and
-- beads farms set it themselves, as before.) Changed by hand meanwhile: kept.
-- v8.84: a farm runs (route / pop / beads / Voidwalker): autoattack.lua runs in and hits
function aa_nav_farm_on()
    return (N.RF and N.RF.on) or (N.PF and N.PF.on == true) or (N.FB and N.FB.on) or (N.VW and N.VW.on) or false
end
function N.move_tick()
    local now = os.clock()
    if now < (N.MV_T or 0) then return end
    N.MV_T = now + 1
    if (N.RF and N.RF.on) or (N.FB and N.FB.on) then return end
    local on = (N.VW ~= nil and N.VW.on) or (N.PF ~= nil and N.PF.on == true) or N.MW ~= nil or N.armed ~= nil
        or N.goal ~= nil or (N.RT ~= nil and N.RT.run ~= nil)
    local want = opt('farm_move') or 'melee'
    if on and N.MV_WAS == nil then
        N.MV_WAS = move_to_target or 'off'
        move_to_target = want
    elseif not on and N.MV_WAS ~= nil then
        if move_to_target == want then move_to_target = N.MV_WAS end
        N.MV_WAS = nil
    end
end
function N.gate_tick()
    local G = N.GT
    local now = os.clock()
    if G.busy or now < (G.next or 0) then return end
    G.next = now + 0.5
    if not N.walking_aa() then G.x = nil; return end
    local m = windower.ffxi.get_mob_by_target('me')
    local p = me()
    if not (m and tonumber(m.x) and p) or (p.status ~= 0 and p.status ~= 5 and p.status ~= 85) then G.x = nil; return end
    if not G.x or math.sqrt((m.x - G.x) ^ 2 + (m.y - G.y) ^ 2) > 1 then G.x, G.y, G.t = m.x, m.y, now; return end
    if now - G.t < 2 then return end
    local z = zone_id()
    local best, bd
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if N.is_opener(name, z) and now - (G.clicked[idx] or -99) > 20 then
            local o = windower.ffxi.get_mob_by_index(idx)
            if o and (o.id or 0) > 0 and tonumber(o.x) and not (o.x == 0 and o.y == 0) then
                local d = math.sqrt((o.x - m.x) ^ 2 + (o.y - m.y) ^ 2)
                if d <= 6 and (not bd or d < bd) then best, bd = o, d end
            end
        end
    end
    if not best then return end
    G.clicked[best.index] = now
    G.t = now
    G.busy = true
    coroutine.schedule(function() N.gate_open(best) end, 0)
end
function N.gate_open(mob)
    local G = N.GT
    local z = zone_id()
    local L = N.learned and N.learned['open:' .. z .. ':' .. mob.name]
    local steps = {}
    for tok in tostring(L or ''):gmatch('[^;]+') do
        local mn, op, uk, au = tok:match('^(%d+),(%d+),(%d+),(%d)$')
        if mn then steps[#steps + 1] = {menu = tonumber(mn), opt = tonumber(op), unk = tonumber(uk), auto = au == '1'} end
    end
    local busy_rt = N.RT.wait_menu ~= nil
    windower.ffxi.run(false)
    if N.mounted() then N.dismount_wait() end
    local w = {npc = mob.id, steps = steps, t = os.clock()}
    if not busy_rt then N.RT.wait_menu = w end
    dbg(string.format('gate: %s in the way -- clicking it (%s)', mob.name, L and (#steps .. ' menu answers') or 'menu not learned yet'))
    set_target(mob.index)
    coroutine.sleep(0.2)
    packets.inject(packets.new('outgoing', 0x01A, {
        ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
    local t0 = os.clock()
    while os.clock() - t0 < 2.5 and not w.got do coroutine.sleep(0.1) end
    if N.RT.wait_menu == w then N.RT.wait_menu = nil end
    if w.got and #steps > 0 then
        for i, st in ipairs(steps) do
            coroutine.sleep(i == 1 and 0.3 or 0.6)
            local pk = packets.new('outgoing', 0x05B)
            pk['Target'] = w.got.npc
            pk['Option Index'] = st.opt
            pk['_unknown1'] = st.unk or 0
            pk['Target Index'] = w.got.idx
            pk['Automated Message'] = st.auto and true or false
            pk['_unknown2'] = 0
            pk['Zone'] = zone_id()
            pk['Menu ID'] = w.got.menu
            packets.inject(pk)
        end
        say(string.format('%s: opened %s.', my_name(), mob.name))
    elseif w.got then
        say(string.format('%s: %s is in the way -- answer its menu once by hand (AA learns it and opens it from then on).', my_name(), mob.name))
    end
    coroutine.sleep(2.5)   -- the gate opens
    G.busy = false
end
-- by hand: a gate / door / lever you click and what you answer
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if injected or (id ~= 0x01A and id ~= 0x05B) then return end
    local G = N.GT
    local p = packets.parse('outgoing', data)
    if id == 0x01A then
        if p['Category'] ~= 0 then return end
        local mob = p['Target Index'] and windower.ffxi.get_mob_by_index(p['Target Index'])
        local nm = mob and mob.name
        if not (type(nm) == 'string' and (nm:find('Gate') or nm:find('Door') or nm:find('Lever') or nm:find('Switch'))) then return end
        if (mob.id or 0) < 0x1000000 or mob.spawn_type == 13 then return end
        local cap = {idx = mob.index, name = nm, z = zone_id(), seq = {}}
        G.cap = cap
        coroutine.schedule(function()   -- still in this zone (not a zone door): kept
            if G.cap == cap then G.cap = nil end
            if zone_id() ~= cap.z or not N.learned then return end
            local sq = {}
            for _, st in ipairs(cap.seq) do sq[#sq + 1] = string.format('%d,%d,%d,%d', st.menu, st.opt, st.unk, st.auto and 1 or 0) end
            local v = (#sq > 0) and table.concat(sq, ';') or '-'
            local k = 'open:' .. cap.z .. ':' .. cap.name
            if N.learned[k] ~= v and not (v == '-' and N.learned[k]) then
                N.learned[k] = v
                pcall(save_learned)
                dbg('learned: ' .. cap.name .. ' opens with ' .. v)
            end
        end, 8)
    else
        local cap = G.cap
        if not (cap and p['Target Index'] == cap.idx) then return end
        cap.seq[#cap.seq + 1] = {menu = p['Menu ID'] or 0, opt = p['Option Index'] or 0, unk = p['_unknown1'] or 0,
                                 auto = p['Automated Message'] and true or false}
    end
end)
-- menus: recording keeps what you click and pick; walking answers it
windower.register_event('incoming chunk', function(id, data, modified, injected, blocked)
    if not injected and id == 0x05C then N.RT.ack = os.clock() end   -- v6.15: a same-zone move answered
    if injected or (id ~= 0x034 and id ~= 0x032) then return end
    local h = N.NPC_HIDE   -- v8.81: Surveyor / Joachim menus: never drawn while AA answers
    if h and os.clock() - h.t < 15 then
        local p = packets.parse('incoming', data)
        if p['NPC'] == h.npc then
            if not h.w.got then h.w.got = {npc = p['NPC'], idx = p['NPC Index'], menu = p['Menu ID']}
            else h.w.got.menu = p['Menu ID'] or h.w.got.menu end
            if h.answered then h.reopened = true end
            return true
        end
    end
    local w = N.RT.wait_menu
    if not w or w.got then return end
    local p = packets.parse('incoming', data)
    if p['NPC'] ~= w.npc then return end
    w.got = {npc = p['NPC'], idx = p['NPC Index'], menu = p['Menu ID']}
    if #w.steps > 0 then return true end   -- answered by packets: the menu is not drawn
end)
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if id == 0x01A and not injected then N.NPC_HIDE = nil end   -- v8.81: you talk to someone: their menu is drawn
    local rc = N.RT.rec
    if injected or not rc or (id ~= 0x01A and id ~= 0x05B and id ~= 0x05C) then return end
    local p = packets.parse('outgoing', data)
    local leg = rc.legs[#rc.legs]
    if id == 0x01A then
        if p['Category'] ~= 0 then return end
        local mob = p['Target Index'] and windower.ffxi.get_mob_by_index(p['Target Index'])
        local m = N.rt_here()
        if not (mob and m and type(mob.name) == 'string' and mob.name ~= '') then return end
        if leg.zone ~= zone_id() then leg = {zone = zone_id(), raw = {}}; rc.legs[#rc.legs + 1] = leg end
        N.rt_add(leg, m, true)
        local pt = leg.raw[#leg.raw]
        pt.use = {name = mob.name, idx = mob.index, seq = {}, t = os.clock()}
        rc.last_use = pt.use
        rc.marks = rc.marks + 1
        windower.add_to_chat(207, string.format('[AA] nav: point %d -- clicking %s (kept, with any menu choice you make).', rc.marks, mob.name))
    elseif id == 0x05C then   -- v6.15: the ??? moves you (downstairs): keep where to
        local u = rc.last_use
        if not (u and os.clock() - u.t < 120 and p['Target Index'] == u.idx) then return end
        u.seq[#u.seq + 1] = {c = true, x = p['X'] or 0, y = p['Y'] or 0, z = p['Z'] or 0, unk = p['_unknown1'] or 0, rot = p['Rotation'] or 0}
        windower.add_to_chat(207, string.format('[AA] nav: %s move kept (%.1f, %.1f).', u.name, p['X'] or 0, p['Y'] or 0))
    else
        local u = rc.last_use
        if not (u and os.clock() - u.t < 120 and p['Target Index'] == u.idx) then return end
        u.seq[#u.seq + 1] = {menu = p['Menu ID'], opt = p['Option Index'], unk = p['_unknown1'] or 0, auto = p['Automated Message'] and true or false}
        if not p['Automated Message'] then
            windower.add_to_chat(207, string.format('[AA] nav: %s menu choice %d kept.', u.name, p['Option Index'] or 0))
        end
    end
end)

-- ===========================================================================
-- v6.20: progress every 5s to whoever sent the nav (Mark, 12-16: "when
-- navigating, please provide updates every 5 seconds back to the person that
-- sent the command"). A route walk, getting to a route's start, a warp menu,
-- waiting for the zone change, walking to a warp NPC, a trip of several legs.
-- (Looking for an NPC already says where it is every seek_every s.)
-- nav.update_every in aa_config.lua: seconds (0 = off).
-- ===========================================================================
N.UPD = {next = 0, key = nil}
function N.upd_status(now)
    local R = N.RT
    local me_m = windower.ffxi.get_mob_by_target('me')
    local a = R and R.run
    if a and a.pts then
        local togo, pt = 0, a.pts[a.pi]
        if pt and me_m and tonumber(me_m.x) then
            togo = math.sqrt((me_m.x - pt.x) ^ 2 + (me_m.y - pt.y) ^ 2)
            for i = a.pi + 1, #a.pts do
                togo = togo + math.sqrt((a.pts[i].x - a.pts[i - 1].x) ^ 2 + (a.pts[i].y - a.pts[i - 1].y) ^ 2)
            end
        end
        -- v6.21 (Mark: "Nav updates should include key points like ??? and
        -- doors"): the next thing to click on the way, and how far along the path
        local nk = ''
        if pt and me_m and tonumber(me_m.x) then
            local d = math.sqrt((me_m.x - pt.x) ^ 2 + (me_m.y - pt.y) ^ 2)
            for i = a.pi, #a.pts do
                if i > a.pi then d = d + math.sqrt((a.pts[i].x - a.pts[i - 1].x) ^ 2 + (a.pts[i].y - a.pts[i - 1].y) ^ 2) end
                local u = a.uses[i]
                if u and not a.used[i] then
                    nk = string.format(' Next: %s in %dy (point %d).', tostring(u.name), math.floor(d + 0.5), i)
                    break
                end
            end
            if nk == '' then
                local more = 0
                for li = a.li + 1, #(a.r.legs or {}) do for _ in pairs(a.r.legs[li].uses or {}) do more = more + 1 end end
                nk = more > 0 and string.format(' Next: zone line, then %d more to click.', more) or ' Next: the end spot.'
            end
        end
        local legs = #(a.r.legs or {})
        local st = a.busy and ('at the ' .. tostring(a.uses[a.pi] and a.uses[a.pi].name or 'door') .. ', clicking')
                   or (me() and me().status == 1) and 'fighting, walk waits' or 'walking'
        return 'rt:' .. a.name, a.ctx, string.format('%s: route %s -- %s, point %d of %d%s, %dy to go.%s', my_name(), a.name, st,
            math.min(a.pi, #a.pts), #a.pts, legs > 1 and string.format(' (part %d of %d, %s)', a.li, legs, zname(zone_id())) or '',
            math.floor(togo + 0.5), nk)
    end
    local rs = R and R.resume
    if rs then
        return 'rs:' .. rs.name, rs.ctx, string.format('%s: route %s -- getting to %s first (%ds so far, now in %s).',
            my_name(), rs.name, zname(rs.zone), math.floor(now - rs.t), zname(zone_id()))
    end
    if N.cur then
        return 'cur', N.cur.ctx, string.format('%s: warping -- %s menu (%s).', my_name(), tostring(N.cur.npc and N.cur.npc.name or 'warp'), tostring(N.cur.label))
    end
    local pd = N.pending
    if pd then
        return 'pd', pd.ctx, string.format('%s: waiting for the zone change to %s (%ds).', my_name(), tostring(pd.label), math.floor(now - pd.t))
    end
    local ar = N.armed
    if ar and ar.o then
        local dv, d = ar.o.dev, nil
        local mob = dv and dv.mob and windower.ffxi.get_mob_by_index(dv.mob.index)
        if mob and mob.distance then d = math.sqrt(mob.distance)
        elseif dv and dv.x and me_m and tonumber(me_m.x) then d = math.sqrt((me_m.x - dv.x) ^ 2 + (me_m.y - dv.y) ^ 2) end
        return 'ar', ar.ctx, string.format('%s: %s the %s%s, then %s.', my_name(), ar.walk and 'walking to' or 'walk to', dev_name(ar.o),
            d and string.format(' (%dy)', math.floor(d + 0.5)) or '', tostring(ar.label))
    end
    local g = N.goal
    if g and not N.seek then
        return 'g:' .. tostring(g.code), g.ctx, string.format('%s: on the way to %s (now in %s, %ds).', my_name(), tostring(g.label), zname(zone_id()),
            math.floor(now - (g.t or now)))
    end
    return nil
end
windower.register_event('prerender', function()
    local U = N.UPD
    local now = os.clock()
    if now < (U.chk or 0) then return end
    U.chk = now + 0.5
    local every = tonumber(opt('update_every')) or 5
    if every <= 0 then return end
    local ok, key, ctx, text = pcall(N.upd_status, now)
    if not ok or not key then U.key = nil; return end
    if key ~= U.key then U.key, U.next = key, now + every; return end   -- new task: its own start line was just sent
    if now >= U.next and text then
        U.next = now + every
        tell_ctx(ctx, text)
    end
end)

-- ===========================================================================
-- v6.30: FOLLOW MIRROR (Mark, 12-18: "//aa follow, where it will follow the
-- commands of the person they are following as well. If the person being
-- followed clicks on an object, the follower will also click on that object
-- and choose the same options the leader choose ... if the leader is going
-- through a door, through a teleport, etc.. the followers will choose the
-- same options as well and stay with the leader").
-- Leader side: every NPC / object you click by hand (0x01A talk) and the menu
-- answers you give it (0x05B, and 0x05C same-zone moves) go to the party as
-- one hidden line "aa~f u <index> <name> <steps>" (long ones in "aa~f p"
-- parts first) once the menu is done (or 2.5s after a click with no menu --
-- a door). Follower side (aa_party.lua: only from the player you aa follow):
-- walk to that NPC if it is farther than 5y, click it, answer its menu with
-- the same steps (the menu is not drawn), like a recorded route's ???.
-- nav.follow_mirror = false turns both sides off.
-- ===========================================================================
N.FM = {cur = nil, parts = {}, q = {}, busy = false}
function N.fm_on() return opt('follow_mirror') ~= false end
function N.fm_flush(cur)
    local F = N.FM
    if F.cur ~= cur then return end
    F.cur = nil
    if cur.shop or not N.fm_on() or not aa_party_say then return end   -- a shop window: not mirrored
    local pty = windower.ffxi.get_party() or {}
    local others = false
    for i = 1, 5 do
        local m = pty['p' .. i]
        if type(m) == 'table' and m.mob and (m.mob.id or 0) < 0x1000000 then others = true end
        if type(m) == 'table' and not m.mob and m.name then others = true end   -- out of range: a player
    end
    if not others then return end
    local sq = {}
    for _, st in ipairs(cur.seq) do
        if st.c then sq[#sq + 1] = string.format('c:%.3f,%.3f,%.3f,%d,%d', st.x, st.y, st.z, st.unk, st.rot)
        else sq[#sq + 1] = string.format('%d,%d,%d,%d', st.menu, st.opt, st.unk, st.auto and 1 or 0) end
    end
    local seq = (#sq > 0) and table.concat(sq, ';') or '-'
    local head = string.format('aa~f u %d %s ', cur.idx, (cur.name:gsub('%s', '_')))
    if #head + #seq <= 110 then
        aa_party_say(head .. seq)
    else
        local chunk = ''
        for _, t in ipairs(sq) do
            if #chunk + #t + 1 > 96 then aa_party_say('aa~f p ' .. chunk); chunk = '' end
            chunk = (chunk == '') and t or (chunk .. ';' .. t)
        end
        if chunk ~= '' then aa_party_say('aa~f p ' .. chunk) end
        aa_party_say(head .. '*')
    end
    dbg(string.format('follow mirror: sent %s (%d steps)', cur.name, #cur.seq))
end
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if injected or (id ~= 0x01A and id ~= 0x05B and id ~= 0x05C) then return end
    if not N.fm_on() then return end
    local F = N.FM
    local p = packets.parse('outgoing', data)
    if id == 0x01A then
        if p['Category'] ~= 0 then return end
        local mob = p['Target Index'] and windower.ffxi.get_mob_by_index(p['Target Index'])
        if not (mob and type(mob.name) == 'string' and mob.name ~= '') then return end
        if mob.spawn_type == 13 or (mob.id or 0) < 0x1000000 then return end   -- a player
        if F.cur then N.fm_flush(F.cur) end
        local cur = {idx = mob.index, name = mob.name, seq = {}, t = os.clock()}
        F.cur = cur
        coroutine.schedule(function() if F.cur == cur and #cur.seq == 0 then N.fm_flush(cur) end end, 2.5)
        coroutine.schedule(function() if F.cur == cur then N.fm_flush(cur) end end, 30)
    elseif id == 0x05C then
        local cur = F.cur
        if not (cur and p['Target Index'] == cur.idx) then return end
        cur.seq[#cur.seq + 1] = {c = true, x = p['X'] or 0, y = p['Y'] or 0, z = p['Z'] or 0, unk = p['_unknown1'] or 0, rot = p['Rotation'] or 0}
    else
        local cur = F.cur
        if not (cur and p['Target Index'] == cur.idx) then return end
        cur.seq[#cur.seq + 1] = {menu = p['Menu ID'] or 0, opt = p['Option Index'] or 0, unk = p['_unknown1'] or 0,
                                 auto = p['Automated Message'] and true or false}
        if not p['Automated Message'] then
            coroutine.schedule(function() if F.cur == cur then N.fm_flush(cur) end end, 0.3)
        end
    end
end)
windower.register_event('incoming chunk', function(id)
    if id == 0x03C and N.FM.cur then N.FM.cur.shop = true end   -- shop item list: it's a shop
end)
-- follower: a line from the player I follow (aa_party.lua checks that)
function aa_follow_mirror(sender, text)
    if not N.fm_on() then return end
    local F = N.FM
    local part = text:match('^aa~f p (.+)$')
    if part then
        F.parts[sender] = F.parts[sender] or {}
        table.insert(F.parts[sender], part)
        return
    end
    local idx, name, seq = text:match('^aa~f u (%d+) (%S+) (%S+)$')
    if not idx then return end
    if seq == '*' then seq = table.concat(F.parts[sender] or {}, ';') end
    F.parts[sender] = nil
    if seq == '-' then seq = '' end
    F.q[#F.q + 1] = {idx = tonumber(idx), name = (name:gsub('_', ' ')), seq = seq, from = sender, t = os.clock()}
    if not F.busy then
        F.busy = true
        coroutine.schedule(function()
            while #F.q > 0 do
                local u = table.remove(F.q, 1)
                if os.clock() - u.t < 60 then N.fm_use(u) end
            end
            F.busy = false
            AA_FOLLOW_BUSY = nil
        end, 0.8)
    end
end
function N.fm_use(u)
    local function say1(t) windower.add_to_chat(207, '[AA] follow: ' .. t) end
    local mob = windower.ffxi.get_mob_by_index(u.idx)
    if not (mob and mob.name == u.name) then
        mob = nil
        local bd = nil
        for i, nm in pairs(windower.ffxi.get_mob_list() or {}) do
            if nm == u.name then
                local m2 = windower.ffxi.get_mob_by_index(i)
                if m2 and (m2.id or 0) > 0 and m2.distance and (not bd or m2.distance < bd) then mob, bd = m2, m2.distance end
            end
        end
    end
    if not mob then return say1(u.from .. ' used ' .. u.name .. ' -- not here for me.') end
    AA_FOLLOW_BUSY = os.clock()   -- aa_party.lua: follow movement waits
    -- walk to it (up to 15s)
    local t0 = os.clock()
    while os.clock() - t0 < 15 do
        local m = windower.ffxi.get_mob_by_index(mob.index)
        local me_m = windower.ffxi.get_mob_by_target('me')
        if not (m and me_m and tonumber(me_m.x)) then break end
        local d = math.sqrt(m.distance or 0)
        if d <= 4.5 then break end
        windower.ffxi.run(m.x - me_m.x, m.y - me_m.y)
        AA_FOLLOW_BUSY = os.clock()
        coroutine.sleep(0.2)
    end
    windower.ffxi.run(false)
    local steps = {}
    for tok in tostring(u.seq or ''):gmatch('[^;]+') do
        local cx, cy, cz, cu, cr = tok:match('^c:(%-?[%d%.]+),(%-?[%d%.]+),(%-?[%d%.]+),(%-?%d+),(%-?%d+)$')
        local mn, op, uk, au = tok:match('^(%d+),(%d+),(%d+),(%d)$')
        if cx then steps[#steps + 1] = {c = true, x = tonumber(cx), y = tonumber(cy), z = tonumber(cz), unk = tonumber(cu), rot = tonumber(cr)}
        elseif mn then steps[#steps + 1] = {menu = tonumber(mn), opt = tonumber(op), unk = tonumber(uk), auto = au == '1'} end
    end
    say1(string.format('%s used %s -- doing the same%s.', u.from, mob.name, #steps > 0 and (' (' .. #steps .. ' menu steps)') or ''))
    local w = {npc = mob.id, steps = steps, t = os.clock()}
    N.RT.wait_menu = w   -- the route ??? handler catches its menu (and hides it when there are steps)
    for try = 1, 2 do
        if w.got then break end
        set_target(mob.index)
        coroutine.sleep(0.2)
        packets.inject(packets.new('outgoing', 0x01A, {
            ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
        AA_FOLLOW_BUSY = os.clock()
        local t1 = os.clock()
        while os.clock() - t1 < 2.5 and not w.got do coroutine.sleep(0.1) end
        if w.got or #steps == 0 then break end
    end
    N.RT.wait_menu = nil
    if w.got and #steps > 0 then
        for i, st in ipairs(steps) do
            coroutine.sleep(i == 1 and 0.3 or 0.6)
            AA_FOLLOW_BUSY = os.clock()
            if st.c then
                local pk = packets.new('outgoing', 0x05C)
                pk['Target ID'] = w.got.npc
                pk['Target Index'] = w.got.idx
                pk['Zone'] = zone_id()
                pk['Menu ID'] = w.got.menu
                pk['X'], pk['Y'], pk['Z'] = st.x, st.y, st.z
                pk['_unknown1'] = st.unk or 0
                pk['Rotation'] = st.rot or 0
                N.RT.ack = nil
                packets.inject(pk)
                local t2 = os.clock()
                while os.clock() - t2 < 2 and not N.RT.ack do coroutine.sleep(0.1) end
            else
                local pk = packets.new('outgoing', 0x05B)
                pk['Target'] = w.got.npc
                pk['Option Index'] = st.opt
                pk['_unknown1'] = st.unk or 0
                pk['Target Index'] = w.got.idx
                pk['Automated Message'] = st.auto and true or false
                pk['_unknown2'] = 0
                pk['Zone'] = zone_id()
                pk['Menu ID'] = w.got.menu
                packets.inject(pk)
            end
        end
        dbg(string.format('follow mirror: %s menu %s, %d steps sent', mob.name, tostring(w.got.menu), #steps))
    elseif #steps > 0 then
        say1(mob.name .. ' did not open its menu for me -- do it by hand.')
    end
    coroutine.sleep(2)
    AA_FOLLOW_BUSY = nil
end

-- ===========================================================================
-- v6.44: AA FARM BEADS -- Domain Invasion dragons, one zone after another
-- (Mark, 12-22: "I need to build a loop with proper gear and trusts in AA
-- where scrache will fight the domain dragons to get max amout of escha beast
-- possible. The script needs to go to each of the zones one at a time to see
-- which one has the dragon. Once the dragon is found, needs to call the
-- appropriate trusts, send a command to gearswap to load the best gear ...
-- and then attack the dragon. kill it. Then navigate to the next zone and do
-- the same for that dragon ... Command may be //aa farm beads").
--   * Which zone: Apururu's Unity lines say it ("... in Escha - Zi'Tah says that
--     Azi Dahaka could appear around H-8 anytime in the next 10 minutes",
--     "... appeared in advance of ...", "... he's appeared in ...", "... is no
--     more"). Without a line yet, AA goes zone to zone in the game's order
--     (Escha - Zi'Tah > Escha - Ru'Aun > Reisenjima) and looks for the dragon.
--   * In the zone: Elvorseal from Affi / Dremi / Shiftrix (you pick in the
--     menu the first time; AA keeps it: nav_learned "elvo:<zone>", shipped),
--     then the recorded route to the dragon's spot (aa nav rec di_zitah /
--     di_ruaun / di_reisen), then gear (farm.gear[job], RDM: Naegling),
--     Domain Invasion mode on (the 'dragons' Trusts, only the dragons and
--     their adds are pulled), extra enfeebles for the evaluation (RDM: Slow
--     II, Paralyze II, Frazzle III, Addle II when known), and aa pull.
--   * "... is no more": the beads are counted (You obtain N escha beads),
--     the fight stops and AA heads for the next dragon.
--   aa farm beads | aa farm stop | aa farm (status)
-- ===========================================================================
N.FB = {on = false}
N.FB_HEARD = {}   -- v6.56: [zone] = {stage, wall}: Apururu's last line about it
N.FB_ZONES = {288, 289, 291}   -- the game's order
N.FB_BOSS = {[288] = 'Azi Dahaka', [289] = 'Naga Raja', [291] = 'Quetzalcoatl'}
N.FB_NPC = {[288] = 'Affi', [289] = 'Dremi', [291] = 'Shiftrix'}
N.FB_ROUTE = {[288] = 'di_zitah', [289] = 'di_ruaun', [291] = 'di_reisen'}
N.FB_GEAR = {RDM = {'gs equip sets.Weapons.Naegling'}}
N.FB_MAGIC = {RDM = {
    {name = 'Slow II', target = '<t>', type = 'debuff', min_time = 180, uses_per_mob = 3, max_dist = 21},
    {name = 'Paralyze II', target = '<t>', type = 'debuff', min_time = 120, uses_per_mob = 3, max_dist = 21},
    {name = 'Frazzle III', target = '<t>', type = 'debuff', min_time = 300, uses_per_mob = 3, max_dist = 21},
    {name = 'Addle II', target = '<t>', type = 'debuff', min_time = 300, uses_per_mob = 3, max_dist = 21},
}}
function N.fb_cfg(k, def)
    local c = AA_CFG and AA_CFG.farm
    local v = nil
    if type(c) == 'table' then v = c[k] end   -- v6.62: a setting of false counts (was read as "not set")
    if v == nil then return def end
    return v
end
function N.fb_zone_of(name)
    if not name then return nil end
    return ZID[tostring(name):lower()]
end
function N.fb_say(text)
    local F = N.FB
    if F.reply then F.reply(my_name() .. ': ' .. text) else say(text) end
end
function N.fb_has_buff(id)
    local p = windower.ffxi.get_player()
    for _, b in ipairs((p and p.buffs) or {}) do if b == id then return true end end
    return false
end
-- v6.44: the trade section's helpers (their locals end with that section)
local function find_npc(names) return AA_TRADE.find_npc(names) end
local function get_there(names, reply) return AA_TRADE.get_there(names, reply) end
local function in_event() return AA_TRADE.in_event() end
-- the dragon (or its adds) loaded near you
-- v6.65: one look at the DI mobs, shared for 0.5 s: only the names are listed and
-- only the dragon / its adds are read (get_mob_array built a table for every
-- mob, NPC and player around, four times a second)
function N.fb_mobs(z)
    local boss = N.FB_BOSS[z]
    if not boss then return {} end
    local S, now = N.FB_SCAN, os.clock()
    if S and S.z == z and now - S.t < 0.5 and now >= S.t then return S.list end
    local list, adds = {}, boss .. "'s"
    for i, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if name == boss or (type(name) == 'string' and name:sub(1, #adds) == adds) then
            local m = windower.ffxi.get_mob_by_index(i)
            if m and m.name then list[#list + 1] = m end
        end
    end
    N.FB_SCAN = {z = z, t = now, list = list}
    return list
end
function N.fb_boss_here(z)
    for _, m in ipairs(N.fb_mobs(z)) do
        if (m.hpp or 0) > 0 and m.valid_target ~= false then return m end
    end
    return nil
end
-- Apururu's Unity lines
windower.register_event('incoming text', function(original)
    if type(original) ~= 'string' or not original:find('Apururu', 1, true) then return end
    local t = original:gsub('[%c\127-\255]', ' '):gsub('%s+', ' ')
    local F = N.FB
    local now = os.clock()
    local z, boss, stage
    local wz, wb = t:match('members%-wembers in (.-) says that (.-) could appear')
    if wz then z, boss, stage = N.fb_zone_of(wz), wb, 'warn' end
    local ab, az = t:match('in advance of (.-)! Please, hurry%-wurry to %S+ in (.-) immediately')
    if ab then z, boss, stage = N.fb_zone_of(az), ab, 'adds' end
    local bb, bz = t:match('Have you heard of (.-)%? Well they say he.s appeared in (.-) %(')
    if bb then z, boss, stage = N.fb_zone_of(bz), bb, 'boss' end
    local db, dz = t:match('naughty%-waughty (.-) in (.-) is no more')
    if db then z, boss, stage = N.fb_zone_of(dz), db, 'dead' end
    if not (z and stage) then return end
    N.FB_HEARD[z] = {stage = stage, wall = os.time()}   -- v6.56
    F.seen = {zone = z, boss = boss, stage = stage, t = now}
    if stage == 'dead' then
        N.fb_killed(z, 'Apururu')   -- v6.64
    else
        N.fb_set_active(z)          -- v6.64
        if F.target and F.target.zone == z then F.next_ask = nil end   -- ask now
        local cur = F.target
        if cur and cur.zone == z and not cur.dead then
            cur.stage, cur.t = stage, now
        elseif not cur or cur.dead or not F.prepped then
            F.target = {zone = z, boss = boss, t = now, stage = stage}
        end
    end
    if F.on then dbg(string.format('farm: %s -- %s in %s (%s)', stage, tostring(boss), zname(z), F.phase or '?')) end
end)
-- v6.64 (Mark, 12-22: "There should be a history / config that is tracking which
-- dragon was killed at which location last ... you can't always wait for UNITY
-- chat because many times we are NOT in unity chats because they are full"): the
-- kill is seen without Apururu too: "<name> defeats <dragon>." and your "Overall
-- evaluation: N" (once, when the dragon dies), in its zone.
windower.register_event('incoming text', function(original)
    if type(original) ~= 'string' then return end
    local boss = N.FB_BOSS[zone_id()]
    if not boss then return end
    if original:find('Overall evaluation: %d') then
        N.fb_killed(zone_id(), 'evaluation')
    elseif original:find(' defeats ' .. boss .. '.', 1, true) and not original:find('[:%(%)]') then
        N.fb_killed(zone_id(), 'defeated')
    end
end)
-- beads
windower.register_event('incoming text', function(original)
    local F = N.FB
    if not F.on or type(original) ~= 'string' then return end
    local n = original:match('You obtain (%d+) escha beads')
    if n then
        n = tonumber(n)
        F.beads, F.kills = (F.beads or 0) + n, (F.kills or 0) + 1
        N.fb_hist_beads(n)   -- v6.64
        local hrs = math.max((os.clock() - (F.t0 or os.clock())) / 3600, 1 / 60)
        coroutine.schedule(function()
            N.fb_say(string.format('+%d escha beads -- %d from %d dragon%s (%.0f/h).', n, F.beads, F.kills,
                F.kills == 1 and '' or 's', F.beads / hrs))
        end, 0.5)
    end
    local ev = original:match('Overall evaluation: (%d+)')
    if ev then F.last_eval = tonumber(ev) end
end)
-- the Elvorseal NPC's menu: answered with what you picked, or watched while you pick
-- v6.61 (Mark, 12-22: "fix the logic so we get Elvorseal from DI NPC, then
-- teleport to DI area from that NPC"): the teleport to the DI is a packet of its
-- own (0x05C, a same-zone move with the landing spot) between the menu answers.
-- AA kept only the answers (0x05B), so its replay got the Elvorseal and left you
-- standing at the NPC. Both are kept now, in order: "menu,opt,unk,auto" and
-- "c:x,y,z,unk,rot" (the same form as the follow mirror's).
function N.fb_seq_str(seq)
    local t = {}
    for _, st in ipairs(seq or {}) do
        if st.c then
            t[#t + 1] = string.format('c:%.3f,%.3f,%.3f,%d,%d', st.x, st.y, st.z, st.unk or 0, st.rot or 0)
        else
            t[#t + 1] = string.format('%d,%d,%d,%d', st.menu or 0, st.opt or 0, st.unk or 0, st.auto and 1 or 0)
        end
    end
    return table.concat(t, ';')
end
-- the steps, and the teleport step among them (nil: an answer kept before v6.61, no teleport in it)
function N.fb_seq_parse(str)
    local steps, move = {}, nil
    for tok in tostring(str or ''):gmatch('[^;]+') do
        local cx, cy, cz, cu, cr = tok:match('^c:(%-?[%d%.]+),(%-?[%d%.]+),(%-?[%d%.]+),(%-?%d+),(%-?%d+)$')
        local mn, op, uk, au = tok:match('^(%d+),(%d+),(%d+),(%d)$')
        if cx then
            move = {c = true, x = tonumber(cx), y = tonumber(cy), z = tonumber(cz), unk = tonumber(cu), rot = tonumber(cr)}
            steps[#steps + 1] = move
        elseif mn then
            steps[#steps + 1] = {menu = tonumber(mn), opt = tonumber(op), unk = tonumber(uk), auto = au == '1'}
        end
    end
    return steps, move
end
-- what AA remembers for the zone's NPC: 'elvo:' = Elvorseal + teleport,
-- 'elvotp:' = only the teleport (you have the Elvorseal: his menu is another one)
function N.fb_elvo_known(key)
    local L = N.learned and N.learned[key]
    if type(L) ~= 'table' or type(L.seq) ~= 'string' then return nil end
    local steps, move = N.fb_seq_parse(L.seq)
    if not move then return nil end
    return {menu = L.menu, steps = steps, move = move}
end
function N.fb_elvo_send(c)
    for i, st in ipairs(c.L.steps) do
        -- v6.64: no Elvorseal after the answer that asks for it (10), or before the
        -- teleport: not on offer yet -- out of the menu, asked again later
        local prev = c.L.steps[i - 1]
        if (st.c or (prev and prev.opt == 10)) and not wait_for(function() return N.fb_has_buff(603) end, 5) then
            c.notready = true
            release_menu(c)
            c.sent = os.clock()
            return
        end
        if st.c then
            local pk = packets.new('outgoing', 0x05C)
            pk['Target ID'] = c.npc_id
            pk['Target Index'] = c.npc_index
            pk['Zone'] = zone_id()
            pk['Menu ID'] = c.menu
            pk['X'], pk['Y'], pk['Z'] = st.x, st.y, st.z
            pk['_unknown1'] = st.unk or 0
            pk['Rotation'] = st.rot or 0
            N.RT.ack = nil
            packets.inject(pk)
            wait_for(function() return N.RT.ack end, 2)
            dbg(string.format('farm: teleport to %.1f, %.1f, %.1f sent (%s)', st.x, st.y, st.z, N.RT.ack and 'answered' or 'no answer'))
        else
            local pk = packets.new('outgoing', 0x05B)
            pk['Target'] = c.npc_id
            pk['Option Index'] = st.opt
            pk['_unknown1'] = st.unk or 0
            pk['Target Index'] = c.npc_index
            pk['Automated Message'] = st.auto and true or false
            pk['_unknown2'] = 0
            pk['Zone'] = zone_id()
            pk['Menu ID'] = c.menu
            packets.inject(pk)
        end
        coroutine.sleep(i < #c.L.steps and 0.6 or 0.2)
    end
    c.sent = os.clock()
end
windower.register_event('incoming chunk', function(id, data, modified, injected)
    if injected or (id ~= 0x032 and id ~= 0x034) then return end
    local c = N.FB.elvo
    if not c or (c.menu and c.L) then return end
    local p = packets.parse('incoming', data)
    if p['NPC'] ~= c.npc_id then return end
    c.menu = p['Menu ID']
    c.seq = {}   -- you pick: the last time you talked to him counts
    -- v6.64: what he sends with the menu (to tell "on offer" from "not yet" later)
    if #data >= 0x30 then dbg('farm: menu ' .. tostring(c.menu) .. ' data ' .. (data:sub(9, 0x30):gsub('.', function(ch) return string.format('%02x', ch:byte()) end))) end
    if c.L and c.L.menu ~= c.menu and not c.told then   -- asking every so often: another menu = not on offer yet
        dbg(string.format('farm: menu %s, not the remembered %s -- not on offer yet', tostring(c.menu), tostring(c.L.menu)))
        c.notready = true
        coroutine.schedule(function() release_menu(c); c.sent = os.clock() end, 0.5)
        return true
    end
    if c.L and c.L.menu ~= c.menu then
        dbg(string.format('farm: menu %s, not the remembered %s -- you pick', tostring(c.menu), tostring(c.L.menu)))
        c.L, c.other = nil, true   -- drawn: yours to answer
    end
    if c.L then
        coroutine.schedule(function() N.fb_elvo_send(c) end, 0.5)
        return true   -- answered by AA: not drawn
    end
end)
windower.register_event('outgoing chunk', function(id, data, modified, injected)
    if (id ~= 0x05B and id ~= 0x05C) or injected then return end
    local c = N.FB.elvo
    if not (c and c.menu and not c.L) then return end
    local p = packets.parse('outgoing', data)
    if p['Target Index'] ~= c.npc_index then return end
    if id == 0x05C then
        c.seq[#c.seq + 1] = {c = true, x = p['X'] or 0, y = p['Y'] or 0, z = p['Z'] or 0, unk = p['_unknown1'] or 0, rot = p['Rotation'] or 0}
        c.moved = true
    else
        c.seq[#c.seq + 1] = {menu = p['Menu ID'] or 0, opt = p['Option Index'] or 0, unk = p['_unknown1'] or 0, auto = p['Automated Message'] and true or false}
    end
    dbg('farm: menu step ' .. N.fb_seq_str({c.seq[#c.seq]}))
end)
-- v6.61: are you at the DI, or still by the Elvorseal NPC? The Elvorseal alone
-- doesn't say (AA took it for "teleported" and ran the di_ route from Dremi).
-- Nearer to the landing spot / the di_ route than to the NPC = at the DI; with
-- neither known, over 100y from the NPC; the dragon / an add within 50y = there.
N.FB_NPC_AT = {[288] = {x = -357, y = -170}, [289] = {x = -10, y = -460}, [291] = {x = -502, y = -486}}
function N.fb_at_di(z)
    local m = N.rt_here()
    local n = N.FB_NPC_AT[z]
    if not (m and n and zone_id() == z) then return false end
    local function far(q) return math.sqrt((m.x - q.x) ^ 2 + (m.y - q.y) ^ 2) end
    local b = N.fb_boss_here(z)
    if b and b.x and far(b) <= 50 then return true end
    local spots = {}
    for _, k in ipairs({'elvo:', 'elvotp:'}) do
        local L = N.fb_elvo_known(k .. z)
        if L then spots[#spots + 1] = L.move end
    end
    local r = N.rt_get((N.fb_cfg('routes', {})[z]) or N.FB_ROUTE[z])
    for _, leg in ipairs((r and r.legs) or {}) do
        if leg.zone == z then for _, q in ipairs(N.rt_pts(leg.pts) or {}) do spots[#spots + 1] = q end end
    end
    if #spots == 0 then return far(n) > 100 end
    for _, q in ipairs(spots) do if far(q) < far(n) then return true end end
    return false
end
-- v6.56 (Mark, 12-22: "if you go to the next DI NPC right away after killing
-- previous dragon, the option won't be there yet for the Elvorseal... so there
-- needs to be a wait"): the Elvorseal is asked for once Apururu has said the
-- next one is coming here ("... could appear around ...", or later lines);
-- without that line, not before farm.elvo_wait (180 s) after the last kill
-- (her "could appear" line comes 10 s - 2.5 min after a kill).
-- v6.63 (Mark, 12-22: "the wait for the Elvorseal at Reisen is the longest.
-- Please wait by NPC till the elvorseal is ready"): that time per zone, from 945
-- kills in the chat logs: the line comes 0:00 - 2:41 after the last kill for
-- Zi'Tah / Ru'Aun, 2:38 - 5:19 for Reisenjima. farm.elvo_wait = seconds for
-- every zone, or {[291] = 360, ...}.
N.FB_ELVO_WAIT = {[288] = 200, [289] = 200, [291] = 360}
function N.fb_elvo_wait(z)
    local w = N.fb_cfg('elvo_wait')
    if type(w) == 'table' then w = w[z] end
    return tonumber(w) or N.FB_ELVO_WAIT[z] or 360
end
function N.fb_elvo_open(z)
    if not N.FB.last_dead then N.fb_guess() end   -- after a reload: the saved last kill
    if N.fb_boss_here(z) or N.fb_active(z) then return true end   -- its mobs are up / it was open before a reload
    local h = N.FB_HEARD[z]
    local now = os.time()
    if h and h.stage ~= 'dead' and now - h.wall < 1500 then return true end
    if h and h.stage == 'dead' and now - h.wall < 600 then return false end   -- just killed here
    local ld = N.FB.last_dead
    if ld and ld.wall and now - ld.wall < N.fb_elvo_wait(z) then return false end
    return true
end
-- v6.58 (Mark: "See if we are in the spot for the DI, or if we still need to talk
-- to escha NPC"): in the zone, no Elvorseal, its NPC not near -- walk to it
-- (aa nav knows where Affi / Dremi / Shiftrix stand)
function N.fb_walk_npc(z)
    local name = N.FB_NPC[z]
    if not name then return false end
    local o, label = best_for(name)
    if not o or o.kind == 'none' then
        N.fb_say('no way to ' .. name .. ' known here -- walk to ' .. name .. ' for the Elvorseal.')
        return false
    end
    N.fb_say((N.fb_has_buff(603) and 'Elvorseal on, but not at the Domain Invasion -- walking to ' or 'no Elvorseal yet -- walking to ') .. name .. '.')
    run_option(o, N.FB.ctx, label, code_for(name))
    local t0 = os.clock()
    while N.FB.on and os.clock() - t0 < 240 and not N.fb_moved(z) and not AA_NAV_REC do
        coroutine.sleep(1)
        local mob, d = find_npc({name})
        if mob and d and d <= 40 then return true end
        if os.clock() - t0 > 10 and not (N.cur or N.pending or N.armed or N.goal or N.seek or N.RT.run) then break end
    end
    local mob = find_npc({name})
    return mob ~= nil
end
function N.fb_elvo_ok(key)
    local b = N.FB.elvo_bad and N.FB.elvo_bad[key]
    return not b or b < 3
end
-- Elvorseal and the teleport from the zone's NPC. v6.61: true only when you
-- have the Elvorseal AND stand at the DI; 'again' = something changed (you got
-- it without the teleport, or gave it back): the loop asks him again at once.
function N.fb_elvorseal(z)
    local name = N.FB_NPC[z]
    if not name then return false end
    local function done() return N.fb_has_buff(603) and N.fb_at_di(z) end
    if done() then return true end
    local mob, why = get_there({name}, function(t) N.fb_say(t) end)
    if not mob then N.fb_say('Elvorseal: ' .. tostring(why)); return false end
    local had = N.fb_has_buff(603)
    local key = (had and 'elvotp:' or 'elvo:') .. z
    -- v6.67: a remembered pick that failed is tried again; only after 3 in a row it
    -- is yours to click, and when nobody does (asleep) AA goes back to its own
    local L = N.fb_elvo_ok(key) and N.fb_elvo_known(key) or nil
    local c = {npc_id = mob.id, npc_index = mob.index, seq = {}, L = L, told = had or N.fb_told(z)}
    N.FB.elvo = c
    if not L then
        if had then
            N.fb_say(string.format('you have the Elvorseal but are still at %s: pick the teleport in his menu (or give it back, then take a new one with the teleport) -- AA remembers it.', name))
        else
            N.fb_say(string.format('talk to %s: take the Elvorseal AND say yes to his teleport -- AA remembers both for next time.', name))
        end
    end
    poke(mob)
    wait_for(function() return c.menu ~= nil end, 4)
    if L and c.menu and not c.other then
        wait_for(function() return c.sent ~= nil end, 20)
        if not c.notready then wait_for(function() return done() and not in_event() end, 8) end
    else
        if L and not c.menu then c.L = nil end   -- no answer from him: whatever opens next is yours
        local t1 = os.clock()
        local out = nil   -- since when his menu is closed
        while N.FB.on and os.clock() - t1 < 120 and not N.fb_moved(z) do
            if in_event() then out = nil else out = out or os.clock() end
            if out and done() then break end
            if c.menu and out and os.clock() - out > 6 then break end   -- menu closed, no teleport
            coroutine.sleep(0.3)
        end
    end
    N.FB.elvo = nil
    coroutine.sleep(0.5)
    if c.notready then wait_for(function() return not in_event() end, 2.5) end   -- v6.68: closes a moment later
    if in_event() and not done() then   -- v6.67: his menu is still open (nobody clicked / it didn't end)
        dbg('farm: menu still open -- closing it')
        release_menu({menu = c.menu, npc_id = c.npc_id, npc_index = c.npc_index})
        coroutine.sleep(1.5)
    end
    if c.notready then return 'notready' end   -- v6.64
    if done() then
        if not c.L and c.moved and c.menu then
            local last = c.seq[#c.seq]
            N.learned[key] = {menu = c.menu, opt = last.opt or 0, unk = last.c and 0 or last.unk, seq = N.fb_seq_str(c.seq)}
            if N.FB.elvo_bad then N.FB.elvo_bad[key] = nil end
            pcall(save_learned)
            N.fb_say(name .. (had and "'s teleport remembered" or "'s Elvorseal and teleport remembered") .. ' -- AA picks it by itself from now on.')
        elseif not c.L and c.menu then
            dbg('farm: at the DI, but no teleport packet seen -- not remembered: ' .. N.fb_seq_str(c.seq))
        end
        return true
    end
    if not N.FB.on then return false end
    if c.L and c.menu then
        N.FB.elvo_bad = N.FB.elvo_bad or {}
        N.FB.elvo_bad[key] = (N.FB.elvo_bad[key] or 0) + 1
        dbg(string.format('farm: remembered %s answers did not get you to the DI (%d in a row)', key, N.FB.elvo_bad[key]))
        coroutine.sleep(5)
        return 'again'
    end
    if N.FB.elvo_bad then N.FB.elvo_bad[key] = nil end   -- your turn passed: AA's own pick again
    if N.fb_has_buff(603) ~= had then return 'again' end
    return false
end
-- v6.45 (Mark, 12-22: "to exit a DI, use should use Warp Ring, but Bugzi can
-- use Warp. Then use HP to go to next DI"): out of a Domain Invasion zone by
-- Warp when your main job casts it, else the Warp Ring (else Warp from your
-- sub job), then a Home Point to the next zone when there is one.
-- v6.59 (Mark, 12-22: "RDM should not be using warp ring, they can use Warp
-- spell"): the Warp spell first whenever you can cast it -- main job (BLM) or
-- sub job (RDM/BLM: Warp is a BLM 17 spell) -- with the MP for it; the Warp
-- Ring only when you can't.
function N.fb_warp_out()
    if spell_ok('Warp') then return {kind = 'spell', name = 'Warp', home = true, to = N.home, time = 0} end
    if have_item('Warp Ring', RING_BAGS) and item_ready('Warp Ring') then
        return {kind = 'ring', name = 'Warp Ring', home = true, to = N.home, time = 0}
    end
    return nil
end
-- the way to zone z: a Home Point there first
function N.fb_way(z)
    local list = route(z) or {}
    local o = list[1]
    if z == 291 and N.fb_cfg('reisen_dim_ring', true) ~= false then
        -- v6.51: into Reisenjima only by the crag's Dimensional Portal (Dim. Ring first)
        o = nil
        for _, x in ipairs(list) do
            if not (x.kind == 'device' and x.map == 'homepoints') and x.kind ~= 'spell' and x.kind ~= 'item'
               and not (x.kind == 'ring' and x.name == 'Warp Ring') then o = x; break end
        end
        return o, zname(z)
    end
    for _, x in ipairs(list) do
        if x.kind == 'device' and x.map == 'homepoints' and not x.locked then o = x; break end
    end
    return o, zname(z)
end
-- v6.51 (Mark, 12-22: "that is the ONLY way we want to try to get to Reisen..
-- the Dim Ring"): Reisenjima = a Dim. Ring (Holla / Dem / Mea, whichever is
-- ready) to its crag, then the Dimensional Portal there. true = at a crag.
N.FB_DIM = {{'Dim. Ring (Holla)', 102}, {'Dim. Ring (Dem)', 108}, {'Dim. Ring (Mea)', 117}}
-- v6.52 (Mark, 12-22: "Dim Ring is read, but 'farm beads' doesn't think it is"):
-- a ring's own reuse timer (its extdata, read from the item) decides; AA's
-- note of the last try (N.used -- set when a use failed, even when it failed
-- because the ring never went on) only when the item can't be read.
-- true = ready; false, seconds left = not yet; nil = not carried.
function N.ring_ready(name)
    local it = aa_item_named and aa_item_named(name)
    if not it then return nil end
    if not N.extdata then
        local ok, ext = pcall(require, 'extdata')
        N.extdata = ok and ext or false
    end
    local seen, best_left = false, nil
    for _, bag in ipairs(RING_BAGS) do
        local items = windower.ffxi.get_items(bag)
        if type(items) == 'table' then
            for _, e in ipairs(items) do
                if type(e) == 'table' and e.id == it.id then
                    seen = true
                    local info = nil
                    if N.extdata then
                        local ok, d = pcall(N.extdata.decode, e)
                        info = ok and type(d) == 'table' and d or nil
                    end
                    if info and tonumber(info.next_use_time) then
                        local left = tonumber(info.next_use_time) - os.time()
                        if (tonumber(info.charges_remaining) or 1) > 0 and left <= 5 then
                            N.used[name] = nil   -- ready by its own timer: forget AA's note
                            return true
                        end
                        if not best_left or left < best_left then best_left = left end
                    elseif item_ready(name) then
                        return true
                    end
                end
            end
        end
    end
    if not seen then return nil end
    return false, best_left
end
function N.fb_dim_ring()
    local here = zone_id()
    for _, d in ipairs(N.FB_DIM) do if d[2] == here then return true end end
    local ring, dest
    local waits = {}
    for _, d in ipairs(N.FB_DIM) do
        local ok, left = N.ring_ready(d[1])
        if ok then ring, dest = d[1], d[2]; break end
        if ok == false then waits[#waits + 1] = d[1] .. (left and left > 0 and string.format(' %dm %02ds', math.floor(left / 60), left % 60) or ' (used?)') end
    end
    if not ring then
        N.fb_say('no Dim. Ring ready' .. (#waits > 0 and (' (' .. table.concat(waits, ', ') .. ')') or ' (none carried)') ..
            ' -- Reisenjima is only by Dim. Ring; trying again in a minute.')
        return false
    end
    N.fb_say(string.format('to Reisenjima: %s to %s, then the Dimensional Portal.', ring, zname(dest)))
    run_option({kind = 'ring', name = ring, to = dest, time = 0}, N.FB.ctx, zname(dest), nil)
    local t0 = os.clock()
    while N.FB.on and zone_id() == here and os.clock() - t0 < 90 and not N.fb_moved(291) and not AA_NAV_REC do coroutine.sleep(1) end
    if zone_id() == here then N.fb_say(ring .. ' did not take you out.'); return false end
    coroutine.sleep(4)
    return true
end
-- get to zone z
function N.fb_travel(z)
    if zone_id() == z then return true end
    local here = zone_id()
    if z == 291 and N.fb_cfg('reisen_dim_ring', true) ~= false then   -- v6.51: Dim. Ring only
        -- v6.58 (Mark: "if I start '//aa farm beads reisen' and we are already in
        -- reisen, don't try to use the ring"): a zone-in may still be loading
        coroutine.sleep(3)
        if zone_id() == z then return true end
        if not N.fb_dim_ring() then coroutine.sleep(50); return false end
        here = zone_id()
    end
    if N.FB_BOSS[here] and z ~= 291 then
        local w = N.fb_warp_out()
        if not w then   -- v6.68: no Warp spell and the Warp Ring still recharging: wait for it
            local ok, left = N.ring_ready('Warp Ring')
            if ok == false and left and left > 0 and left <= 660 then
                N.fb_say(string.format('Warp Ring ready in %d:%02d -- waiting for it.', math.floor(left / 60), left % 60))
                local t0 = os.clock()
                while N.FB.on and not ok and os.clock() - t0 < left + 20 and not N.fb_moved(z) do
                    N.FB.beat = os.clock()
                    coroutine.sleep(3)
                    ok = N.ring_ready('Warp Ring')
                end
            end
            w = N.fb_warp_out()
        end
        if w then
            N.fb_say(string.format('leaving %s by %s, then a Home Point to %s.', zname(here), w.name, zname(z)))
            run_option(w, N.FB.ctx, 'your Home Point', nil)
            local t0 = os.clock()
            while N.FB.on and zone_id() == here and os.clock() - t0 < 60 and not N.fb_moved(z) do coroutine.sleep(1) end
            if zone_id() == here then
                N.fb_say(w.name .. ' did not take you out -- trying the other ways.')
            else
                coroutine.sleep(4)
            end
        end
    end
    if zone_id() == z then return true end
    local o, label = N.fb_way(z)
    if not o or o.kind == 'none' then N.fb_say('no way to ' .. zname(z) .. ' known from here.'); return false end
    N.fb_say('going to ' .. zname(z) .. ' for ' .. tostring(N.FB_BOSS[z]) .. '...')
    run_option(o, N.FB.ctx, label, '#z' .. z)
    local t0 = os.clock()
    while N.FB.on and os.clock() - t0 < 600 and not N.fb_moved(z) and not AA_NAV_REC do
        coroutine.sleep(2)
        if zone_id() == z and not (N.cur or N.pending or N.armed) then coroutine.sleep(3); return true end
        if not (N.cur or N.pending or N.armed or N.goal or N.seek) and zone_id() ~= z and os.clock() - t0 > 20 then
            -- the trip ended somewhere else (a step on the way): plan the rest
            local o2, l2 = N.fb_way(z)
            if not o2 or o2.kind == 'none' then break end
            run_option(o2, N.FB.ctx, l2, '#z' .. z)
            t0 = os.clock() - 20
        end
    end
    return zone_id() == z
end
-- to the dragon's spot by the recorded route (aa nav rec di_zitah ...)
function N.fb_to_spot(z)
    local rn = (N.fb_cfg('routes', {})[z]) or N.FB_ROUTE[z]
    local r = rn and N.rt_get(rn)
    if not r then
        if not N.FB.said_route then N.FB.said_route = {} end
        if not N.FB.said_route[z] then
            N.FB.said_route[z] = true
            N.fb_say(string.format('no route %s -- staying where the Elvorseal put you until the dragon / its adds show up (aa nav rec %s ... aa nav rec done to walk somewhere first).', tostring(rn), tostring(rn)))
        end
        return true
    end
    local last = r.legs[#r.legs]
    local pts = last and N.rt_pts(last.pts) or {}
    local fin = pts[#pts]
    local m = N.rt_here()
    if fin and m and last.zone == z and math.sqrt((m.x - fin.x) ^ 2 + (m.y - fin.y) ^ 2) <= 15 then return true end
    -- v6.61: never a long run to it -- the NPC's teleport puts you near the route
    if m then
        local near = nil
        for _, leg in ipairs(r.legs) do
            if leg.zone == z then
                for _, q in ipairs(N.rt_pts(leg.pts) or {}) do
                    local d = math.sqrt((m.x - q.x) ^ 2 + (m.y - q.y) ^ 2)
                    if not near or d < near then near = d end
                end
            end
        end
        if near and near > 100 then
            N.fb_say(string.format('route %s is %dy away -- not running there, staying here.', rn, math.floor(near + 0.5)))
            return true
        end
    end
    N.rt_begin(rn, N.FB.ctx)
    local t0 = os.clock()
    coroutine.sleep(1)
    while N.FB.on and N.RT.run and os.clock() - t0 < 600 do
        if N.fb_moved(z) or AA_NAV_REC then N.rt_stop(true); break end
        coroutine.sleep(1)
    end
    return true
end
-- gear, Domain Invasion mode (Trusts / mob list), extra enfeebles, pull
function N.fb_prep()
    local F = N.FB
    local p = windower.ffxi.get_player()
    local job = p and p.main_job or '?'
    local gear = N.fb_cfg('gear', {})[job] or N.FB_GEAR[job] or {}
    for _, c in ipairs(type(gear) == 'table' and gear or {gear}) do
        if type(c) == 'string' and c ~= '' then send(c); coroutine.sleep(0.5) end
    end
    if aa_di_set then aa_di_set(true) end
    -- v6.49: run in to the dragon (release default move_to_target = 'off'), back after
    if F.move_was == nil then F.move_was = move_to_target or 'off' end
    -- v6.57 (Mark, 12-22: "If you don't have a navigation to follow recorded be
    -- player, then when getting elvorseal an getting teleported to the DI
    -- location, DONT MOVE. Just stay there for DI mobs / NM. If you DO have nav
    -- recorded,, then you can follow it to get into position"): AA doesn't run
    -- anywhere until a Domain Invasion mob (the dragon or its adds) is up
    -- (fb_loop turns move_to_target on then)
    move_to_target = 'off'
    F.move_live = false
    -- v6.58 (Mark, 12-22: "Player should NOT be targetting other mobs outside the
    -- DI when farming beads"): only the dragon and its adds -- the v5.82 rule
    -- (a mob hitting you or a Trust passes the whitelist) is off while farming
    if F.wlh_was == nil then F.wlh_was = (WL_FIGHT_HITTERS ~= false) end
    WL_FIGHT_HITTERS = false
    -- v6.54 (Mark, 12-22: "scrache is saving TP.. shouldn't they be using it on
    -- WS?"): the group skillchain off while farming -- alone with Trusts it
    -- planned its own chains (held TP for a continue, kept TP on a mob under
    -- 10% HP); the job's ws_list WS goes at 1000 TP, every time.
    -- farm.gsc = true keeps the group skillchain on.
    if N.fb_cfg('gsc', false) ~= true and type(GSC) == 'table' then
        if F.gsc_was == nil then F.gsc_was = (GSC.on == nil) and 'auto' or GSC.on end
        GSC.on = false
        GSC.act_at = -10
    end
    -- extra enfeebles (evaluation: Enfeebling), only spells this character knows
    local cfg = aa_get_config and aa_get_config()
    local mg = cfg and cfg.magic
    -- v6.68 (the night of 12-22, 18 dragons): 88 Haste II and 53 Refresh III, most
    -- on Trusts in the middle of a 2 min fight, each ~9 s without a move or WS, and
    -- the enfeebles hardly got a turn. Party buffs now only for you (and players),
    -- Haste also for farm.haste_trusts (Koru-Moru hastes Lilisette and refreshes);
    -- they are cast while waiting for the dragon (AA_FARM_ON, autoattack.lua).
    AA_FARM_ON = true
    if type(mg) == 'table' and not F.names_was and N.fb_cfg('buff_trusts', false) ~= true then
        F.names_was = {}
        for _, e in ipairs(mg) do
            if type(e) == 'table' and (e.type == 'buff_party' or e.type == 'buff_party_mages') and e.only_names == nil then
                e.only_names = N.fb_buff_names(e.name)
                F.names_was[#F.names_was + 1] = e
            end
        end
    end
    if type(mg) == 'table' and not F.added then
        F.added = {}
        local known = windower.ffxi.get_spells() or {}
        local have = {}
        for _, e in ipairs(mg) do if type(e) == 'table' and e.name then have[e.name] = true end end
        local extra = N.fb_cfg('magic', {})[job] or N.FB_MAGIC[job] or {}
        for _, e in ipairs(extra) do
            local sp = res.spells:with('en', e.name)
            if sp and known[sp.id] and not have[e.name] then
                local copy = {}
                for k, v in pairs(e) do copy[k] = v end
                table.insert(mg, copy)
                F.added[#F.added + 1] = copy
            end
        end
    end
    -- v6.53 (Mark, 12-22: "scrache is running back and forth while fighting
    -- Sibilus... Should just go to the mob, kill it, then go to the next"):
    -- PULL without a home spot (aa pull roam) -- a plain aa pull saved this spot
    -- as home and ran back to it mid-fight and between the adds
    send('aa pull roam')
end
function N.fb_buff_names(spell)
    local names = {my_name()}
    local party = windower.ffxi.get_party() or {}
    for i = 1, 5 do
        local m = party['p' .. i]
        if m and m.name and m.mob and m.mob.is_npc == false then names[#names + 1] = m.name end   -- a player
    end
    if tostring(spell):find('^Haste') then
        for _, n in ipairs(N.fb_cfg('haste_trusts', {'Qultada'})) do names[#names + 1] = n end
    end
    return names
end
function N.fb_unprep()
    local F = N.FB
    AA_FARM_ON = nil   -- v6.68
    for _, e in ipairs(F.names_was or {}) do e.only_names = nil end
    F.names_was = nil
    if F.move_was ~= nil then move_to_target = F.move_was; F.move_was = nil end   -- v6.49
    if F.wlh_was ~= nil then WL_FIGHT_HITTERS = F.wlh_was; F.wlh_was = nil end   -- v6.58
    if F.gsc_was ~= nil and type(GSC) == 'table' then   -- v6.54
        if F.gsc_was == 'auto' then GSC.on = nil else GSC.on = F.gsc_was end
        GSC.act_at = -10
        F.gsc_was = nil
    end
    local cfg = aa_get_config and aa_get_config()
    local mg = cfg and cfg.magic
    if type(mg) == 'table' and F.added then
        for _, e in ipairs(F.added) do
            for i = #mg, 1, -1 do if mg[i] == e then table.remove(mg, i) end end
        end
    end
    F.added = nil
end
function N.fb_fight_off()
    if aa_running and aa_running() then N.stop_guard = os.clock(); send('aa stop') end
end
-- the next zone to try when no Apururu line says where
function N.fb_next_zone(after)
    for i, z in ipairs(N.FB_ZONES) do
        if z == after then return N.FB_ZONES[i % #N.FB_ZONES + 1] end
    end
    return N.FB_ZONES[1]
end
-- v6.49 (Mark, 12-22: "its not moving up to the mob and attacking (should attack
-- from shoulders)"): fighting a dragon, stand at its shoulder -- farm.shoulder_deg
-- (70) off its nose, on your side of it, as close as you are now (in reach) --
-- out of the breath in front and the tail behind. farm.shoulder = false: off.
function N.fb_reach(z)
    -- v6.68: Quetzalcoatl's size made AA stop 9.5y from him -- "out of range": on
    -- 12-22 08:16 not one hit on him, 203 beads. The game says out of range, or no
    -- melee round for 5 s: 2.5y closer, again until a round lands
    local F, p = N.FB, windower.ffxi.get_player()
    if not p or p.status ~= 1 then F.reach_id = nil; return end
    local t, me = windower.ffxi.get_mob_by_target('t'), N.rt_here()
    local boss = N.FB_BOSS[z]
    if not (t and me and t.x and boss and type(t.name) == 'string' and (t.hpp or 0) > 0 and t.name:sub(1, #boss) == boss) then return end
    local now = os.clock()
    if F.reach_id ~= t.id then F.reach_id, F.reach_t = t.id, now end
    local round = (melee_round and melee_round.id == t.id) and melee_round.time or 0
    local oor = oor_msg and oor_msg.id == t.id and oor_msg.time > round and now - oor_msg.time < 4
    if not oor and now - math.max(round, F.reach_t) < 5 then return end
    local d = math.sqrt((t.x - me.x) ^ 2 + (t.y - me.y) ^ 2)
    if d <= 2 or d > 25 then return end
    local want = math.max(1.5, d - 2.5)
    dbg(string.format('farm: %s %s at %.1fy -- closer (%.1fy)', t.name, oor and 'out of range' or 'not hit for 5s', d, want))
    local t0 = os.clock()
    while os.clock() - t0 < 1.5 do
        local m, b = N.rt_here(), windower.ffxi.get_mob_by_id(t.id)
        if not (m and b and b.x) then break end
        local dx, dy = b.x - m.x, b.y - m.y
        if math.sqrt(dx * dx + dy * dy) <= want then break end
        windower.ffxi.run(dx, dy)
        coroutine.sleep(0.1)
    end
    windower.ffxi.run(false)
    local m, b = N.rt_here(), windower.ffxi.get_mob_by_id(t.id)
    if m and b and b.x then windower.ffxi.turn(-math.atan2(b.y - m.y, b.x - m.x)) end
    F.reach_t = os.clock() - 3   -- 2 s for a swing, then the next step
end
-- v6.68: job abilities kept up while waiting for the dragon (farm.ready_ja[job])
N.FB_READY = {RDM = {'Composure'}}
function N.fb_ready(z)
    local F, p = N.FB, windower.ffxi.get_player()
    if not p or p.status ~= 0 or type(p.buffs) ~= 'table' or N.fb_mob_near(z, 40) then return end
    if F.ready_t and os.clock() - F.ready_t < 15 then return end
    local rec = windower.ffxi.get_ability_recasts() or {}
    for _, name in ipairs(N.fb_cfg('ready_ja', {})[p.main_job] or N.FB_READY[p.main_job] or {}) do
        local ja = res.job_abilities:with('en', name)
        if ja and ja.status and not N.fb_has_buff(ja.status) and rec[ja.recast_id] == 0 then
            F.ready_t = os.clock()
            send('input /ja "' .. name .. '" <me>')
            return
        end
    end
end
function N.fb_shoulder()
    if N.fb_cfg('shoulder', true) == false then return end
    local p = windower.ffxi.get_player()
    if not p or p.status ~= 1 then return end
    local t = windower.ffxi.get_mob_by_target('t')
    local me = windower.ffxi.get_mob_by_target('me')
    if not (t and me and t.x and me.x and t.hpp and t.hpp > 0) then return end
    local boss = N.FB_BOSS[zone_id()]
    if not boss or t.name ~= boss then return end   -- the dragon itself (adds: anywhere)
    local f = tonumber(t.facing)
    if not f then return end
    local fa = math.atan2(-math.sin(f), math.cos(f))   -- its nose, as an angle in x / y
    local ma = math.atan2(me.y - t.y, me.x - t.x)      -- where I stand, seen from it
    local function diff(a, b) local d = (a - b) % (2 * math.pi); if d > math.pi then d = d - 2 * math.pi end; return d end
    local off = diff(ma, fa)
    local want = math.rad(tonumber(N.fb_cfg('shoulder_deg', 70)) or 70)
    if math.abs(math.abs(off) - want) <= math.rad(25) then return end   -- at a shoulder already
    local side = (off >= 0) and 1 or -1
    local ga = fa + side * want
    local d = math.sqrt((me.x - t.x) ^ 2 + (me.y - t.y) ^ 2)
    local reach = (tonumber(t.model_size) or 3) + 2.5
    local r = math.max(2, math.min(d, reach))
    local gx, gy = t.x + r * math.cos(ga), t.y + r * math.sin(ga)
    dbg(string.format('farm: to %s\'s %s shoulder (%.0f deg off its nose -> %.0f)', t.name, side > 0 and 'left' or 'right',
        math.deg(math.abs(off)), math.deg(want)))
    local t0 = os.clock()
    while os.clock() - t0 < 3 do
        local m = windower.ffxi.get_mob_by_target('me')
        if not m or not m.x then break end
        local dx, dy = gx - m.x, gy - m.y
        if math.sqrt(dx * dx + dy * dy) <= 0.8 then break end
        windower.ffxi.run(dx, dy)
        coroutine.sleep(0.1)
    end
    windower.ffxi.run(false)
    local m = windower.ffxi.get_mob_by_target('me')
    local t2 = windower.ffxi.get_mob_by_id(t.id)
    if m and t2 and t2.x then windower.ffxi.turn(-math.atan2(t2.y - m.y, t2.x - m.x)) end
end
-- v6.62 (Mark, 12-22: "after fighting the DI mobs, go back to the end of the DI
-- nav to be ready for NM"): the waiting spot = the end of the di_ route in this
-- zone (none recorded: where the NPC's teleport puts you, else where the farm
-- started fighting). Not fighting and no DI mob within farm.home_clear (30y) for
-- 3 s = back to it; a DI mob coming into range on the way ends the walk.
function N.fb_home_spot(z)
    local r = N.rt_get((N.fb_cfg('routes', {})[z]) or N.FB_ROUTE[z])
    for i = #((r and r.legs) or {}), 1, -1 do
        if r.legs[i].zone == z then
            local pts = N.rt_pts(r.legs[i].pts)
            if #pts > 0 then return pts[#pts] end
        end
    end
    local L = N.fb_elvo_known('elvo:' .. z) or N.fb_elvo_known('elvotp:' .. z)
    return (L and L.move) or N.FB.start_xy
end
-- a living DI mob (dragon or add) within r yalms of you
function N.fb_mob_near(z, r)
    local me = N.rt_here()
    if not me then return false end
    for _, m in ipairs(N.fb_mobs(z)) do
        if m.x and (m.hpp or 0) > 0 and m.valid_target ~= false
           and math.sqrt((m.x - me.x) ^ 2 + (m.y - me.y) ^ 2) <= r then
            return true
        end
    end
    return false
end
function N.fb_home(z)
    local F = N.FB
    if N.fb_cfg('home', true) == false then return end
    local clear = tonumber(N.fb_cfg('home_clear', 30)) or 30
    local function idle()
        local p = windower.ffxi.get_player()
        return p and p.status == 0 and F.on and N.FB == F and zone_id() == z and not AA_NAV_REC
               and not (F.target and F.target.dead) and not N.fb_moved(z) and not N.fb_mob_near(z, clear)
    end
    local spot, me = N.fb_home_spot(z), N.rt_here()
    if not (spot and me and idle()) then F.idle_t = nil; return end
    F.idle_t = F.idle_t or os.clock()
    if os.clock() - F.idle_t < 3 or (F.home_fail and os.clock() - F.home_fail < 15) then return end
    local d0 = math.sqrt((me.x - spot.x) ^ 2 + (me.y - spot.y) ^ 2)
    if d0 <= 4 or d0 > 100 then return end
    dbg(string.format('farm: no DI mobs near -- back to the waiting spot (%.0fy) for %s', d0, tostring(N.FB_BOSS[z])))
    local t0, best, best_t, tries, why = os.clock(), d0, os.clock(), 0, 'took too long'
    while os.clock() - t0 < 40 do
        if not idle() then why = 'a DI mob / something else came up'; break end
        local m = N.rt_here()
        if not m then why = 'no position'; break end
        local dx, dy = spot.x - m.x, spot.y - m.y
        local d = math.sqrt(dx * dx + dy * dy)
        if d <= 1.5 then why = nil; break end
        if d < best - 0.5 then best, best_t = d, os.clock() end
        if os.clock() - best_t > 1.5 then   -- something in the way: around it, one side 3 times, then the other
            tries = tries + 1
            if tries > 8 then why = 'stuck'; F.home_fail = os.clock(); break end
            local a = math.rad(100) * (tries <= 3 and 1 or -1)
            local t1 = os.clock()
            while os.clock() - t1 < 1.2 and idle() do
                windower.ffxi.run(dx * math.cos(a) - dy * math.sin(a), dx * math.sin(a) + dy * math.cos(a))
                coroutine.sleep(0.1)
            end
            best, best_t = math.huge, os.clock()
        else
            windower.ffxi.run(dx, dy)
            coroutine.sleep(0.1)
        end
    end
    windower.ffxi.run(false)
    if why == 'took too long' then F.home_fail = os.clock() end
    dbg('farm: ' .. (why and ('walk to the waiting spot ended: ' .. why) or 'at the waiting spot'))
end
-- v6.55 (Mark, 12-22: "I was just facing away from the DI dragon... we need to
-- re-face if not hitting anymore"): while engaged (the dragon or an add), every
-- second -- turned more than 30 deg away from your target: face it again.
function N.fb_face()
    local p = windower.ffxi.get_player()
    if not p or p.status ~= 1 then return end
    local t = windower.ffxi.get_mob_by_target('t')
    local me = windower.ffxi.get_mob_by_target('me')
    if not (t and me and t.x and me.x and me.facing and t.hpp and t.hpp > 0) then return end
    local want = -math.atan2(t.y - me.y, t.x - me.x)
    local d = (want - me.facing) % (2 * math.pi)
    if d > math.pi then d = d - 2 * math.pi end
    if math.abs(d) > math.rad(30) then
        windower.ffxi.turn(want)
        dbg(string.format('farm: facing %s again (was %.0f deg off)', tostring(t.name), math.deg(math.abs(d))))
    end
end
-- v6.65 (Mark, 12-22: "when farming beads, lets do like MuleLogger does an[d]
-- unload all unnecessary AddOns so it can run leaner and longer"): MuleLogger's
-- lean mode. Farm start: the loaded addons are read (//lua memory -> console.log,
-- needs console_log 1 in init.txt), all but farm.lean_keep unloaded, draw
-- distance farm.lean_drawdistance. Farm stopped for farm.lean_end_delay s: all
-- loaded back. The list is in data/farm_lean.lua, so a reload of AA, aa update or
-- a game restart in between still brings them back.
N.LN = {FILE = data_file('farm_lean.lua')}
N.LN_KEEP = {'AutoAttack', 'GearSwap', 'ConsoleBG', 'Logger', 'timestamp', 'Silence', 'FastCS', 'SetTarget', 'Bridge'}
function N.ln_folder(name)   -- 'XIV Bar' -> xivbar
    local base = windower.windower_path .. 'addons/'
    for _, c in ipairs({name, (name:gsub('%s', ''))}) do
        if windower.dir_exists and windower.dir_exists(base .. c) then return c end
    end
    return (name:gsub('%s', ''))
end
function N.ln_save()
    local A = N.LN.active
    if not A then os.remove(N.LN.FILE); return end
    local f = io.open(N.LN.FILE, 'w')
    if not f then return end
    local parts = {}
    for _, n in ipairs(A.addons) do parts[#parts + 1] = string.format('%q', n) end
    f:write('-- AutoAttack aa farm beads: addons unloaded while farming, loaded back when it stops\nreturn {addons = {' ..
        table.concat(parts, ', ') .. '}, drawdistance = ' .. tostring(tonumber(A.drawdistance) or 'nil') .. '}\n')
    f:close()
end
function N.ln_loaded()   -- names of the loaded addons, nil = could not be read
    local path = windower.windower_path .. 'console.log'
    local f = io.open(path, 'rb')
    if not f then return nil end
    local start = f:seek('end')
    f:close()
    send('lua memory')
    local names, mems, waited, last_n, quiet = {}, {}, 0, -1, 0
    while waited < 8 do
        coroutine.sleep(0.25)
        waited = waited + 0.25
        local g = io.open(path, 'rb')
        if g then
            g:seek('set', start)
            local text = g:read('*a') or ''
            g:close()
            names, mems = {}, {}
            for line in (text:match('Addon memory usage:(.*)$') or ''):gmatch('[^\r\n]+') do
                local name, mem = line:match('^.->%s+(.-)%s+Memory:%s*([%d%.]+ %a+)')
                if name and name ~= '' then names[#names + 1] = name; mems[#names] = name .. ' ' .. mem end
            end
        end
        if #names > 0 then
            if #names == last_n then
                quiet = quiet + 0.25
                if quiet >= 1 then break end
            else
                last_n, quiet = #names, 0
            end
        end
    end
    if #names > 0 then dbg('farm: addon memory: ' .. table.concat(mems, ', ')) end
    return #names > 0 and names or nil
end
function N.ln_start()
    if N.fb_cfg('lean', true) == false or N.LN.paused or N.LN.busy then return end
    N.LN.busy = true
    local names = N.ln_loaded()
    if not names then
        N.fb_say('lean: could not read the loaded addons (console_log 1 in scripts/init.txt?) -- nothing unloaded.')
        N.LN.busy = false
        return
    end
    local keep = {autoattack = true, gearswap = true, bridge = true}   -- v9.17: Bridge always stays
    for _, n in ipairs(N.fb_cfg('lean_keep', N.LN_KEEP)) do keep[tostring(n):lower()] = true end
    local A = N.LN.active or {addons = {}}   -- from before a reload: added to
    local had, off = {}, {}
    for _, n in ipairs(A.addons) do had[n:lower()] = true end
    for _, name in ipairs(names) do
        local folder = N.ln_folder(name)
        if not keep[name:lower()] and not keep[folder:lower()] then
            off[#off + 1] = folder
            if not had[folder:lower()] then A.addons[#A.addons + 1] = folder end
        end
    end
    local dd = tonumber(N.fb_cfg('lean_drawdistance', 1) or nil)
    if dd then A.drawdistance = tonumber(N.fb_cfg('lean_drawdistance_restore', 10)) or 10 end
    N.LN.active = A
    N.ln_save()   -- first: whatever happens, they come back
    for _, folder in ipairs(off) do
        send('lua unload ' .. folder)
        coroutine.sleep(0.2)
    end
    if dd then send('drawdistance set ' .. dd) end
    N.fb_say(string.format('lean: %s%s -- back %ds after the farm stops (aa farm lean off = now).',
        #off > 0 and ('unloaded ' .. table.concat(off, ', ')) or 'nothing to unload',
        dd and (', draw distance ' .. dd) or '', tonumber(N.fb_cfg('lean_end_delay', 60)) or 60))
    N.LN.busy = false
end
function N.ln_restore(why)
    if not N.LN.active or N.LN.busy then return end
    N.LN.busy = true
    local A = N.LN.active
    local on = {}
    for _, n in ipairs(N.ln_loaded() or {}) do on[N.ln_folder(n):lower()] = true end
    local back = {}
    for _, folder in ipairs(A.addons) do
        if not on[folder:lower()] then
            send('lua load ' .. folder)
            back[#back + 1] = folder
            coroutine.sleep(0.3)
        end
    end
    if tonumber(A.drawdistance) then send('drawdistance set ' .. tonumber(A.drawdistance)) end
    N.LN.active = nil
    N.ln_save()
    N.LN.busy = false
    N.fb_say(string.format('lean: %s -- %s.', why, #back > 0 and ('loaded back ' .. table.concat(back, ', ')) or 'everything is loaded again'))
end
-- after the farm stopped (or AA was loaded with a list left over): back in a
-- while, unless the farm runs again by then
function N.ln_later()
    if not N.LN.active then return end
    N.LN.gen = (N.LN.gen or 0) + 1
    local gen = N.LN.gen
    coroutine.schedule(function()
        if N.LN.gen == gen and not N.FB.on then N.ln_restore('farm not running') end
    end, tonumber(N.fb_cfg('lean_end_delay', 60)) or 60)
end
do
    local t = read_table(N.LN.FILE)
    if type(t) == 'table' and type(t.addons) == 'table' then N.LN.active = t; N.ln_later() end
end
-- the loop
-- v6.67 (Mark, 12-22: "is //aa farm beads ready for unattended use over night?"):
-- out of this zone and back in -- clears an Elvorseal without its teleport, a stuck spot ...
function N.fb_leave(why)
    N.fb_say(why .. ' -- leaving the zone and coming back.')
    N.fb_fight_off()
    if N.RT.run then N.rt_stop(true) end
    local z, w = zone_id(), N.fb_warp_out()
    if not w then return false end
    run_option(w, N.FB.ctx, 'your Home Point', nil)
    local t0 = os.clock()
    while N.FB.on and zone_id() == z and os.clock() - t0 < 60 do coroutine.sleep(1) end
    return zone_id() ~= z
end
-- v6.67: the Elvorseal wore off at the DI while alive = the dragon is dead (it does
-- in the same second), also when no kill line reached you (too far, just raised)
function N.fb_seal_gone(z)
    local F, p = N.FB, windower.ffxi.get_player()
    if not p or type(p.buffs) ~= 'table' or #p.buffs == 0 then F.seal_n = nil; return false end   -- loading
    F.seal_n = (F.seal_n or 0) + 1
    if F.seal_n < 4 then return false end
    F.seal_n = nil
    if os.clock() - (aa_defeated_at or -1000) > 300 then N.fb_killed(z, 'Elvorseal wore off') end
    return true
end
function N.fb_dead()
    local p = windower.ffxi.get_player()
    return p ~= nil and (p.status == 2 or p.status == 3)
end
-- watches the farm loop: gone (a Lua error ends it without a word) or without a
-- kill for farm.no_kill_mins (50) -- started again / sent out of the zone
-- v6.69: 12-22 09:44 the connection dropped: AA hit a frozen Sibilus for 3 hours
-- (622 re-engages). Nothing from the server for 90 s = everything stops, on
-- again when it answers. (AA can't log you back in.)
windower.register_event('incoming chunk', function() N.RX = os.clock() end)
function N.fb_link(F)
    local quiet = os.clock() - (N.RX or os.clock())
    if quiet > 90 and not F.lost then
        F.lost = true
        N.fb_say(string.format('no answer from the game server since %s -- connection lost? Stopped until it answers.', os.date('%H:%M:%S', os.time() - math.floor(quiet))))
        N.fb_fight_off()
        if N.RT.run then N.rt_stop(true) end
        windower.ffxi.run(false)
    elseif quiet < 15 and F.lost then
        F.lost, F.prepped, F.prog_t = nil, nil, os.clock()
        N.fb_say('the game server answers again -- carrying on.')
    end
end
function N.fb_guard(F)
    F.beat, F.prog_t = os.clock(), os.clock()
    while N.FB == F and F.on do
        coroutine.sleep(15)
        if N.FB ~= F or not F.on then return end
        N.fb_link(F)
        if F.lost then F.beat, F.prog_t = os.clock(), os.clock() end
        if AA_NAV_REC then F.prog_t = os.clock() end
        if os.clock() - (F.beat or 0) > 900 then
            F.gen = (F.gen or 0) + 1
            F.beat, F.prepped, F.at_spot, F.elvo = os.clock(), nil, nil, nil
            F.restarts = (F.restarts or 0) + 1
            dbg('farm: the loop stopped -- started again (' .. F.restarts .. ')')
            coroutine.schedule(function() N.fb_loop(F) end, 0)
        elseif os.clock() - F.prog_t > (tonumber(N.fb_cfg('no_kill_mins', 50)) or 50) * 60 and not N.fb_dead() then
            local p = windower.ffxi.get_player()
            if not (p and p.status == 1) then F.prog_t = os.clock(); F.reset = true end
        end
    end
end
function N.fb_loop(F)
    local scan_from = nil
    local gen = F.gen
    while N.FB == F and F.on and F.gen == gen do
        F.beat = os.clock()
        if F.reset then   -- v6.67: no kill for a long time
            F.reset = nil
            if in_event() then release_menu(nil); coroutine.sleep(1.5) end
            F.target, F.prepped, F.at_spot, F.probes, F.next_ask, F.elvo_bad, F.elvo_fail, F.walk_fail = nil, nil, nil, nil, nil, nil, nil, nil
            if N.FB_BOSS[zone_id()] then N.fb_leave('no dragon killed for a long time') end
        end
        while F.lost and N.FB == F and F.on do   -- v6.69
            F.phase, F.prepped, F.beat = 'connection lost', nil, os.clock()
            coroutine.sleep(2)
        end
        while N.fb_dead() and N.FB == F and F.on do   -- v6.67: on the ground: wait for a raise / the Home Point
            if F.phase ~= 'defeated' then
                F.phase = 'defeated'
                N.fb_say('defeated -- carrying on after a raise, or from the Home Point.')
            end
            F.prepped, F.beat = nil, os.clock()
            coroutine.sleep(5)
        end
        while AA_NAV_REC and N.FB == F and F.on do   -- v6.48: you are recording a route
            if F.phase ~= 'paused (recording a route)' then F.phase_was = F.phase end
            F.phase, F.prepped, F.at_spot = 'paused (recording a route)', nil, nil
            coroutine.sleep(1)
        end
        local tg = F.target
        if tg and tg.dead and os.clock() - tg.dead > 2 then
            -- killed: beads come right after; stop the fight, next dragon
            coroutine.sleep(6)
            N.fb_fight_off()
            F.target, F.prepped = nil, nil
            N.FB_SCAN = nil
            collectgarbage('collect')   -- v6.65: between dragons: AA's garbage of the fight goes
            if F.seen and F.seen.stage ~= 'dead' and F.seen.zone ~= tg.zone and os.clock() - F.seen.t < 120 then   -- v6.64: not an old line
                F.target = {zone = F.seen.zone, boss = F.seen.boss, t = F.seen.t, stage = F.seen.stage}
            end
            scan_from = tg.zone
            tg = F.target
        end
        if tg and os.clock() - tg.t > 1500 then F.target = nil; tg = nil end   -- a line 25 min old: gone
        local z = zone_id()
        if not tg then
            if N.FB_BOSS[z] and N.fb_boss_here(z) then
                F.target = {zone = z, boss = N.FB_BOSS[z], t = os.clock(), stage = 'seen'}
            elseif N.fb_guess() then
                -- the game's order: the next zone after the last kill (v6.50: saved, ~16 min a zone)
                local nz = N.fb_guess()
                F.target = {zone = nz, boss = N.FB_BOSS[nz], t = os.clock(), stage = 'next'}
            else
                -- no history: from here on, zone by zone; the NPC tells whether it is on (v6.64)
                -- v6.69 (Mark, 12-22: "go to escha zitah if it doesn't know where the
                -- DI is, and then can tell that elvorseal is not available, so it then
                -- tries Escha Ruann,, and then so on until it finds where it is"): the
                -- Escha zone you stand in, else Zi'Tah; then on in the game's order
                local nz = N.FB_BOSS[z] and z or N.fb_next_zone(scan_from or 291)
                F.target = {zone = nz, boss = N.FB_BOSS[nz], t = os.clock(), stage = 'look'}
                N.fb_say('looking for the Domain Invasion -- ' .. zname(nz) .. ' first.')
            end
        elseif tg.dead then
            coroutine.sleep(1)   -- killed: the next turn of the loop moves on
        else
            if z ~= tg.zone then
                N.fb_fight_off()
                F.prepped = nil
                F.phase = 'going to ' .. zname(tg.zone)
                if not N.fb_travel(tg.zone) then coroutine.sleep(10) end
            elseif F.prepped and not N.fb_has_buff(603) and N.fb_at_di(z) and not N.fb_seal_gone(z) then
                coroutine.sleep(1)   -- v6.67: looked at again before it counts
            elseif tg.dead then
                coroutine.sleep(1)
            elseif not N.fb_has_buff(603) or not N.fb_at_di(z) then
                -- v6.61: ... nor with it while you still stand at the NPC (no teleport yet)
                -- v6.60 (Mark, 12-22: "I just zoned into escha ru-ann, and the LUA
                -- tried to run me all they way back to the DI. That is NOT what
                -- should happen. Need to go to Dremi and get elvorseal, and then
                -- Dremi will teleport us to DI area"): without the Elvorseal never
                -- toward the DI -- no fight (PULL ran to the far-off dragon / adds),
                -- no route to the spot; only the NPC: walk to it, wait for
                -- Apururu's word, ask. The Elvorseal's teleport puts you there.
                if (aa_running and aa_running()) or F.prepped or F.move_live then
                    N.fb_fight_off()
                    F.prepped, F.at_spot, F.move_live = nil, nil, false
                    move_to_target = 'off'
                end
                local npc = N.FB_NPC[z] or '?'
                if F.elvo_fail or F.walk_fail then
                    F.phase = 'Elvorseal: trying again soon'
                    coroutine.sleep(2)
                elseif (select(2, find_npc({npc})) or 999) > 40 then
                    F.phase = 'walking to ' .. npc
                    if not N.fb_walk_npc(z) then F.walk_fail = os.clock() end
                elseif not N.fb_has_buff(603) and (F.probes or 0) >= (tonumber(N.fb_cfg('look_tries', 1)) or 1) and not N.fb_sure(z)
                       and N.fb_can_go(N.fb_next_zone(z)) then
                    -- v6.64: not on offer here and nothing says it will be: the next zone
                    local nz = N.fb_next_zone(z)
                    N.fb_say(string.format('no Elvorseal at %s -- the Domain Invasion is not in %s. Trying %s.', npc, zname(z), zname(nz)))
                    F.probes, F.next_ask, F.elvo_fail, F.said_ring = nil, nil, nil, nil
                    F.target = {zone = nz, boss = N.FB_BOSS[nz], t = os.clock(), stage = 'look'}
                elseif not N.fb_has_buff(603) and F.next_ask and os.clock() < F.next_ask then
                    F.phase = 'waiting for the Elvorseal'
                    coroutine.sleep(1)
                elseif not N.fb_has_buff(603) and not N.fb_elvo_open(z) and not N.fb_can_poll(z) then
                    if F.phase ~= 'waiting for the Elvorseal' then
                        local ld = F.last_dead
                        local left = ld and ld.wall and N.fb_elvo_wait(z) - (os.time() - ld.wall) or 0
                        N.fb_say(string.format('waiting at %s until the Elvorseal is ready (%s in %s; at most %d:%02d).',
                            npc, tostring(N.FB_BOSS[z]), zname(z), math.floor(math.max(left, 0) / 60), math.max(left, 0) % 60))
                    end
                    F.phase = 'waiting for the Elvorseal'
                    coroutine.sleep(2)
                else
                    F.phase = 'Elvorseal + teleport'
                    local got = N.fb_elvorseal(z)
                    if got == 'notready' then   -- v6.64
                        F.probes = (F.probes or 0) + 1
                        F.next_ask = os.clock() + math.max(10, tonumber(N.fb_cfg('poll', 30)) or 30)
                        if F.probes == 1 and N.fb_sure(z) then N.fb_say(string.format('no Elvorseal on offer yet -- staying at %s, asking every %ds.', npc, math.max(10, tonumber(N.fb_cfg('poll', 30)) or 30))) end
                    elseif got == 'again' then
                        coroutine.sleep(2)
                    elseif not got then
                        F.elvo_fail = os.clock()
                        F.probes = (F.probes or 0) + 1
                        if N.fb_has_buff(603) and not N.fb_at_di(z) then   -- v6.67: nobody picked the teleport: zoning takes it off, then both again
                            N.fb_leave('Elvorseal on, but no teleport')
                        else
                            N.fb_say('no Elvorseal -- will try again in a minute.')
                        end
                    else
                        F.probes, F.next_ask = nil, nil
                        N.fb_set_active(z)   -- v6.64
                        coroutine.sleep(3)   -- the teleport to the DI area
                    end
                end
            elseif not F.at_spot then
                F.phase = 'to the spot'
                if N.fb_to_spot(z) then F.at_spot = z else coroutine.sleep(5) end
            elseif not F.prepped then
                if not N.fb_has_buff(603) and not F.said_npc then
                    F.said_npc = true
                    N.fb_say(string.format('no Elvorseal and %s is not near -- talk to %s once (or record the route past him) so AA can get it.', tostring(N.FB_NPC[z]), tostring(N.FB_NPC[z])))
                end
                F.phase = 'fighting ' .. tostring(tg.boss)
                local here = N.rt_here()
                if here then F.start_xy = {x = here.x, y = here.y} end   -- v6.62
                N.fb_prep()
                F.prepped = true
                N.fb_say(string.format('at the %s spot -- gear on, Domain Invasion Trusts, fighting.', tostring(tg.boss)))
            else
                F.seal_n = nil
                -- v6.67: AutoAttack stopped by itself (defeated + raised, its own watchdog ...): on again
                if aa_running and not aa_running() then
                    F.off_t = F.off_t or os.clock()
                    if os.clock() - F.off_t > 10 then
                        F.off_t = nil
                        dbg('farm: AutoAttack is off -- starting it again')
                        send('aa pull roam')
                    end
                else F.off_t = nil end
                if not F.move_live and N.fb_boss_here(z) then   -- v6.57: the DI mobs are up: go to them
                    F.move_live = true
                    move_to_target = N.fb_cfg('move', 'melee')
                    dbg('farm: ' .. tostring(tg.boss) .. ' / its adds are up -- moving in')
                end
                N.fb_ready(z)     -- v6.68
                N.fb_reach(z)     -- v6.68
                N.fb_shoulder()   -- v6.49
                N.fb_face()       -- v6.55
                N.fb_home(z)      -- v6.62
                N.fb_watch_boss(z)   -- v6.64
                tg.t = os.clock()    -- v6.64: still at it (no Apururu line needed to keep it)
                coroutine.sleep(1)
            end
            if F.elvo_fail and os.clock() - F.elvo_fail > 60 then F.elvo_fail = nil end
            if F.walk_fail and os.clock() - F.walk_fail > 60 then F.walk_fail = nil end   -- v6.58
            if F.at_spot and F.at_spot ~= zone_id() then F.at_spot = nil end
        end
        coroutine.sleep(0.5)
    end
end
function N.fb_stop()
    local F = N.FB
    if not F.on then return false end
    F.on = false
    N.fb_unprep()
    if aa_di_set then aa_di_set(false) end
    N.fb_fight_off()
    N.ln_later()   -- v6.65
    if F.beads then
        N.fb_say(string.format('farm beads stopped -- %d escha beads from %d dragon%s.', F.beads or 0, F.kills or 0, (F.kills or 0) == 1 and '' or 's'))
    else
        N.fb_say('farm beads stopped.')
    end
    return true
end
-- v6.50 (Mark, 12-22: "I need the config/tracking to know what zone DI NM was
-- just killed, and then go to the next one next, instead or skipping to the
-- start when the LUA/function is restarted"): the last kill (zone + time, from
-- Apururu's "... is no more", heard with or without the farm running) is kept
-- in data/farm_beads.lua; a start / reload goes for the zone after it -- one
-- more zone for every farm.cycle (16 min) since then.
-- v6.64: the history itself -- data/farm_beads.lua: the last kill (zone, wall),
-- the zone whose Domain Invasion is on (active: Elvorseal taken there, or
-- Apururu's line) and the last 20 kills with their beads (aa farm history).
function N.fb_hist()
    if N.FB_H then return N.FB_H end
    local t = read_table(data_file('farm_beads.lua'))
    if type(t) ~= 'table' then t = {} end
    N.FB_H = {zone = tonumber(t.zone), wall = tonumber(t.wall), active = type(t.active) == 'table' and t.active or nil,
              history = type(t.history) == 'table' and t.history or {}}
    if #N.FB_H.history == 0 and N.FB_H.zone and N.FB_H.wall then
        N.FB_H.history[1] = {zone = N.FB_H.zone, wall = N.FB_H.wall}
    end
    return N.FB_H
end
function N.fb_hist_save()
    local H = N.fb_hist()
    local f = io.open(data_file('farm_beads.lua'), 'w')
    if not f then return end
    f:write('-- AutoAttack aa farm beads: Domain Invasion dragons killed. zone / wall = the last one;\n')
    f:write('-- a start or reload goes for the zone after it (288 Zi\'Tah > 289 Ru\'Aun > 291 Reisenjima)\nreturn {\n')
    if H.zone and H.wall then f:write(string.format('    zone = %d, wall = %d,\n', H.zone, H.wall)) end
    if H.active then f:write(string.format('    active = {zone = %d, wall = %d},\n', H.active.zone, H.active.wall)) end
    f:write('    history = {\n')
    for _, h in ipairs(H.history) do
        f:write(string.format('        {zone = %d, wall = %d, boss = %q, time = %q%s},\n', h.zone, h.wall, N.FB_BOSS[h.zone] or '?',
            os.date('%Y-%m-%d %H:%M:%S', h.wall), h.beads and (', beads = ' .. h.beads) or ''))
    end
    f:write('    },\n}\n')
    f:close()
end
-- a dragon died in zone z (seen, evaluated or told by Apururu: the first counts)
function N.fb_killed(z, how)
    local H, F, now = N.fb_hist(), N.FB, os.time()
    N.FB_HEARD[z] = {stage = 'dead', wall = now}
    if F.target and F.target.zone == z and not F.target.dead then F.target.dead = os.clock() end
    if H.zone == z and H.wall and now - H.wall < 300 then return end   -- the same kill
    H.zone, H.wall, H.active = z, now, nil
    table.insert(H.history, 1, {zone = z, wall = now})
    while #H.history > 20 do table.remove(H.history) end
    F.last_dead = {zone = z, t = os.clock(), wall = now}
    F.prog_t = os.clock()   -- v6.67
    if F.target and F.target.stage == 'look' and F.target.zone ~= z then F.target = nil end   -- v6.69: now the next one is known
    N.fb_hist_save()
    dbg(string.format('farm: %s killed in %s (%s) -- kept', tostring(N.FB_BOSS[z]), zname(z), how))
end
function N.fb_hist_beads(n)
    local h = N.fb_hist().history[1]
    if h and h.zone == zone_id() and os.time() - h.wall < 60 then h.beads = n; N.fb_hist_save() end
end
function N.fb_set_active(z)
    local H = N.fb_hist()
    if H.active and H.active.zone == z and os.time() - H.active.wall < 60 then return end
    H.active = {zone = z, wall = os.time()}
    N.fb_hist_save()
end
function N.fb_active(z)
    local a = N.fb_hist().active
    return a and a.zone == z and os.time() - a.wall < 1500 and true or false
end
-- it is on for sure: Apururu said so, the Elvorseal was taken there, or its mobs are up
function N.fb_told(z)
    local h = N.FB_HEARD[z]
    return (h and h.stage ~= 'dead' and os.time() - h.wall < 1500) or N.fb_active(z) or N.fb_boss_here(z) ~= nil
end
-- v6.64 (Mark, 12-22: "if at an NPC and waiting for elvorseal to become
-- available, AA needs to poll the NPC every so often to look for the elvorseal
-- option"): can AA ask by itself? His menu is remembered, and the last dragon
-- here didn't just die. Every farm.poll seconds (30).
function N.fb_can_poll(z)
    local key = 'elvo:' .. z
    if not N.fb_elvo_ok(key) or not N.fb_elvo_known(key) then return false end
    local H = N.fb_hist()
    -- v6.67: Reisenjima's was never on offer before 2:38 after the last kill (316 kills)
    if z == 291 and H.wall and H.zone == 289 and os.time() - H.wall < 150 then return false end
    return not (H.zone == z and H.wall and os.time() - H.wall < 600)
end
-- the dragon seen alive, then dead (no chat line needed)
function N.fb_watch_boss(z)
    local F, boss = N.FB, N.FB_BOSS[z]
    for _, m in ipairs(N.fb_mobs(z)) do
        if m.name == boss then
            if (m.hpp or 0) > 0 and m.valid_target ~= false then
                F.boss_id = m.id
            elseif F.boss_id and F.boss_id == m.id and m.hpp == 0 and (m.status == 2 or m.status == 3) then
                F.boss_id = nil
                N.fb_killed(z, 'seen dead')
            end
        end
    end
end
-- is this the zone to wait in? told by hand, on right now, or the one after the
-- last kill (kills are 10 - 23 min apart in the logs)
function N.fb_sure(z)
    local F = N.FB
    local tg = F.target
    if tg and tg.manual and os.clock() - tg.t < 900 then return true end
    if N.fb_active(z) then return true end
    local H = N.fb_hist()
    return H.zone ~= nil and H.wall ~= nil and N.fb_next_zone(H.zone) == z and os.time() - H.wall < 1400
end
-- v6.69: looking around: on to zone nz now, or is the ring for it still
-- recharging? Then it is better to stay at this NPC and keep asking (the
-- Elvorseal comes at most 5:20 after a kill, and is on offer for ~10 min)
function N.fb_can_go(nz)
    local F = N.FB
    local ok, left
    if nz == 291 and N.fb_cfg('reisen_dim_ring', true) ~= false then
        for _, d in ipairs(N.FB_DIM) do
            local r, l = N.ring_ready(d[1])
            if r then return true end
            if r == false and l and (not left or l < left) then left = l end
        end
    else
        if N.fb_warp_out() then return true end
        ok, left = N.ring_ready('Warp Ring')
        if ok then return true end
    end
    if not left or left > 660 then return true end   -- no such ring: the other ways
    if not F.said_ring then
        F.said_ring = true
        N.fb_say(string.format('not here; the ring for %s is ready in %d:%02d -- asking here until then.', zname(nz), math.floor(left / 60), left % 60))
    end
    return false
end
function N.fb_guess()
    local F, H = N.FB, N.fb_hist()
    if H.active and N.FB_BOSS[H.active.zone] and N.fb_active(H.active.zone) then
        if H.zone and not F.last_dead then F.last_dead = {zone = H.zone, wall = H.wall, t = os.clock()} end
        return H.active.zone
    end
    if not (H.zone and H.wall) then return nil end
    if not F.last_dead then F.last_dead = {zone = H.zone, wall = H.wall, t = os.clock()} end
    local age = math.max(0, os.time() - H.wall)
    if age < 1400 then return N.fb_next_zone(H.zone) end
    return nil   -- v6.69: too long ago to know: looked for zone by zone (fb_loop)
end
function N.fb_hist_line(h)
    local s = math.max(0, os.time() - h.wall)
    return string.format('%s in %s %s ago%s', tostring(N.FB_BOSS[h.zone]), zname(h.zone),
        s < 5400 and (math.floor(s / 60) .. ' min') or string.format('%.1f h', s / 3600), h.beads and (' (+' .. h.beads .. ' beads)') or '')
end
-- v6.46: true when aa farm next / aa farm <zone> sent the farm elsewhere than z
function N.fb_moved(z)
    local tg = N.FB.target
    return tg ~= nil and tg.zone ~= z and (tg.manual == true or tg.stage == 'warn' or tg.stage == 'adds' or tg.stage == 'boss')   -- v6.69: Apururu named another zone on the way
end
N.FB_WORD = {zitah = 288, ["zi'tah"] = 288, azi = 288, dahaka = 288, ruaun = 289, ["ru'aun"] = 289, naga = 289, raja = 289,
             reisen = 291, reisenjima = 291, quetz = 291, quetzalcoatl = 291,
             -- v6.47: the zones you enter them from (Qufim Island, Misareaux Coast, La Theine Plateau)
             qufim = 288, misareaux = 289, misa = 289, theine = 291, latheine = 291}
-- v6.46 (Mark, 12-22: "I need a command to go to next DI, if the LUA things it
-- at one place and it is not"): aa farm next = the next zone in the game's
-- order after the one AA was going for; aa farm zitah | ruaun | reisen = that one
function N.fb_goto(z, why)
    local F = N.FB
    F.target = {zone = z, boss = N.FB_BOSS[z], t = os.clock(), stage = 'manual', manual = true}
    F.prepped, F.at_spot, F.scan_t, F.elvo_fail, F.probes, F.next_ask = nil, nil, nil, nil, nil, nil
    if N.RT.run then N.rt_stop(true) end
    N.fb_fight_off()
    N.fb_say(string.format('%s -- going for %s in %s.', why, tostring(N.FB_BOSS[z]), zname(z)))
end

-- ===========================================================================
-- v6.91: aa farm <route> (Mark, 12-26: "i need a farm [route] function where
-- the LUA script has the player go back and forth on a route, looking for
-- mobs on a whitelist, and then attacking them when found, then going back to
-- the route ... //aa farm blacktriplestars1").
--   //aa farm <route> [mob name, mob name ...]   (names: this farm's whitelist)
-- Gets to the route first (aa nav <route>) when you are not in its zone, then
-- walks its points there end to end and back again. AA pulls in roam mode
-- (aa pull roam): any whitelisted mob (mob_whitelist, or the names given)
-- within pull range -- or one hitting you / the party -- stops the walk; AA
-- pulls and kills it; 3 s after the fight the walk carries on from the
-- nearest route point, the same way it was going. aa farm stop ends it.
-- ===========================================================================
N.RF = {on = false}
-- v6.95 (Mark, 12-26: "when character sees the target, it stops like 30 yards
-- away, then walks towards it 2 yards at a time.. every few seconds ... we want
-- to walk into PULL range, pull and kill.. none of this waiting crap"): AA
-- targets (and even engages) a mob up to ~30y away but only pulls inside its
-- pull range (24.9y) -- the farm counted that as "pulling" / "fighting" and
-- stood still, AA waited for the mob to come closer. Now the farm only stands
-- still once the mob is 1y inside pull range; until then it walks straight at
-- it (rf_seek: AA's current target first).
function N.rf_target(p)
    local t = windower.ffxi.get_mob_by_target('t')
    if t and t.spawn_type == 16 and (t.hpp or 0) > 0 and t.distance and tonumber(t.x) then return t, t.distance:sqrt() end
    return nil
end
function N.rf_busy(F)
    local p = windower.ffxi.get_player()
    if not p then return 'no player' end
    local pr = tonumber(aa_pull_dist) or 17.8
    local t, td = N.rf_target(p)
    -- v6.99 (Mark, 12-26: "we don't want the character to stop running when it
    -- finds a mob while farming on a route, we want to just target it, run
    -- towards it from the route as needed, pull as soon as it is in range of
    -- provoke, or ranged attack if further away, and continue to attack/run
    -- towards it as needed ... no stopping of the route/run just to look at it"):
    -- the farm only stands still in melee range (or while a /ra or spell goes
    -- off); everything else is running at the mob -- AA provokes / shoots /
    -- engages on the way.
    local mr = t and (3.0 + (tonumber(t.model_size) or 2.0) - 0.8) or 3
    if p.status == 1 then
        if not t or td <= mr then return 'fighting' end   -- engaged but out of melee reach: keep running at it
    elseif p.status ~= 0 and p.status ~= 5 and p.status ~= 85 then return 'status ' .. tostring(p.status) end   -- 5/85 = mounted
    if AA_NAV_REC then return 'recording a route' end
    if F.pause and os.clock() < F.pause then return 'at the ???' end   -- v7.43: the pop farm popping / fighting its NM
    -- v7.28: AA itself is running at a mob (its mesh way): the farm doesn't steer too
    if mv and mv.active and (mv.burst or os.clock() - (mv.last or 0) < 1.5) and t then return 'AA running at a mob' end   -- v8.52: with a mob targeted
    if t and td <= mr and (not aa_wl_ok or aa_wl_ok(t)) then
        return 'engaging ' .. tostring(t.name)
    end
    -- v7.01: got to the mob the farm went for, before AA targets it: wait
    -- there (10 s at most -- then it's skipped) rather than head back
    local s = F.seek_id and windower.ffxi.get_mob_by_id(F.seek_id)
    if s and (s.hpp or 0) > 0 and s.x and not (F.skip and F.skip[s.id] and os.clock() < F.skip[s.id]) then
        local me = windower.ffxi.get_mob_by_target('me')
        if me and math.sqrt((s.x - me.x) ^ 2 + (s.y - me.y) ^ 2) <= 3.0 + (tonumber(s.model_size) or 2.0) then
            return 'engaging ' .. tostring(s.name), s.id
        end
    end
    return nil
end
-- v6.99: a /ra or a spell stops when you move -- hold the farm's running for
-- that long (AA's own commands come through 'outgoing text' too)
N.RF_HOLD = 0
windower.register_event('outgoing text', function(original)
    if not (N.RF and N.RF.on) then return end
    local s = tostring(original or ''):lower()
    if s:find('^/ra') or s:find('^/range') or s:find('^/shoot') then N.RF_HOLD = os.clock() + 3.5
    elseif s:find('^/ma ') or s:find('^/magic') or s:find('^/ni') or s:find('^/so ') or s:find('^/song') then N.RF_HOLD = os.clock() + 3 end
end)
-- v6.92 (Mark, 12-26: "I need the farm route function to go off route up to
-- 20-30 yalms for pulling the whitelisted mobs"): a whitelisted mob up to
-- nav.farm_reach (30) yalms from the route, but outside pull range: walk to it
-- until AA's pull range has it (then AA pulls). The highest on the whitelist
-- first (v6.89), then the nearest.
function N.rf_seek(F, pts, m)
    local reach = tonumber(opt('farm_reach')) or 30
    local pr = tonumber(aa_pull_dist) or 17.8
    local p = windower.ffxi.get_player()
    local ids = (p and hs_party_sets and select(1, hs_party_sets(p))) or {}
    local best, bd = nil, math.huge
    -- v6.95: the mob AA has targeted (or is engaged on) but can't pull yet: straight at it
    local t, td = N.rf_target(p)
    local tmr = t and (3.0 + (tonumber(t.model_size) or 2.0) - 0.8) or 3   -- v6.99: run in to melee, not just pull range
    if t and td > tmr and td <= reach + pr + 15 and (not aa_wl_ok or aa_wl_ok(t))
       and not (F.skip and F.skip[t.id] and os.clock() < F.skip[t.id]) then
        return t, td, true
    end
    for _, mob in pairs(windower.ffxi.get_mob_array() or {}) do
        if mob.spawn_type == 16 and (mob.hpp or 0) > 0 and mob.valid_target and tonumber(mob.x)
           and (not aa_wl_ok or aa_wl_ok(mob))
           and (mob.claim_id == 0 or (ids and ids[mob.claim_id]))
           and not (F.skip and F.skip[mob.id] and os.clock() < F.skip[mob.id]) then
            local d = math.sqrt((mob.x - m.x) ^ 2 + (mob.y - m.y) ^ 2)
            local off = math.huge
            for _, q in ipairs(pts) do
                local o = (mob.x - q.x) ^ 2 + (mob.y - q.y) ^ 2
                if o < off then off = o end
            end
            if math.sqrt(off) <= reach and d > 3 and d <= reach + pr + 10 then   -- v6.99: in pull range too
                local better = not best
                if best then better = aa_wl_better and aa_wl_better(mob, d, best, bd) or (not aa_wl_better and d < bd) end
                if better then best, bd = mob, d end
            end
        end
    end
    return best, bd
end
-- v6.93: where on the route (u = segment k + fraction, 1 .. #pts) the point
-- x, y is closest -- its perpendicular foot -- and that foot's x, y.
function N.rf_proj(pts, x, y)
    local bu, bx, by, bd = 1, pts[1].x, pts[1].y, math.huge
    for k = 1, #pts - 1 do
        local a, b = pts[k], pts[k + 1]
        local vx, vy = b.x - a.x, b.y - a.y
        local l2 = vx * vx + vy * vy
        local f = l2 > 0 and math.max(0, math.min(1, ((x - a.x) * vx + (y - a.y) * vy) / l2)) or 0
        local fx, fy = a.x + f * vx, a.y + f * vy
        local d = (x - fx) ^ 2 + (y - fy) ^ 2
        if d < bd then bu, bx, by, bd = k + f, fx, fy, d end
    end
    return bu, bx, by, math.sqrt(bd)
end
-- v6.98 (Mark, 12-26: "I rerecorded again, and still it has a double-back
-- patters on the far north end now... is it something to do with where you
-- start the Farm along the route?"): a recording starts where you stand -- if
-- that isn't the very end, you walk to the end first and turn round (serra1:
-- -754 south to -771, then back north), and the last steps at the far end
-- wobble (-591 -> -593). For the farm: points under 3y apart are merged and a
-- U-turn (> 120 degrees) at either end is cut off, so it walks end to end.
function N.rf_clean(pts)
    local out = {pts[1]}
    for k = 2, #pts do
        local a, b = out[#out], pts[k]
        if (b.x - a.x) ^ 2 + (b.y - a.y) ^ 2 >= 9 then out[#out + 1] = b end
    end
    local function back(a, b, c)
        local v1x, v1y, v2x, v2y = b.x - a.x, b.y - a.y, c.x - b.x, c.y - b.y
        local l = math.sqrt((v1x * v1x + v1y * v1y) * (v2x * v2x + v2y * v2y))
        return l > 0 and (v1x * v2x + v1y * v2y) / l < -0.5
    end
    while #out >= 3 and back(out[1], out[2], out[3]) do table.remove(out, 1) end
    while #out >= 3 and back(out[#out - 2], out[#out - 1], out[#out]) do table.remove(out) end
    return out
end
function N.rf_leg(F)
    local r = N.rt_get(F.name)
    if not r then return nil end
    local z = zone_id()
    for _, l in ipairs(r.legs or {}) do
        if l.zone == z then
            local pts = N.rt_pts(l.pts)
            if pts and #pts >= 2 then
                local c = N.rf_clean(pts)   -- v6.98
                if #c >= 2 then
                    if #c < #pts and not F.cleaned then
                        F.cleaned = true
                        if F.reply then F.reply(string.format('%s: farm %s -- route tidied for the farm: %d of %d points (U-turns at the ends / points under 3y left out).',
                            my_name(), F.name, #c, #pts)) end
                    end
                    local d, _, added = N.mesh_dense(c, nil, 'farm ' .. F.name, true)   -- v7.02 (v7.08: sliced)
                    if added > 0 and F.reply and not F.meshed then
                        F.meshed = true
                        F.reply(string.format('%s: farm %s -- %d point%s added from the PlayerNav mesh to get round walls / water between your points.',
                            my_name(), F.name, added, added == 1 and '' or 's'))
                    end
                    return d
                end
                return pts
            end
        end
    end
    return nil
end
function N.rf_nearest(pts, m)
    local bi, bd = 1, math.huge
    for i, p in ipairs(pts) do
        local d = (p.x - m.x) ^ 2 + (p.y - m.y) ^ 2
        if d < bd then bi, bd = i, d end
    end
    return bi
end
-- v7.01 (Mark, 12-27: "to make the move back from the fight back to the route
-- look more natural, instead of trying to go back to the point of leaving the
-- route, try to go back to the route ahead of where you left ... taking a
-- similar slope to return to the route and not back-tracking the angle you
-- left the route"): the spot on the route s yards on (in the walking
-- direction) from the spot nearest you. Returns x, y and the next point after it.
function N.rf_ahead(pts, u, dir, s)
    local k = math.max(1, math.min(#pts - 1, math.floor(u)))
    local f = math.max(0, math.min(1, u - k))
    local x, y = pts[k].x + f * (pts[k + 1].x - pts[k].x), pts[k].y + f * (pts[k + 1].y - pts[k].y)
    local j = dir > 0 and math.floor(u + 1e-6) + 1 or math.ceil(u - 1e-6) - 1
    while j >= 1 and j <= #pts do
        local q = pts[j]
        local seg = math.sqrt((q.x - x) ^ 2 + (q.y - y) ^ 2)
        if seg >= s then
            return x + (q.x - x) * s / seg, y + (q.y - y) * s / seg, j
        end
        s, x, y = s - seg, q.x, q.y
        j = j + dir
    end
    j = math.max(1, math.min(#pts, j))
    return pts[j].x, pts[j].y, j
end
-- back to the route after a fight / a seek: ahead by as far as you are off it
-- (about 45 degrees), 4..30y. Sets F.rejoin; returns the next point index.
function N.rf_rejoin(F, pts, m, dir)
    local u, _, _, h = N.rf_proj(pts, m.x, m.y)
    if h < 3 then F.rejoin = nil; return N.rf_nearest(pts, m) end
    local x, y, j = N.rf_ahead(pts, u, dir, math.max(4, math.min(30, h)))
    F.rejoin = {x = x, y = y, t = os.clock(), d = math.huge}
    return j
end
function N.rf_stop(why)
    local F = N.RF
    if not F.on then return false end
    F.on = false
    windower.ffxi.run(false)
    if F.move_was ~= nil then move_to_target = F.move_was; F.move_was = nil end   -- v6.97
    if F.wl_set and aa_whitelist_set then pcall(aa_whitelist_set, nil) end
    -- v8.44 (12-29 00:48: "farm nm:Adze stopped (Adze is dead)" then "pop farm Glavoid
    -- Shell stopped (//aa stop)"): the aa stop sent here ended the pop farm around it
    if N.PF and N.PF.on then N.PF.keep_t = os.clock() + 3 end
    -- v9.08 (Mark, 12-29 15:21: "its stuck taking hits from Vermes Carnium,, while trying to go to
    -- the next step"): the Glavoid step ended 0.3 s into the fight with the Vermes Carnium on you
    -- (15:20:52) and its aa stop ended that fight too -- AA stood there being hit. Not while one is on
    if not N.DEFEND then windower.send_command('aa stop') end
    if F.reply then F.reply(string.format('%s: farm %s stopped (%s) -- %d mob%s, %d lap%s.', my_name(), F.name, why or 'aa farm stop',
        F.kills or 0, (F.kills or 0) == 1 and '' or 's', F.laps or 0, (F.laps or 0) == 1 and '' or 's')) end
    return true
end
function N.rf_loop(F)
    local idle_since, last_busy, pts, i, dir = nil, nil, nil, nil, 1
    local prog_t, prog_d, travel_tries, wrong_since = os.clock(), math.huge, 0, nil
    while N.RF == F and F.on do
        coroutine.sleep(0.25)
        while N.DEFEND and N.RF == F and F.on do   -- v8.91: fighting what attacked you: the walk waits
            if F.running then windower.ffxi.run(false); F.running = false end
            coroutine.sleep(0.5)
            prog_t, prog_d = os.clock(), math.huge
            if F.ap_t then F.ap_t = os.clock() end
            if F.hw_t then F.hw_t = os.clock() end
        end
        if not (N.RF == F and F.on) then break end
        local m = windower.ffxi.get_mob_by_target('me')
        if F.nm and m and os.clock() >= (F.nm.next or 0) then   -- v7.07: aa farm <NM name>
            F.nm.next = os.clock() + 2
            local ok, done = pcall(N.nm_tick, F, m)
            if ok and done then N.rf_stop(F.nm.name .. ' is dead'); break end
        end
        if m and os.clock() >= (F.rs_next or 0) then   -- v7.11: respawn times
            F.rs_next = os.clock() + 2
            local ok, err = pcall(N.rs_tick, F, m)
            if not ok and tostring(err) ~= F.rs_err then F.rs_err = tostring(err); dbg('farm: respawn tracker error: ' .. tostring(err)) end   -- v7.38
        end
        if F.hold_done and pts and m and m.x then F.hold_done = nil; i = N.rf_nearest(pts, m) end
        -- v8.77 (Mark: "then timed out inside abyssea, and didn't warp out"): visitant status ran
        -- out at 04:59:40, Abyssea put you out in Tahrongi Canyon -- and the farm walked on for an
        -- hour toward the Abyssea spot (1133y). Out of the route's zone: this farm ends (the pop
        -- farm works out the way back in)
        if pts and F.pts_zone and zone_id() ~= F.pts_zone then
            if N.PF and N.PF.on then N.rf_stop('left ' .. zname(F.pts_zone) .. ' (now in ' .. zname(zone_id()) .. ')'); break end
            pts, F.approach = nil, nil
        end
        if F.approach and m and m.x then   -- v8.77: 90 s with no headway on the way to the route -> give it up
            local fin = F.approach[#F.approach]
            local d = fin and math.sqrt((fin.x - m.x) ^ 2 + (fin.y - m.y) ^ 2) or 0
            if not F.hw_d or d < F.hw_d - 10 then F.hw_d, F.hw_t = d, os.clock() end
            if last_busy then F.hw_t = math.max(F.hw_t or 0, os.clock() - 30) end
            if os.clock() - (F.hw_t or os.clock()) > 90 then
                N.rf_stop(string.format('no headway for 90 s on the way (%dy left)', d)); break
            end
        end
        local R = N.RT
        if R.run and R.run.name == F.name and F.travel then
            -- v7.04 (Mark, 12-27: "when doing '//aa farm serra1' the goal would be
            -- 1. use path to get to serra1 route 2. begin farming serra1 route"):
            -- the trip there has landed and started walking the route -- the farm
            -- takes over from here (it used to walk the whole route first)
            N.rt_stop(true)
            F.travel, pts = nil, nil
            send('aa pull roam')   -- the trip's warps stopped AA's loop
            F.phase = 'at the route'
        elseif R.run or R.resume then
            F.phase = 'getting to the route'
        elseif not m or not tonumber(m.x) then
            F.phase = 'waiting'
        else
            if not pts then
                pts = N.rf_leg(F)
                F.pts_zone, F.hw_d, F.hw_t = pts and zone_id() or nil, nil, nil   -- v8.77
                if pts then
                    if F.trust_zone ~= zone_id() then   -- v7.10: Trusts first, once per zone
                        F.trust_zone = zone_id()
                        F.phase = 'calling Trusts'
                        N.trust_gate(F.ctx)
                        m = windower.ffxi.get_mob_by_target('me') or m
                    end
                    i = N.rf_nearest(pts, m)
                    dir = (i >= #pts) and -1 or 1
                    wrong_since = nil
                    -- v7.04: away from the route: the PlayerNav mesh way to the spot on
                    -- it nearest you first (straight there when there's no mesh)
                    local _, fx, fy, h = N.rf_proj(pts, m.x, m.y)
                    F.approach = nil
                    if h > 8 then
                        local w = N.mesh_detour({x = fx, y = fy}, 'to the route', true)
                        F.approach = (w and #w > 0) and w or {{x = fx, y = fy}}
                        F.ap_i, F.ap_t, F.ap_d = 1, os.clock(), math.huge
                        -- v8.50 (Mark, 12-29: "getting stuck on ledge/rock.. there was no attempt to go
                        -- around it"): the mesh found no way from where you stood (01:23:09, next to
                        -- Muscaliet's ???) and AA ran straight -- now it asks the mesh again every 3 s
                        -- on the way, and when it stops getting closer
                        F.ap_straight = not (w and #w > 0) and h > 20 and {x = fx, y = fy, n = 0} or nil
                        F.ap_retry = os.clock() + 3
                        if F.reply then F.reply(string.format('%s: farm %s -- getting to the route first: %dy away, %s.', my_name(), F.name,
                            math.floor(h + 0.5), (w and #w > 0) and (#w .. ' leg' .. (#w == 1 and '' or 's') .. ' on the PlayerNav mesh') or 'straight there')) end
                    end
                end
            end
            if not pts then
                -- not in a zone of the route: aa nav <route> (3 tries)
                wrong_since = wrong_since or os.clock()
                if travel_tries == 0 or os.clock() - wrong_since > 120 then
                    if travel_tries >= 3 then N.rf_stop('could not get to the route'); break end
                    travel_tries, wrong_since = travel_tries + 1, os.clock()
                    F.phase = 'going to the route'
                    F.travel = true   -- v7.04
                    pcall(N.rt_go, F.name, F.ctx)
                end
            else
                local busy, bid = N.rf_busy(F)
                -- a whitelisted mob AA won't pull (out of reach, behind a wall):
                -- after 10 s of nothing happening, walk on and leave it for 60 s
                if bid then
                    if F.wait_id ~= bid then F.wait_id, F.wait_t = bid, os.clock()
                    elseif os.clock() - F.wait_t > 10 then
                        F.skip = F.skip or {}
                        F.skip[bid] = os.clock() + 60
                        F.wait_id = nil
                        busy = nil
                    end
                else
                    F.wait_id = nil
                end
                if busy then
                    -- v8.52 (Mark, 12-29: "its went to #1 and then is not walking to it"): held
                    -- 10 s on the way to the route -- why, in chat
                    F.busy_t = F.busy_t or os.clock()
                    -- v8.67 (Mark, 12-29 03:19: "it says it's going to go to conflux 1, but just stands
                    -- there"): "status 4" = a menu still open (the Conflux Surveyor's: AA's closing answer
                    -- was ignored) -- after 6 s AA presses Escape, as you would, and releases it
                    if busy == 'status 4' and os.clock() - F.busy_t > 6 and os.clock() - (F.esc_t or 0) > 5 then
                        F.esc_t = os.clock()
                        windower.send_command('setkey escape down; wait 0.15; setkey escape up')
                        if N.menu_release_last then coroutine.schedule(function() pcall(N.menu_release_last, 'status 4 (menu left open)') end, 1) end
                        if F.reply then F.reply(my_name() .. ': a menu was still open -- closed it (Escape).') end
                    end
                    if F.approach and os.clock() - F.busy_t > 10 and F.busy_said ~= busy then
                        F.busy_said = busy
                        if F.reply then F.reply(string.format('%s: farm %s -- not walking yet: %s.', my_name(), F.name, tostring(busy))) end
                    end
                    if F.running then windower.ffxi.run(false); F.running = false end
                    if not last_busy and busy == 'fighting' then F.fights = (F.fights or 0) + 1 end
                    if busy == 'fighting' then F.in_fight = true end
                    last_busy, idle_since = busy, nil
                    F.phase = busy
                else
                    F.busy_t, F.busy_said = nil, nil
                    if last_busy then
                        idle_since = idle_since or os.clock()
                        if os.clock() - idle_since < 3 then
                            F.phase = 'after the fight'
                        else
                            if F.in_fight then F.kills = (F.kills or 0) + 1; F.in_fight = false end
                            last_busy = nil
                            i = N.rf_rejoin(F, pts, m, dir)   -- v7.01: back to the route ahead, same way as before
                            prog_t, prog_d = os.clock(), math.huge
                        end
                    end
                    -- v8.51: on the farm's route (not walking to it) -- no Sneak / Invisible (N.st_check)
                    F.in_area = (pts ~= nil) and not F.approach and zone_id() == (F.zone_here or zone_id())
                    -- v7.04: still getting to the route
                    -- v7.25 (Mark, 12-27: "once on the farming area and actively farming
                    -- mobs/NMS, only stealth if stealth command was sent"): aa farm <x>
                    -- stealth -- the route's mobs that would aggro (not the ones farmed)
                    if F.st_farm and not last_busy and not F.approach then
                        -- in the farm area: only with "stealth", never stops the farm,
                        -- not for the mobs being farmed
                        if not F.st_skip then
                            local skip = {}
                            for _, n in ipairs(F.wl_list or {}) do skip[tostring(n):lower()] = true end   -- v9.04
                            for _, n in ipairs(F.wl_names or {}) do skip[tostring(n):lower()] = true end
                            for _, n in ipairs((aa_mob_whitelist and aa_mob_whitelist()) or {}) do skip[tostring(n):lower()] = true end
                            if F.nm then skip[F.nm.name:lower()] = true end
                            if F.mobf then skip[F.mobf.name:lower()] = true end
                            F.st_skip = skip
                        end
                        F.stj2 = F.stj2 or {}
                        if N.stealth_jit_now(F.stj2, F.ctx, true, N.st_ahead(pts, i, dir), F.st_skip) then end
                        m = windower.ffxi.get_mob_by_target('me') or m
                    end
                    if F.approach and not last_busy then   -- v7.26: getting to the route: as mobs come up
                        F.stj = F.stj or {}
                        local st0 = os.clock()
                        -- v9.04 (Mark, 12-29 15:00: "why did it just use a pot to hide from a cockatrice that it
                        -- was farming?"): on the way to the next Cluckatrice (15:00:10) the Prism Powder was for
                        -- the Cluckatrice -- the mobs being farmed are never hidden from
                        if not F.st_skip_a then
                            local skip = {}
                            for _, n in ipairs(F.wl_list or {}) do skip[tostring(n):lower()] = true end
                            for _, n in ipairs(F.wl_names or {}) do skip[tostring(n):lower()] = true end
                            for _, n in ipairs((aa_mob_whitelist and aa_mob_whitelist()) or {}) do skip[tostring(n):lower()] = true end
                            if F.nm then skip[F.nm.name:lower()] = true end
                            if F.mobf then skip[F.mobf.name:lower()] = true end
                            F.st_skip_a = skip
                        end
                        if N.stealth_jit_now(F.stj, F.ctx, F.force, N.st_ahead(F.approach, F.ap_i), F.st_skip_a) == 'stop' then
                            N.rf_stop('not safe without Sneak / Invisible'); break
                        end
                        -- v8.77 (Mark, 12-29 06:14: "script got me stuck, and never recovered"): this set
                        -- the stuck timer to "now" on every pass, so a stall on the way to the route was
                        -- never seen (an hour at "208y to go, leg 1 of 8"). Only the time a pot took counts
                        if os.clock() - st0 > 0.3 then F.ap_t = (F.ap_t or os.clock()) + (os.clock() - st0) end
                        m = windower.ffxi.get_mob_by_target('me') or m
                    end
                    if F.approach and not last_busy and N.PF and N.PF.on == true and os.clock() >= (F.spare_t or 0) then
                        F.spare_t = os.clock() + 1   -- v8.96: an NM whose item you hold near the way: round it
                        local mb = N.pf_spare_near(F.approach, F.ap_i, m, 60, 35)
                        F.spare_seen = F.spare_seen or {}
                        if mb and not F.spare_seen[mb.id] then
                            F.spare_seen[mb.id] = true
                            if F.running then windower.ffxi.run(false); F.running = false end
                            local goal = F.approach[#F.approach]
                            local w = N.way_around(m, goal, mb, 35)
                            m = windower.ffxi.get_mob_by_target('me') or m
                            if w then
                                F.approach, F.ap_i, F.ap_t, F.ap_d = w, 1, os.clock(), math.huge
                                N.pf_say(N.PF, string.format('%s is up near the way -- going round it (you have what it drops; killing it now would mean waiting for it later).', mb.name))
                            else
                                N.pf_say(N.PF, string.format('%s is up near the way and there is no way round it -- going on carefully.', mb.name))
                            end
                        end
                    end
                    if F.approach and not last_busy then
                        local q = F.approach[F.ap_i]
                        local qd = q and math.sqrt((q.x - m.x) ^ 2 + (q.y - m.y) ^ 2)
                        if q and qd < 1.5 then
                            F.ap_i, F.ap_t, F.ap_d = F.ap_i + 1, os.clock(), math.huge
                            q = F.approach[F.ap_i]
                            qd = q and math.sqrt((q.x - m.x) ^ 2 + (q.y - m.y) ^ 2)
                        end
                        if q and qd < F.ap_d - 0.5 then F.ap_d, F.ap_t = qd, os.clock() end
                        local S0 = F.ap_straight   -- v8.50: running straight: the mesh asked again
                        if q and S0 and S0.n < 10 and qd > 8 and (os.clock() >= (F.ap_retry or 0) or os.clock() - F.ap_t > 2) then
                            S0.n, F.ap_retry = S0.n + 1, os.clock() + 3
                            windower.ffxi.run(false)
                            local w2 = N.mesh_detour({x = S0.x, y = S0.y}, 'to the route (again)', true)
                            m = windower.ffxi.get_mob_by_target('me') or m
                            if w2 and #w2 > 0 then
                                F.approach, F.ap_i, F.ap_t, F.ap_d, F.ap_straight = w2, 1, os.clock(), math.huge, nil
                                if F.reply then F.reply(string.format('%s: farm %s -- found the way round now: %d leg%s on the PlayerNav mesh.', my_name(), F.name, #w2, #w2 == 1 and '' or 's')) end
                                q = F.approach[1]
                                qd = math.sqrt((q.x - m.x) ^ 2 + (q.y - m.y) ^ 2)
                            end
                        end
                        -- v8.66 (Mark, 12-29 03:16: "shadow is stuck on geometry"): stuck 6 s on the
                        -- walk to the route, far from it, the farm walk took over and ran straight at
                        -- a route point 500y off. Now: a side step, the mesh asked again from here, and
                        -- on with the new way (5 times at most)
                        local fin = F.approach and F.approach[#F.approach]
                        -- v8.76 (Mark, 12-29 03:52: "the nav for it was messed up some.. it wasnt finding
                        -- it" -- 03:50:02 "206y to go", 03:50:32 "255y to go", leg 1 of 9 both times): the
                        -- way still left is measured every 3 s; 15y more than its best (after a fight
                        -- dragged you off, say) -> a new way from here, as when stuck
                        local wrongway = false
                        if q and fin and os.clock() >= (F.ap_chk or 0) then
                            F.ap_chk = os.clock() + 3
                            local rem, px, py = 0, m.x, m.y
                            for k2 = F.ap_i, #F.approach do
                                local p2 = F.approach[k2]
                                rem = rem + math.sqrt((p2.x - px) ^ 2 + (p2.y - py) ^ 2); px, py = p2.x, p2.y
                            end
                            if not F.ap_rem or rem < F.ap_rem then F.ap_rem = rem
                            elseif rem > F.ap_rem + 15 then
                                wrongway = true
                                dbg(string.format('farm: the way to the route got longer (%dy, was %dy) -- a new way from here.', rem, F.ap_rem))
                                F.ap_rem = nil
                            end
                        end
                        if q and (wrongway or os.clock() - F.ap_t > 6) and fin and math.sqrt((fin.x - m.x) ^ 2 + (fin.y - m.y) ^ 2) > 20 and (F.ap_replans or 0) < 8 then
                            F.ap_replans = (F.ap_replans or 0) + 1
                            if F.ap_replans >= 2 and not wrongway then   -- v9.09: again: the full unstick
                                if F.reply then F.reply(string.format('%s: farm %s -- stuck again; trying ways round (back, angles, 8-20y right / left).', my_name(), F.name)) end
                                N.unstick(q, 'farm ' .. tostring(F.name))
                            else
                                N.go_around(q.x, q.y, F.ap_replans)   -- v8.68: on past it at an angle, not back
                            end
                            windower.ffxi.run(false)
                            local w3 = N.mesh_detour({x = fin.x, y = fin.y, z = fin.z}, 'to the route (stuck, again)', true)
                            m = windower.ffxi.get_mob_by_target('me') or m
                            if w3 and #w3 > 0 then
                                F.approach, F.ap_i, F.ap_t, F.ap_d, F.ap_rem = w3, 1, os.clock(), math.huge, nil
                                if F.reply then F.reply(string.format('%s: farm %s -- stuck on the way; a new way round: %d leg%s.', my_name(), F.name, #w3, #w3 == 1 and '' or 's')) end
                            else
                                F.ap_t, F.ap_d = os.clock(), math.huge
                            end
                            q = F.approach[F.ap_i]
                            qd = q and math.sqrt((q.x - m.x) ^ 2 + (q.y - m.y) ^ 2)
                        end
                        if not q or os.clock() - F.ap_t > 6 then   -- there (or stuck: the farm walk takes over)
                            F.ap_straight, F.ap_replans = nil, nil
                            F.approach, F.stealth = nil, nil
                            i = N.rf_nearest(pts, m)
                            prog_t, prog_d = os.clock(), math.huge
                        else
                            windower.ffxi.run(q.x - m.x, q.y - m.y)
                            F.running = true
                            F.phase = string.format('getting to the route (leg %d of %d, %.0fy)', F.ap_i, #F.approach, qd)
                            if os.clock() - (F.ap_said or 0) > 30 and F.reply then   -- v8.70: where it is going, every 30 s
                                F.ap_said = os.clock()
                                local fin2 = F.approach[#F.approach]
                                local left = 0
                                local px, py = m.x, m.y
                                for k2 = F.ap_i, #F.approach do
                                    local p2 = F.approach[k2]
                                    left = left + math.sqrt((p2.x - px) ^ 2 + (p2.y - py) ^ 2); px, py = p2.x, p2.y
                                end
                                F.reply(string.format('%s: farm %s -- on the way, %dy to go to (%d, %d) (leg %d of %d).', my_name(), F.name,
                                    math.floor(left + 0.5), math.floor(fin2.x + 0.5), math.floor(fin2.y + 0.5), F.ap_i, #F.approach))
                            end
                        end
                    end
                    -- v6.92: a whitelisted mob off the route (up to farm_reach): go get it
                    local seeking = false
                    if not last_busy and not F.approach then
                        local sm, sd, direct = N.rf_seek(F, pts, m)
                        -- v7.40 (Mark, 12-27: "shadow is running back and forth on the
                        -- same boardwalk"): a mob at the edge of sight (49.5y) kept
                        -- dropping out and in -- the farm turned back each time. Now it
                        -- keeps going to where it was last seen for 20 s.
                        if sm then F.seek_last = {id = sm.id, x = sm.x, y = sm.y, t = os.clock()}
                        elseif F.seek_last and os.clock() - F.seek_last.t < 20
                           and not (F.skip and (F.skip[F.seek_last.id] or 0) > os.clock()) then
                            local L = F.seek_last
                            if (L.x - m.x) ^ 2 + (L.y - m.y) ^ 2 < 16 then F.seek_last = nil   -- there, and it isn't
                            else
                                sm = {id = L.id, x = L.x, y = L.y, name = 'last seen'}
                                sd = math.sqrt((L.x - m.x) ^ 2 + (L.y - m.y) ^ 2)
                            end
                        end
                        if sm then
                            if direct then   -- v6.95: AA's own target: no detour along the route
                                if F.seek_id ~= sm.id then F.seek_t0 = nil end
                                F.seek_id = F.seek_id == sm.id and F.seek_id or nil
                                F.seek_direct = sm.id
                            end
                            -- v6.93 (Mark, 12-26: "stop on the part of the path that is
                            -- perpendicular and closest to the mob, and only THEN go off the
                            -- path as needed to pull the mob"): along the route to the spot
                            -- on it nearest the mob, then straight to the mob
                            local uf, fx, fy = N.rf_proj(pts, sm.x, sm.y)
                            local up = N.rf_proj(pts, m.x, m.y)
                            local tx, ty, what
                            if F.seek_id ~= sm.id then F.seek_off = false end
                            if direct then F.seek_off = true end
                            -- at the foot (or as near as the route gets): off the route from
                            -- here on, for this mob
                            if F.seek_off or math.sqrt((fx - m.x) ^ 2 + (fy - m.y) ^ 2) <= 2 or math.abs(uf - up) < 0.05 then
                                F.seek_off = true
                                tx, ty, what = sm.x, sm.y, 'off the route'
                            elseif uf > up then
                                local k = math.floor(up + 0.02) + 1
                                if k >= uf then tx, ty = fx, fy else tx, ty = pts[k].x, pts[k].y end
                                what = 'along the route first'
                            else
                                local k = math.ceil(up - 0.02) - 1
                                if k <= uf or k < 1 then tx, ty = fx, fy else tx, ty = pts[k].x, pts[k].y end
                                what = 'along the route first'
                            end
                            local gd = math.sqrt((tx - m.x) ^ 2 + (ty - m.y) ^ 2)
                            if F.seek_id ~= sm.id or F.seek_what ~= what then
                                if F.seek_id ~= sm.id or not F.seek_t0 then F.seek_t0 = os.clock() end
                                F.seek_id, F.seek_what, F.seek_t, F.seek_d = sm.id, what, os.clock(), math.huge
                            end
                            local gk = what == 'off the route' and sd or (uf > up and uf - up or up - uf) * 1000 + gd
                            if gk < F.seek_d - 0.5 then F.seek_d, F.seek_t = gk, os.clock() end
                            if os.clock() - F.seek_t > (direct and 10 or 6) or os.clock() - F.seek_t0 > 90 then   -- can't get closer: leave it 60 s
                                F.skip = F.skip or {}
                                F.skip[sm.id] = os.clock() + 60
                                F.seek_id, F.seek_t0 = nil, nil
                            else
                                seeking = true
                                if os.clock() < (N.RF_HOLD or 0) then   -- v6.99: a /ra or spell is going off
                                    windower.ffxi.run(false)
                                    F.seek_t = os.clock()
                                elseif mv and mv.active and os.clock() - (mv.last or 0) < 3 then   -- v7.11: AA is running at it itself
                                    F.seek_t = os.clock()
                                elseif gd > 0.3 then   -- v7.11: round walls on the mesh
                                    -- v7.31: not moving 2 s running: back along the way you came, the way again
                                    if os.clock() - (F.ch_t or 0) >= 1 then
                                        if F.ch_x and F.running and (m.x - F.ch_x) ^ 2 + (m.y - F.ch_y) ^ 2 < 0.09 then F.ch_n = (F.ch_n or 0) + 1 else F.ch_n = 0 end
                                        F.ch_x, F.ch_y, F.ch_t = m.x, m.y, os.clock()
                                        if F.ch_n >= 2 then
                                            F.ch_n = 0
                                            -- v8.94 (Mark, 12-29 14:10: "shadow is running back and forth trying to get
                                            -- to the efts, which are straight South"): wedged at (345.5, -348.2) 20+
                                            -- times, the same way each time. The same spot again: the turns go
                                            -- wider (1.5y, 3y, 4.5y out from the corner)
                                            if F.wedge and (m.x - F.wedge.x) ^ 2 + (m.y - F.wedge.y) ^ 2 < 9 then
                                                F.wedge_off = math.min((F.wedge_off or 1.5) + 1.5, 4.5)
                                                dbg(string.format('farm chase: wedged at (%.1f, %.1f) again -- turns %.1fy wider of the corner now.', m.x, m.y, F.wedge_off))
                                            end
                                            F.wedge = {x = m.x, y = m.y}
                                            N.wedge_note(m.x, m.y, 'farm chase')   -- v8.95: kept for good
                                            if aa_trail_back(5, 'farm chase') then F.cpath, F.cpath_t, F.seek_t = nil, 0, os.clock() end
                                            m = windower.ffxi.get_mob_by_target('me') or m
                                            F.ch_x, F.ch_y, F.ch_t = m.x, m.y, os.clock()
                                        end
                                    end
                                    local P = F.cpath
                                    if (not P or (P.gx - tx) ^ 2 + (P.gy - ty) ^ 2 > 36) and os.clock() - (F.cpath_t or 0) > 3 then
                                        F.cpath_t = os.clock()
                                        local w = aa_mesh_way(tx, ty, 'farm chase')
                                        -- v8.94: turns pushed out from the corner (no cutting inside it)
                                        if w and #w > 1 then w = N.corner_out(w, m, F.wedge_off or 1.5) end
                                        F.cpath = w and {pts = w, i = 1, gx = tx, gy = ty} or nil
                                        P = F.cpath
                                        m = windower.ffxi.get_mob_by_target('me') or m
                                    end
                                    local q = P and P.pts[P.i]
                                    -- v7.31: the first point (onto the mesh off a wall) within 0.6y
                                    while q and (q.x - m.x) ^ 2 + (q.y - m.y) ^ 2 < (P.i == 1 and 0.36 or 2.25) do P.i = P.i + 1; q = P.pts[P.i]; F.seek_t = os.clock() end
                                    if q then
                                        -- v8.94: at the point itself -- the 2.5y look-ahead (v7.14) cut the corner
                                        -- on the inside and wedged you there (Mark: no corner smoothing)
                                        windower.ffxi.run(q.x - m.x, q.y - m.y)
                                    else windower.ffxi.run(tx - m.x, ty - m.y) end
                                end
                                F.running = true
                                F.phase = string.format('going to %s (%.0fy, %s)', tostring(sm.name), sd, what)
                            end
                        elseif F.seek_id then
                            F.seek_id, F.seek_t0 = nil, nil
                            i = N.rf_rejoin(F, pts, m, dir)   -- gone / pulled: back to the route ahead (v7.01)
                            prog_t, prog_d = os.clock(), math.huge
                        end
                    end
                    if seeking then F.rejoin = nil end
                    local rj = not last_busy and not seeking and F.rejoin
                    if rj then   -- v7.01: slanting back to the route ahead
                        local dx, dy = rj.x - m.x, rj.y - m.y
                        local d = math.sqrt(dx * dx + dy * dy)
                        if d < 1.5 then F.rejoin = nil
                        else
                            if d < rj.d - 0.5 then rj.d, rj.t = d, os.clock() end
                            if os.clock() - rj.t > 4 then F.rejoin = nil   -- can't get there: the route points
                            else
                                windower.ffxi.run(dx, dy)
                                F.running = true
                                F.phase = string.format('back to the route ahead (%.0fy)', d)
                            end
                        end
                        prog_t, prog_d = os.clock(), math.huge
                    end
                    -- v7.11: everything farmed here is dead: wait at the next one's spot
                    local H = F.hold
                    -- v7.68: the NM's window is open and the placeholder isn't due for a while: look at the NM's own spot
                    do local ok, NP = pcall(N.nm_patrol, F, H, m); if ok and NP then H = NP end end
                    -- v7.39 (Mark, 12-27: "when I restart the farm now, its trying to
                    -- walk through a wall"): the middle between the spots was in a
                    -- wall (no mesh there) -- wait at the farm route's point (walkable,
                    -- on the mesh way between the spots) that has every spot nearest
                    if H and H.id == 'slot' and not H.fixed and pts and #pts > 0 then
                        H.fixed = true
                        local best, bx, by
                        for _, p in ipairs(pts) do
                            local far = 0
                            for _, w in pairs(F.rs and F.rs.watch or {}) do
                                if w.x then far = math.max(far, math.sqrt((w.x - p.x) ^ 2 + (w.y - p.y) ^ 2)) end
                            end
                            if not best or far < best then best, bx, by = far, p.x, p.y end
                        end
                        if best and best <= 48 then
                            H.x, H.y, H.planned, H.there = bx, by, nil, nil
                            dbg(string.format('farm: waiting point between the spots: (%.0f, %.0f) on the route, every spot within %.0fy.', bx, by, best))
                        end
                    end
                    if H and not last_busy and not seeking and not F.approach then
                        F.rejoin = nil
                        local hd = math.sqrt((H.x - m.x) ^ 2 + (H.y - m.y) ^ 2)
                        if hd > 3 and not H.there then
                            if not H.planned then
                                H.planned = true
                                H.path, H.pi, H.bd, H.bt = aa_mesh_way(H.x, H.y, 'to the respawn spot'), 1, math.huge, os.clock()
                                if H.path and #H.path > 1 then H.path = N.corner_out(H.path, m, F.wedge_off or 1.5) end   -- v8.94
                                -- v7.39: no way there on the mesh: not straight at a wall
                                if not H.path and H.id == 'slot' then H.there = true end
                            end
                            local q = H.path and H.path[H.pi]
                            while q and (q.x - m.x) ^ 2 + (q.y - m.y) ^ 2 < 2.25 do H.pi = H.pi + 1; q = H.path[H.pi]; H.bd, H.bt = math.huge, os.clock() end
                            q = q or {x = H.x, y = H.y}
                            local qd = math.sqrt((q.x - m.x) ^ 2 + (q.y - m.y) ^ 2)
                            if qd < H.bd - 0.5 then H.bd, H.bt = qd, os.clock() end
                            if os.clock() - H.bt > 6 then H.there = true end   -- can't get closer: wait here
                            -- v8.94: at the point itself, not 2.5y ahead (that cut the corner)
                            windower.ffxi.run(q.x - m.x, q.y - m.y)
                            F.running = true
                            F.phase = string.format("to %s's spawn spot (%.0fy) -- it respawns %s %s", tostring(H.name), hd,
                                H.est and 'within' or 'in', mmss(H.t - os.clock()))
                        else
                            H.there = true
                            -- v7.38: 2 min past its time at the spot and nothing: look for it
                            if H.id ~= 'slot' and H.t and os.clock() > H.t + 120 and F.rs and F.rs.died then
                                F.rs.died[H.id], F.rs.est[H.id] = nil, nil
                                pcall(N.rs_mark, H.id, nil)
                                F.hold, F.hold_done = nil, true
                            end
                            if F.running then windower.ffxi.run(false); F.running = false end
                            F.phase = string.format('waiting for %s to respawn -- %s%s', tostring(H.name), H.est and 'at most ' or '', mmss(H.t - os.clock()))
                        end
                        if os.clock() >= (F.hold_said or 0) then   -- a line every minute
                            F.hold_said = os.clock() + 60
                            local wt = F.nm and N.nm_win_txt and N.nm_win_txt(F.nm) or ''   -- v7.68: the NM's window too
                            if F.reply then F.reply(string.format('%s: farm %s -- %s%s.', my_name(), F.name, F.phase, wt)) end
                        end
                    end
                    -- v7.79 (Mark, 12-28: "shadow is running back and forth like 2 yalms... is
                    -- that necesarry? That activity looks kinda botty"): a route whose points
                    -- are all within 12y of each other (one camp spot: Hovering Hotpot) isn't
                    -- walked -- AA stands on it and waits (walks back when 4y+ off it)
                    local small = N.farm_small(pts)
                    if small and not last_busy and not seeking and not F.rejoin and not F.approach and not F.hold then
                        local sd = math.sqrt((small.x - m.x) ^ 2 + (small.y - m.y) ^ 2)
                        if sd > 4 then
                            windower.ffxi.run(small.x - m.x, small.y - m.y)
                            F.running = true
                        elseif F.running then
                            windower.ffxi.run(false); F.running = false
                        end
                        prog_t, prog_d = os.clock(), math.huge
                        F.phase = 'at the camp spot -- waiting for a target'
                    elseif not last_busy and not seeking and not F.rejoin and not F.approach and not F.hold then
                        local p = pts[i]
                        if not p.mesh and not p.det_chk then   -- v8.86: a way round a corner kept for this leg
                            p.det_chk = true
                            local w = N.rtdet_get(p, m)
                            if w then
                                for k = 1, #w do
                                    if dir > 0 then table.insert(pts, i + k - 1, w[k]) else table.insert(pts, i + 1, w[k]) end
                                end
                                if dir < 0 then i = i + #w end
                                p.mesh_tried = true
                                dbg(string.format('farm: kept way round the corner to (%.0f, %.0f): %d points', p.x, p.y, #w))
                                p = pts[i]
                            end
                        end
                        local dx, dy = p.x - m.x, p.y - m.y
                        local d = math.sqrt(dx * dx + dy * dy)
                        if d < 1.5 then
                            i = i + dir
                            if i > #pts or i < 1 then
                                dir = -dir
                                i = math.max(1, math.min(#pts, i + 2 * dir))
                                F.laps = (F.laps or 0) + 1
                            end
                            prog_t, prog_d = os.clock(), math.huge
                        else
                            if d < prog_d - 0.5 then prog_t, prog_d = os.clock(), d end
                            -- v8.86: stuck -- the mesh way round first (pushed out from the corner, kept);
                            -- the angle tries only when the mesh has no way
                            local mw
                            if os.clock() - prog_t > 3 and not p.mesh_tried and not p.mesh then
                                p.mesh_tried = true
                                N.wedge_note(m.x, m.y, 'farm route')   -- v8.95
                                mw = N.mesh_detour(p, 'stuck', true)
                                if mw and #mw > 1 then mw = N.corner_out(mw, m, 1.5); N.rtdet_save(p, mw) else mw = nil end
                            end
                            if mw then
                                for k = 1, #mw - 1 do
                                    local q = {x = mw[k].x, y = mw[k].y, mesh = true}
                                    if dir > 0 then table.insert(pts, i + k - 1, q) else table.insert(pts, i + 1, q) end
                                end
                                if dir < 0 then i = i + #mw - 1 end
                                prog_t, prog_d = os.clock(), math.huge
                            elseif os.clock() - prog_t > 3 and (p.ga or 0) >= 2 and not p.unst then   -- v9.09: the full unstick
                                p.unst = true
                                N.unstick(p, 'farm route')
                                prog_t, prog_d = os.clock(), math.huge
                            elseif os.clock() - prog_t > 3 and (p.ga or 0) < 2 then   -- v8.68: stuck -- round it at an angle
                                p.ga = (p.ga or 0) + 1
                                N.go_around(p.x, p.y, p.ga)
                                prog_t, prog_d = os.clock(), math.huge
                            elseif os.clock() - prog_t > 4 then   -- stuck
                                local w = not p.mesh_tried and N.mesh_detour(p, 'stuck', true)   -- v7.02: the way round on the mesh (v7.08: sliced)
                                p.mesh_tried = true
                                if w and #w > 1 then
                                    for k = 1, #w - 1 do
                                        local q = {x = w[k].x, y = w[k].y, mesh = true}
                                        if dir > 0 then table.insert(pts, i + k - 1, q) else table.insert(pts, i + 1, q) end
                                    end
                                    if dir < 0 then i = i + #w - 1 end
                                else
                                    i = math.max(1, math.min(#pts, i + dir))   -- try the next point
                                end
                                prog_t, prog_d = os.clock(), math.huge
                            end
                            windower.ffxi.run(dx, dy)
                            F.running = true
                        end
                        F.phase = string.format('walking point %d of %d (%s)', i, #pts, dir > 0 and 'out' or 'back')
                    end
                end
            end
        end
    end
    if F.running then windower.ffxi.run(false) end
end
-- v8.68 (Mark, 12-29 03:31: "when shadow gets stuck.. it runs the opposite way... instead
-- is should try to work around the object left or right a bit"): stuck -> run on at an
-- angle past the object (50 deg right, then left, 80, 110 ...), still heading the way you
-- want to go, then straight at it again. In a coroutine.
N.GA_ANG = {50, -50, 80, -80, 110, -110}
-- v8.86 (Mark, 12-29 11:13: "its having a lot of trouble navigating at J-10, trying to make it
-- west around the corner while farming efts ... it needs to go just a little more north to make
-- it around that corner"): every lap the farm route's straight leg to (331, -349) hit the
-- corner (11:08:44, 11:11:07), lost ~10 s on the angle tries, then took the mesh way round.
-- Now: (1) the mesh way first when a route leg is stuck; (2) its turning points pushed 1.5y
-- out from the corner (away from the wall the turn goes round); (3) the way kept (learned,
-- ships with AA) and walked from the start the next time that leg comes up
function N.corner_out(w, from, off)
    off = off or 1.5
    local offf = type(off) == 'function' and off or nil   -- v8.95: per point
    local out = {}
    for k = 1, #w do
        local p = w[k]
        if offf then off = offf(p) or 0 end
        local a = (k == 1) and from or w[k - 1]
        local b = w[k + 1]
        local q = {x = p.x, y = p.y}
        if a and b and k < #w then
            local ux, uy = p.x - a.x, p.y - a.y
            local vx, vy = b.x - p.x, b.y - p.y
            local lu, lv = math.sqrt(ux * ux + uy * uy), math.sqrt(vx * vx + vy * vy)
            if lu > 0.5 and lv > 0.5 then
                ux, uy, vx, vy = ux / lu, uy / lu, vx / lv, vy / lv
                local ix, iy = vx - ux, vy - uy   -- toward the inside of the turn
                local li = math.sqrt(ix * ix + iy * iy)
                if li > 0.2 and off > 0 then q.x, q.y = p.x - ix / li * off, p.y - iy / li * off end
            end
        end
        out[k] = q
    end
    return out
end
-- v8.95 (Mark, 12-29 14:25: "anything learned about how to navigate better, more natural, or
-- avoid getting stuck.. should be saved, not lost, and usable by others"): a spot where a walk
-- wedged is kept (learned key wedge:<zone>:<x>,<y> = how far out the turns there go: 1.5y,
-- then 3y if it wedges there again). Every mesh way (chase, warp walks, NPC walks, route
-- legs) gets its turns near a kept spot pushed out that far from the start. Ships with AA
function N.wedge_spots(z)
    z = z or zone_id()
    local C = N.WEDGE_C
    if C and C.z == z and C.v == (N.WEDGE_V or 0) then return C.l end
    local l = {}
    local pre = 'wedge:' .. z .. ':'
    for k, v in pairs(N.learned or {}) do
        if type(k) == 'string' and k:sub(1, #pre) == pre then
            local x, y = k:sub(#pre + 1):match('^(%-?%d+),(%-?%d+)$')
            if x and tonumber(v) then l[#l + 1] = {x = tonumber(x), y = tonumber(y), w = tonumber(v), k = k} end
        end
    end
    N.WEDGE_C = {z = z, v = N.WEDGE_V or 0, l = l}
    return l
end
function N.wedge_near(p, r)
    local best
    for _, s in ipairs(N.wedge_spots()) do
        if (s.x - p.x) ^ 2 + (s.y - p.y) ^ 2 <= (r or 6) ^ 2 and (not best or s.w > best.w) then best = s end
    end
    return best
end
function N.wedge_note(x, y, why)
    if not N.learned then return end
    local now = os.clock()
    if N.WEDGE_LAST and (N.WEDGE_LAST.x - x) ^ 2 + (N.WEDGE_LAST.y - y) ^ 2 < 9 and now - N.WEDGE_LAST.t < 8 then return end
    N.WEDGE_LAST = {x = x, y = y, t = now}
    local s = N.wedge_near({x = x, y = y}, 3)
    local k = s and s.k or string.format('wedge:%d:%d,%d', zone_id(), math.floor(x + 0.5), math.floor(y + 0.5))
    local w = s and math.min(s.w + 1.5, 3) or 1.5
    if s and s.w >= 3 then return end
    N.learned[k] = w
    N.WEDGE_V = (N.WEDGE_V or 0) + 1
    pcall(save_learned)
    dbg(string.format('learned: wedged at (%.0f, %.0f) (%s) -- turns there %.1fy wider from now on, for everyone.', x, y, tostring(why), w))
end
function N.wedge_widen(w, from)
    if not (w and #w > 1) or #N.wedge_spots() == 0 then return w end
    local any = false
    for k = 1, #w - 1 do if N.wedge_near(w[k]) then any = true; break end end
    if not any then return w end
    local o = N.corner_out(w, from, function(p) local s = N.wedge_near(p); return s and s.w or 0 end)
    for k = 1, #o do for kk, vv in pairs(w[k]) do if kk ~= 'x' and kk ~= 'y' and o[k][kk] == nil then o[k][kk] = vv end end end
    return o
end
-- v9.09 (Mark, 12-29 16:29: "it got stuck again in abyssea tahrongi,, and never got out... can you
-- develop a more robust function for getting unstuck... trying different angles,, backing up and
-- trying 20 yalms to the right, or left.. and then saving what works so that the routes just get
-- better and better in the long run"). N.unstick(goal): from the spot you are stuck at --
--   0. a way that got you past this spot before (learned esc:<zone>:<x>,<y> = "x,y") first;
--   1. back 5y along the way you came;
--   2. probe points: 30 / 60 deg either side (8y), then 8 / 14 / 20y to the right and the left
--      of the line to the goal, a little back from the spot;
--   3. from each one: on toward the goal for 5 s -- past the spot (6y+) and 5y nearer the goal
--      than the spot was = it worked.
-- What worked is learned (and shipped): every mesh way that passes the spot later goes by that
-- point first; the spot is noted as a wedge spot too (turns there wider, v8.95)
function N.walk_to(x, y, tmax, near)
    local t0, best, bt = os.clock(), math.huge, os.clock()
    while os.clock() - t0 < (tmax or 6) do
        local m = windower.ffxi.get_mob_by_target('me')
        if not (m and m.x) then break end
        local d = math.sqrt((x - m.x) ^ 2 + (y - m.y) ^ 2)
        if d <= (near or 1.5) then windower.ffxi.run(false); return true, m end
        if d < best - 0.3 then best, bt = d, os.clock() elseif os.clock() - bt > 1.5 then break end
        windower.ffxi.run(x - m.x, y - m.y)
        coroutine.sleep(0.1)
    end
    windower.ffxi.run(false)
    return false, windower.ffxi.get_mob_by_target('me')
end
function N.esc_spots(z)
    z = z or zone_id()
    local C = N.ESC_C
    if C and C.z == z and C.v == (N.ESC_V or 0) then return C.l end
    local l, pre = {}, 'esc:' .. z .. ':'
    for k, v in pairs(N.learned or {}) do
        if type(k) == 'string' and k:sub(1, #pre) == pre and type(v) == 'string' then
            local x, y = k:sub(#pre + 1):match('^(%-?%d+),(%-?%d+)$')
            local px, py = v:match('^(%-?%d+),(%-?%d+)$')
            if x and px then l[#l + 1] = {x = tonumber(x), y = tonumber(y), px = tonumber(px), py = tonumber(py)} end
        end
    end
    N.ESC_C = {z = z, v = N.ESC_V or 0, l = l}
    return l
end
-- a mesh way passing within 4y of a learned stuck spot goes by its escape point first
function N.esc_apply(w, from)
    local L = N.esc_spots()
    if not (w and #w > 0) or #L == 0 then return w end
    local out, px, py, used = {}, from and from.x, from and from.y, {}
    for k = 1, #w do
        local q = w[k]
        if px then
            for i, s in ipairs(L) do
                if not used[i] then
                    -- distance from the spot to the segment (px,py)-(q)
                    local dx, dy = q.x - px, q.y - py
                    local l2 = dx * dx + dy * dy
                    local u = l2 > 0 and math.max(0, math.min(1, ((s.x - px) * dx + (s.y - py) * dy) / l2)) or 0
                    local cx, cy = px + u * dx, py + u * dy
                    if (s.x - cx) ^ 2 + (s.y - cy) ^ 2 <= 16 then
                        used[i] = true
                        out[#out + 1] = {x = s.px, y = s.py, z = q.z, mesh = true, esc = true}
                    end
                end
            end
        end
        out[#out + 1] = q
        px, py = q.x, q.y
    end
    return out
end
function N.unstick(goal, why)
    local m0 = windower.ffxi.get_mob_by_target('me')
    if not (m0 and m0.x and goal and goal.x) or not coroutine.running() then return false end
    local sx, sy = m0.x, m0.y
    local d0 = math.sqrt((goal.x - sx) ^ 2 + (goal.y - sy) ^ 2)
    if d0 < 3 then return false end
    local ux, uy = (goal.x - sx) / d0, (goal.y - sy) / d0
    local rx, ry = uy, -ux   -- to the right of the way to the goal
    local cands = {}
    for _, s in ipairs(N.esc_spots()) do
        if (s.x - sx) ^ 2 + (s.y - sy) ^ 2 <= 36 then cands[#cands + 1] = {x = s.px, y = s.py, k = 'kept'} end
    end
    local function rot(a, r) local c, s = math.cos(math.rad(a)), math.sin(math.rad(a)); return {x = sx + (ux * c - uy * s) * r, y = sy + (ux * s + uy * c) * r, k = a .. ' deg'} end
    for _, a in ipairs({30, -30, 60, -60}) do cands[#cands + 1] = rot(a, 8) end
    for _, d in ipairs({8, 14, 20}) do
        for _, sgn in ipairs({1, -1}) do
            cands[#cands + 1] = {x = sx - ux * 3 + rx * d * sgn, y = sy - uy * 3 + ry * d * sgn, k = string.format('%dy %s', d, sgn > 0 and 'right' or 'left')}
        end
    end
    N.wedge_note(sx, sy, why or 'stuck')
    dbg(string.format('unstick (%s): stuck at (%.0f, %.0f), %.0fy from (%.0f, %.0f) -- trying %d ways.', tostring(why), sx, sy, d0, goal.x, goal.y, #cands))
    N.TRAIL_PAUSE = true
    aa_trail_back(5, why or 'unstick')
    N.TRAIL_PAUSE = true
    local ok = false
    for _, c in ipairs(cands) do
        if not ((N.RF and N.RF.on) or (N.PF and N.PF.on) or N.armed or N.MW) then break end
        if N.DEFEND then break end
        N.walk_to(c.x, c.y, 6, 1.5)
        -- on toward the goal from there
        local t0 = os.clock()
        while os.clock() - t0 < 5 do
            local m = windower.ffxi.get_mob_by_target('me')
            if not (m and m.x) then break end
            local past = math.sqrt((m.x - sx) ^ 2 + (m.y - sy) ^ 2)
            local dg = math.sqrt((goal.x - m.x) ^ 2 + (goal.y - m.y) ^ 2)
            if past >= 6 and dg <= d0 - 5 then ok = true; break end
            windower.ffxi.run(goal.x - m.x, goal.y - m.y)
            coroutine.sleep(0.1)
        end
        windower.ffxi.run(false)
        if ok then
            dbg(string.format('unstick: out by %s (%.0f, %.0f) -- kept for the next time.', c.k, c.x, c.y))
            local Mf = N.mesh and N.mesh()
            local on = not (Mf and Mf.floor_ok) or Mf.floor_ok(zone_id(), c.x, c.y, m0.z) ~= false   -- v9.21: only a point on the mesh
            if N.learned and not on then dbg('unstick: that point is off the mesh -- not kept.') end
            if N.learned and on then
                N.learned[string.format('esc:%d:%d,%d', zone_id(), math.floor(sx + 0.5), math.floor(sy + 0.5))] = string.format('%d,%d', math.floor(c.x + 0.5), math.floor(c.y + 0.5))
                N.ESC_V = (N.ESC_V or 0) + 1
                pcall(save_learned)
            end
            break
        end
    end
    N.TRAIL_PAUSE = nil
    if not ok then dbg(string.format('unstick (%s): none of the %d ways got past (%.0f, %.0f).', tostring(why), #cands, sx, sy)) end
    return ok
end
function N.rtdet_key(p) return string.format('rtdet:%d:%d,%d', zone_id(), math.floor(p.x / 5 + 0.5) * 5, math.floor(p.y / 5 + 0.5) * 5) end
function N.rtdet_save(p, w)
    if not (N.learned and w and #w > 1) then return end
    local s = {}
    for k = 1, #w - 1 do s[#s + 1] = string.format('%d,%d', math.floor(w[k].x + 0.5), math.floor(w[k].y + 0.5)) end
    local k = N.rtdet_key(p)
    if N.learned[k] ~= table.concat(s, ';') then
        N.learned[k] = table.concat(s, ';')
        pcall(save_learned)
        dbg(string.format('learned: the way round the corner to (%.0f, %.0f): %s', p.x, p.y, N.learned[k]))
    end
end
function N.rtdet_get(p, m)   -- a kept way to p that starts on our side
    local v = N.learned and N.learned[N.rtdet_key(p)]
    if type(v) ~= 'string' then return nil end
    local w = {}
    for x, y in v:gmatch('(%-?%d+),(%-?%d+)') do w[#w + 1] = {x = tonumber(x), y = tonumber(y), mesh = true} end
    if #w == 0 then return nil end
    local d1 = (w[1].x - m.x) ^ 2 + (w[1].y - m.y) ^ 2
    local dp = (p.x - m.x) ^ 2 + (p.y - m.y) ^ 2
    if d1 >= dp or dp < 64 then return nil end
    return w
end
function N.go_around(tx, ty, k)
    local m = windower.ffxi.get_mob_by_target('me')
    if not (m and m.x and tx) then return end
    local dx, dy = tx - m.x, ty - m.y
    local a = math.rad(N.GA_ANG[((k or 1) - 1) % #N.GA_ANG + 1])
    windower.ffxi.run(dx * math.cos(a) - dy * math.sin(a), dx * math.sin(a) + dy * math.cos(a))
    coroutine.sleep(1.2)
    m = windower.ffxi.get_mob_by_target('me') or m
    windower.ffxi.run(tx - m.x, ty - m.y)
    coroutine.sleep(0.6)
    dbg(string.format('go around: %d deg toward (%d, %d)', N.GA_ANG[((k or 1) - 1) % #N.GA_ANG + 1], tx, ty))
end
function N.rf_start(ctx, name, words, reply)
    if N.FB and N.FB.on then return reply(my_name() .. ': farm beads is running -- aa farm stop first.') end
    if N.RF.on then return reply(my_name() .. ': farm ' .. N.RF.name .. ' is already running (aa farm stop).') end
    local r = N.rt_get(name)
    if not r then return reply(my_name() .. ': no route ' .. name .. ' (aa nav routes).') end
    local F = {on = true, name = name, ctx = ctx, reply = reply, t0 = os.clock(), kills = 0, laps = 0, phase = 'starting'}
    local names = {}
    if #words > 1 then
        local rest = table.concat(words, ' ', 2)
        for n in rest:gmatch('[^,]+') do
            n = n:gsub('^%s+', ''):gsub('%s+$', '')
            if n ~= '' then names[#names + 1] = n end
        end
    end
    if #names > 0 and aa_whitelist_set then
        aa_whitelist_set(names)
        F.wl_set = true
        F.wl_list = names   -- v9.02
    end
    local nx = N.FARM_NEXT or {}   -- v7.25
    N.FARM_NEXT = nil
    F.st_farm, F.force, F.wl_names = nx.stealth, nx.force, names
    N.nav_force = nx.force and true or false
    N.RF = F
    -- v6.97 (Mark, 12-26: "script is finding Jagil, targetting, but not running
    -- in close enough to pull right away.. its waiting a long time and
    -- stareing"): move_to_target is 'off' by default, so AA stood where it
    -- was and tried /ra or Provoke from 17-23y (Provoke failed, pull-in
    -- timeouts). While the farm runs: nav.farm_move ('melee') -- run in and hit.
    F.move_was = move_to_target or 'off'
    move_to_target = opt('farm_move') or 'melee'
    windower.send_command('aa pull roam')
    reply(string.format('%s: farm %s -- walking it back and forth, AA pulls %s; aa farm stop ends it.', my_name(), name,
        #names > 0 and table.concat(names, ', ') or 'the whitelist (mob_whitelist)'))
    coroutine.schedule(function() N.rf_loop(F) end, 1)
end
-- v6.94: //aa stop (and tell / party aa stop) ends the farms too -- the same
-- as aa farm stop. Returns route farm stopped, beads farm stopped.
function aa_farm_stop(why)
    if N.pf_stop and not (N.PF and N.PF.on and (N.PF.keep_t or 0) > os.clock()) then N.pf_stop(why or 'aa stop') end   -- v7.43; v8.44: not the step's own stop
    local a = N.rf_stop(why or 'aa stop')
    local b = N.fb_stop()
    return a, b
end
-- ===========================================================================
-- v7.86 KEY ITEMS BOUGHT FROM AN NPC, NO MENU (Mark, 12-28: "can we bypass the
-- menu for purchasing clear abyssite?"). Buy a key item from an NPC by hand
-- once: the menu answers you gave are kept ("kibuy:<zone>:<npc>:<key item>",
-- shipped) -- from then on AA talks to the NPC and sends those answers itself
-- (nothing is drawn), e.g. aa farm Yacumama buys the Clear Abyssite from Assai
-- Nybaem when you have none.
-- ===========================================================================
N.KB = {}
-- v8.23: what you carry (id -> count), to see what an NPC's menu gave
function N.inv_snap()
    local s = {}
    local inv = windower.ffxi.get_items(0)
    if type(inv) == 'table' then
        for _, e in ipairs(inv) do if type(e) == 'table' and (e.id or 0) > 0 then s[e.id] = (s[e.id] or 0) + (e.count or 1) end end
    end
    return s
end
function N.kb_kis()
    local set = {}
    local kis = windower.ffxi.get_key_items and windower.ffxi.get_key_items()
    if type(kis) == 'table' then for _, k in pairs(kis) do set[k] = true end end
    return set
end
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
    if injected or (id ~= 0x01A and id ~= 0x05B) then return end
    local p = packets.parse('outgoing', data)
    if id == 0x01A then
        if p['Category'] ~= 0 then return end
        local mob = p['Target Index'] and windower.ffxi.get_mob_by_index(p['Target Index'])
        if not (mob and type(mob.name) == 'string' and mob.name ~= '') or (mob.id or 0) < 0x1000000 or mob.spawn_type == 13 then return end
        N.KB.cap = {idx = mob.index, name = mob.name, z = zone_id(), seq = {}, kis = N.kb_kis(), inv = N.inv_snap(), t = os.clock()}
    else
        local c = N.KB.cap
        if not (c and p['Target Index'] == c.idx) then return end
        c.seq[#c.seq + 1] = {menu = p['Menu ID'] or 0, opt = p['Option Index'] or 0, unk = p['_unknown1'] or 0,
                             auto = p['Automated Message'] and true or false}
        if not p['Automated Message'] then   -- the menu is done: a new key item = what it bought
            coroutine.schedule(function()
                if N.KB.cap ~= c or zone_id() ~= c.z or not N.learned then return end
                N.KB.cap = nil
                for k in pairs(N.kb_kis()) do
                    if not c.kis[k] then
                        local key = string.format('kibuy:%d:%s:%d', c.z, c.name, k)
                        N.learned[key] = seq_str(c.seq)
                        if N.save_learned then pcall(N.save_learned) end
                        local ki = res.key_items[k]
                        dbg(string.format('learned: %s from %s = %s', ki and ki.en or tostring(k), c.name, N.learned[key]))
                        say(string.format('learned how to buy %s from %s -- AA buys it by itself from now on.', ki and ki.en or ('key item ' .. k), c.name))
                    end
                end
                -- v8.23: an item the menu gave ("itemget:<zone>:<npc>:<item>", shipped)
                for iid, n in pairs(N.inv_snap()) do
                    if n > ((c.inv or {})[iid] or 0) then
                        local key = string.format('itemget:%d:%s:%d', c.z, c.name, iid)
                        local v = seq_str(c.seq)
                        if N.learned[key] ~= v then
                            N.learned[key] = v
                            if N.save_learned then pcall(N.save_learned) end
                            local it = res.items[iid]
                            dbg(string.format('learned: %s from %s = %s', it and it.en or tostring(iid), c.name, v))
                        end
                    end
                end
            end, 3)
        end
    end
end)
-- v7.89 (Mark, 12-28: "lets update AA so it can buy a clear abyssite without
-- menus"): built in, from the server project's Voidwalker script (Assai Nybaem:
-- event 10120; update option 3 = "buy?" (gil / already held checked), finish
-- option 1 = buy the Clear Abyssite for 1,000 gil). One bought by hand wins.
N.KB_SEED = {['kibuy:243:Assai Nybaem:1253'] = '10120,3,0,1;10120,1,0,0'}
-- the learned answers for key item kid at npc (zone z)
function N.kb_get(z, npc, kid)
    local k = string.format('kibuy:%d:%s:%d', z, npc, kid)
    local L = N.learned and N.learned[k]
    if type(L) == 'string' and L ~= '' then return L end
    return N.KB_SEED[k]
end
-- talk to the NPC (within 6y) and send the answers; true when the key item came
function N.kb_buy(npc, kid, L)
    local mob = nil
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if name == npc then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and math.sqrt(m.distance or 9999) <= 6 then mob = m end
        end
    end
    if not mob then return false, npc .. ' is not within 6y' end
    local steps = seq_parse(L)
    if #steps == 0 then return false, 'no answers learned' end
    windower.ffxi.run(false)
    if N.mounted and N.mounted() then N.dismount_wait() end
    local w = {npc = mob.id, steps = steps, t = os.clock()}
    N.RT.wait_menu = w
    set_target(mob.index)
    coroutine.sleep(0.2)
    packets.inject(packets.new('outgoing', 0x01A, {
        ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
    local t0 = os.clock()
    while os.clock() - t0 < 3 and not w.got do coroutine.sleep(0.1) end
    if N.RT.wait_menu == w then N.RT.wait_menu = nil end
    if not w.got then return false, npc .. ' did not answer' end
    for i, st in ipairs(steps) do
        coroutine.sleep(i == 1 and 0.4 or 0.7)
        local pk = packets.new('outgoing', 0x05B)
        pk['Target'] = w.got.npc
        pk['Option Index'] = st.opt
        pk['_unknown1'] = st.unk or 0
        pk['Target Index'] = w.got.idx
        pk['Automated Message'] = st.auto and true or false
        pk['_unknown2'] = 0
        pk['Zone'] = zone_id()
        pk['Menu ID'] = w.got.menu
        packets.inject(pk)
    end
    local t1 = os.clock()
    while os.clock() - t1 < 5 and not has_ki(kid) do coroutine.sleep(0.3) end
    return has_ki(kid), has_ki(kid) and 'bought' or 'no key item after the answers'
end
-- ===========================================================================
-- v8.23 (Mark, 12-28: "//aa getempring, where it drops current emperox ring, navs
-- to emperox, and then gets a new ring, puts in in wardrobe6, uses it if not
-- already have the buff, then warps out" / "we could also use the command //aa
-- buy empring"): Emporox's Ring (28470, Rare / Ex, 3 charges, buff Emporox's
-- Gift) -- the one you have is dropped, AA travels to Emporox (Reisenjima,
-- -376, 221) and takes a new one from his menu (taken by hand once: AA learns
-- the answers, "itemget:291:Emporox:28470"), moves it to wardrobe 6
-- (nav.empring_bag, 14), uses it when you don't have the buff, then aa warp.
-- ===========================================================================
N.EMP = {id = 28470, npc = 'Emporox', z = 291, x = -376, y = 221, buff = 618}
N.EMP_BAGS = {0, 8, 10, 11, 12, 13, 14, 15, 16}
function N.emp_find()
    for _, bid in ipairs(N.EMP_BAGS) do
        local b = windower.ffxi.get_items(bid)
        if type(b) == 'table' then
            for slot, e in ipairs(b) do
                if type(e) == 'table' and e.id == N.EMP.id then return bid, slot, e.status end
            end
        end
    end
end
function N.emp_near()
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if name == N.EMP.npc then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and math.sqrt(m.distance or 9999) <= 6 then return m end
        end
    end
end
-- talk to npc (within 6y) and send the learned answers; true when one more item iid came
function N.item_get(npc, iid, L)
    local mob = nil
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if name == npc then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and math.sqrt(m.distance or 9999) <= 6 then mob = m end
        end
    end
    if not mob then return false, npc .. ' is not within 6y' end
    local steps = seq_parse(L)
    if #steps == 0 then return false, 'no answers learned' end
    local before = EV.inv_count(iid)
    windower.ffxi.run(false)
    if N.mounted and N.mounted() then N.dismount_wait() end
    local w = {npc = mob.id, steps = steps, t = os.clock()}
    N.RT.wait_menu = w
    set_target(mob.index)
    coroutine.sleep(0.2)
    packets.inject(packets.new('outgoing', 0x01A, {
        ['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0, ['Param'] = 0, ['_unknown1'] = 0}))
    local t0 = os.clock()
    while os.clock() - t0 < 3 and not w.got do coroutine.sleep(0.1) end
    if N.RT.wait_menu == w then N.RT.wait_menu = nil end
    if not w.got then return false, npc .. ' did not answer' end
    for i, st in ipairs(steps) do
        coroutine.sleep(i == 1 and 0.4 or 0.7)
        local pk = packets.new('outgoing', 0x05B)
        pk['Target'] = w.got.npc
        pk['Option Index'] = st.opt
        pk['_unknown1'] = st.unk or 0
        pk['Target Index'] = w.got.idx
        pk['Automated Message'] = st.auto and true or false
        pk['_unknown2'] = 0
        pk['Zone'] = zone_id()
        pk['Menu ID'] = w.got.menu
        packets.inject(pk)
    end
    local t1 = os.clock()
    while os.clock() - t1 < 5 and EV.inv_count(iid) <= before do coroutine.sleep(0.3) end
    return EV.inv_count(iid) > before, EV.inv_count(iid) > before and 'got it' or 'nothing came after the answers'
end
-- v8.26 (Mark, 12-28: "again, it tried warp ring when I am next to dimensional
-- Portal. Is there an issue ...?"): the warp devices AA sees here and the ways it
-- worked out (time each) -- in chat and the log
function N.route_dump(code, reply)
    local devs = devices_here()
    local dl = {}
    for _, dv in ipairs(devs) do
        dl[#dl + 1] = string.format('%s/%s %s %dy', tostring(dv.map), tostring(dv.kind),
            tostring((dv.mob and dv.mob.name) or dv.name or '?'), math.floor((dv.dist or 0) + 0.5))
    end
    local msg = 'devices here: ' .. (#dl > 0 and table.concat(dl, '; ') or 'none')
    dbg('route dump: ' .. msg)
    if reply then reply(my_name() .. ': ' .. msg) end
    local nz, nx, ny = code:match('^#n(%d+):(%-?%d+):(%-?%d+)')
    local opts = route(tonumber(nz), nil, devs, nx and {x = tonumber(nx), y = tonumber(ny)} or nil)
    for k = 1, math.min(#opts, 5) do
        local o = opts[k]
        local line = string.format('way %d: %s [%s, %ds%s]', k, opt_how(o), tostring(o.kind), math.floor((o.time or 0) + 0.5), o.locked and ', locked' or '')
        dbg('route dump: ' .. line)
        if reply then reply(my_name() .. ': ' .. line) end
    end
end
function N.empring(ctx, reply)
    if N.EMPR then return reply(my_name() .. ': aa getempring is already running.') end
    N.EMPR = true
    local E = N.EMP
    local name = "Emporox's Ring"
    local function done(msg) N.EMPR = nil; if msg then reply(my_name() .. ': ' .. msg) end end
    -- 1. the ring you have: off, to your inventory, dropped (it's Rare -- one only)
    local bid, slot, st = N.emp_find()
    if bid then
        local eq = (windower.ffxi.get_items() or {}).equipment or {}
        for sid, key in pairs({[13] = 'left_ring', [14] = 'right_ring'}) do
            if eq[key] == slot and eq[key .. '_bag'] == bid then
                windower.send_command('gs disable ' .. (sid == 13 and 'ring1' or 'ring2'))
                windower.ffxi.set_equip(0, sid, 0)
                coroutine.sleep(1.5)
                windower.send_command('gs enable ' .. (sid == 13 and 'ring1' or 'ring2'))
            end
        end
        if bid ~= 0 then
            windower.ffxi.get_item(bid, slot, 1)
            coroutine.sleep(1.5)
            bid, slot, st = N.emp_find()
        end
        if bid ~= 0 then return done('could not take your ' .. name .. ' out of its bag -- nothing dropped.') end
        reply(my_name() .. ': dropping your old ' .. name .. '.')
        if windower.ffxi.drop_item then windower.ffxi.drop_item(slot, 1)
        else packets.inject(packets.new('outgoing', 0x028, {['Count'] = 1, ['Bag'] = 0, ['Inventory Index'] = slot})) end
        coroutine.sleep(2)
        if N.emp_find() then return done('your old ' .. name .. ' would not drop -- stopped.') end
    end
    -- 2. to Emporox
    if not N.emp_near() then
        local q = string.format('#n%d:%d:%d:%s', E.z, E.x, E.y, E.npc)
        N.route_dump(q, reply)   -- v8.26: what AA sees here (devices, ways, times)
        local o, label = best_for(q)
        if not o then return done('no way to Emporox (Reisenjima) found.') end
        reply(my_name() .. ': going to Emporox (Reisenjima) for a new ' .. name .. '.')
        run_option(o, ctx, label, q)
        local t0 = os.clock()
        while os.clock() - t0 < 1500 and not N.emp_near() do coroutine.sleep(2) end
        if not N.emp_near() then return done('did not get to Emporox -- stopped.') end
    end
    coroutine.sleep(1)
    -- 3. a new ring from his menu
    local L = N.learned and N.learned['itemget:291:Emporox:' .. E.id]
    if type(L) == 'string' and L ~= '' then
        local ok, why = N.item_get(E.npc, E.id, L)
        if not ok then reply(my_name() .. ': ' .. tostring(why) .. ' -- take the ring from Emporox by hand (AA learns the answers again).') end
    else
        reply(my_name() .. ': at Emporox -- take the ' .. name .. ' from his menu by hand this once; AA learns it and does it itself from then on.')
    end
    local t1 = os.clock()
    while os.clock() - t1 < 180 and EV.inv_count(E.id) == 0 do coroutine.sleep(1) end
    bid, slot = N.emp_find()
    if not bid then return done('no ' .. name .. ' came -- stopped.') end
    -- 4. to wardrobe 6
    local to = tonumber(opt('empring_bag')) or 14
    if bid == 0 then
        windower.ffxi.put_item(to, slot, 1)
        coroutine.sleep(1.5)
    end
    -- 5. used, unless the buff is on
    local p = windower.ffxi.get_player()
    local has = false
    for _, b in ipairs(p and p.buffs or {}) do if b == E.buff then has = true end end
    if not has then
        reply(my_name() .. ': using it (' .. name .. ').')
        windower.send_command('gs disable ring2')
        windower.send_command('input /equip ring2 "' .. name .. '"')
        coroutine.sleep(7)   -- its equip delay (5 s) and a little
        windower.send_command('input /item "' .. name .. '" <me>')
        local t2 = os.clock()
        while os.clock() - t2 < 10 do
            coroutine.sleep(0.5)
            p = windower.ffxi.get_player()
            for _, b in ipairs(p and p.buffs or {}) do if b == E.buff then has = true end end
            if has then break end
        end
        windower.send_command('gs enable ring2')
        reply(my_name() .. ': ' .. (has and "Emporox's Gift is on." or "no Emporox's Gift after using it."))
    else
        reply(my_name() .. ": Emporox's Gift is already on -- the new ring is kept for later.")
    end
    -- 6. out
    coroutine.sleep(1)
    done(nil)
    windower.send_command('aa warp')
end
function aa_getempring_command(ctx, words, reply)
    coroutine.schedule(function() N.empring(ctx, reply) end, 0)
end
-- v7.86: the Voidwalker farm with no abyssite: off to Assai Nybaem and buy the Clear one
function N.vw_buy_clear(V, L)
    local g = my_gil()
    if g and g < 1000 then N.vw_say(V, 'the Clear Abyssite costs 1,000 gil -- you have ' .. g .. '.'); return false end
    N.vw_say(V, 'no abyssite -- buying a Clear Abyssite from Assai Nybaem (Ru\'Lude Gardens), no menu.')
    local function near()
        if zone_id() ~= 243 then return false end
        for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
            if name == 'Assai Nybaem' then
                local m = windower.ffxi.get_mob_by_index(idx)
                if m and m.valid_target and math.sqrt(m.distance or 9999) <= 6 then return true end
            end
        end
        return false
    end
    if not near() then
        local o, label = best_for('#n243:-34:-77:Assai Nybaem')
        if not o then N.vw_say(V, 'no way to Assai Nybaem found.'); return false end
        run_option(o, V.ctx, label, '#n243:-34:-77:Assai Nybaem')
        local t0 = os.clock()
        while N.VW == V and os.clock() - t0 < 600 and not (near() and not N.MW) do coroutine.sleep(1) end
        if N.VW ~= V then return false end
        if not near() then N.vw_say(V, 'could not get to Assai Nybaem.'); return false end
        coroutine.sleep(1)
    end
    local ok, why = N.kb_buy('Assai Nybaem', N.VW_KI.clear, L)
    N.vw_say(V, ok and 'Clear Abyssite bought -- on to the hunt.' or ('could not buy the Clear Abyssite: ' .. tostring(why) ..
        ' -- buy it by hand once (AA learns that way).'))
    return ok
end
-- ===========================================================================
-- v7.83 VOIDWALKER NMs (Mark, 12-28: "//aa farm Yacumama" -- "I don't have the
-- Colorful Abyssite yet, so I would need to kill a NM for that ... Can we build
-- a plan that would work"). bg-wiki "Voidwalker NM System": a Clear Abyssite
-- (Assai Nybaem, Ru'Lude Gardens G-10, 1,000 gil) finds tier 1 (Quagmire Pugil /
-- Sunderclaw in East Ronfaure & Jugner Forest); each kill may turn it Colorful,
-- which finds tier 2 (Yacumama: 60 min). /heal with the key item: "no light" =
-- none here, a beam = distance + direction when within 300y, /heal within ~5y
-- of it = it spawns (claimed to you). aa farm Yacumama:
--   no abyssite      -> walks you to Assai Nybaem (buy it by hand), stops
--   Clear abyssite   -> hunts tier 1 until it turns Colorful
--   Colorful         -> hunts Yacumama; after a kill waits its hour, again
-- The hunt: /heal, read the abyssite's line, stand, walk that way on the mesh,
-- /heal again; a mob that comes up claimed to you is fought (AA pull, only it).
-- Every abyssite line is logged ("voidwalker:") so the wording can be tightened.
-- ===========================================================================
N.VW_KI = {clear = 1253, colorful = 1254, blue = 1255, orange = 1256, brown = 1257, yellow = 1258, purple = 1259,
    black = 1260, grey = 1590}
-- v7.85 (Mark, 12-28: "lets take all the VoidWalker NMs and their colorful abyssite
-- counter parts, and add/update them in the DBs ... so that we can use them for
-- farm / nav commands"): every Voidwalker NM (bg-wiki "Voidwalker NM System"),
-- by area: the zones it is hunted in (first = first tried), tier 1 (Clear
-- abyssite), tier 2 (Colorful), tier 3 (the area's colour), tier 4 Yilbegan
-- (Black, any of them). A tier is hunted with its abyssite; without it, the
-- tier below is hunted until a kill turns the abyssite up a tier.
-- v7.84: San d'Oria's in East Ronfaure and East Ronfaure [S] only (Mark: "lets
-- focus on the NMs in East Ronfaure & (S)")
N.VW_GROUPS = {
    -- v8.16 (Mark, 12-28: "make sure that farming for VWNMs like Yacumama are also
    -- updated to use all 4 zones.. because that will cut the time needed from 8+
    -- hours to 2+ hours for the Trials"): + Jugner Forest, Jugner Forest [S]
    {key = "San d'Oria", zones = {101, 81, 104, 82}, t3 = 'blue',
        {'Quagmire Pugil', 'Sunderclaw'}, {'Yacumama', 'Capricornus'}, {'Krabkatoa'}},
    {key = 'Bastok', zones = {106, 109, 88, 90}, t3 = 'orange',
        {'Ground Guzzler', 'Globster'}, {'Shoggoth', 'Lamprey Lord'}, {'Blobdingnag'}},
    {key = 'Windurst', zones = {115, 119, 95, 97}, t3 = 'brown',
        {'Rummager Beetle', 'Raker Bee'}, {'Farruca Fly', 'Jyeshtha'}, {'Orcus'}},
    {key = 'Jeuno', zones = {110, 105, 120, 91, 84, 98}, t3 = 'yellow',
        {'Aither', 'Deorc', 'Eorthe', 'Puretos', 'Pruina', 'Beorht', 'Thunor', 'Lacus'}, {'Urd', 'Skuld'}, {'Verthandi'}},
    -- v7.99 (Mark, 12-28: "xarcabard would be easiest because its more open, and lower
    -- level mobs"): Xarcabard first (no aggressive mob within 10 levels of 99), then
    -- Xarcabard [S], Beaucedine Glacier [S], Beaucedine Glacier
    {key = 'Northlands', zones = {112, 137, 136, 111}, t3 = 'purple',
        {'Gjenganger', 'Gorehound'}, {'Feuerunke', 'Erebus'}, {'Lord Ruthven'}},
    {key = 'Crag', zones = {108, 102, 117}, t3 = 'grey',
        {'Void Hare', 'Prickly Sheep'}, {'Chesma', 'Tammuz'}, {'Dawon'}},
}
N.VW_T = {}
for _, g in ipairs(N.VW_GROUPS) do
    for tier = 1, 3 do
        for _, nm in ipairs(g[tier]) do N.VW_T[nm:lower()] = {name = nm, tier = tier, g = g} end
    end
end
N.VW_T['yilbegan'] = {name = 'Yilbegan', tier = 4, g = N.VW_GROUPS[1]}   -- any area: the one you're in (set at start)
N.VW_ZONES = N.VW_GROUPS[1].zones
-- the abyssite that finds this tier in this area
function N.vw_ki(g, tier)
    if tier == 1 then return N.VW_KI.clear elseif tier == 2 then return N.VW_KI.colorful
    elseif tier == 3 then return N.VW_KI[g.t3] else return N.VW_KI.black end
end
function N.vw_kiname(g, tier)
    return tier == 1 and 'Clear' or tier == 2 and 'Colorful' or tier == 3 and (g.t3:sub(1, 1):upper() .. g.t3:sub(2)) or 'Black'
end
-- v7.94 (Mark, 12-28: "lets do that for all ... voidwalker mobs/NMS"): every spot
-- a Voidwalker can spawn on, per zone (the server project's voidwalkerpos.lua,
-- x,y): a faint light (one alive, 300y+ away) walks to the nearest spot not
-- checked yet instead of a made-up direction
N.VW_POS = {
    [101] = "374,138;466,140;469,21;381,14;299,-23;313,-98;447,-69;485,-137;495,-251;389,-337;348,-478;546,-401;614,-472;479,430;268,445;379,-112;167,-112;126,-31;86,111;266,252",
    [81] = "277,210;350,173;450,137;523,72;522,-30;449,38;378,-32;250,-34;243,-136;348,-162;477,-152;510,-199;480,-283;561,-359;598,456;422,-388;355,-412;278,-440;163,-442;233,-310",
    [104] = "237,67;162,131;132,199;201,-100;155,-4;13,54;-83,73;-183,149;-201,212;-281,162;-297,81;-274,0;-230,-100;-277,-183;-356,-284;311,45;369,151;225,239;281,418;362,434",
    [82] = "367,434;219,365;133,363;200,243;221,64;151,200;67,284;-91,336;122,24;113,-85;-103,75;-164,140;-202,211;561,-359;-301,150;-359,239;-269,-22;-241,-99;-313,-158;-350,-337",
    [106] = "-488,468;-624,394;-312,495;-346,342;-286,233;-406,155;-454,37;-385,-40;-68,66;-240,169;-215,256;-36,260;-134,366;-4,401;55,633;231,755;282,898;214,651;-313,-158;126,541;147,439;319,370;245,441;284,618;301,540",
    [88] = "-488,468;-624,394;-312,495;-346,342;-286,233;-406,155;-454,37;-385,-40;-68,66;-240,169;-215,256;-36,260;-134,366;-4,401;55,633;231,755;282,898;214,651;-313,-158;126,541;147,439;319,370;245,441;284,618;301,540",
    [109] = "507,553;364,439;322,363;186,382;66,357;-42,388;-117,361;-238,415;73,210;196,160;191,22;287,-2;402,-133;292,-198;195,-261;67,-296;-69,-174;-162,-275;-288,-291",
    [90] = "507,553;364,439;322,363;186,382;66,357;-42,388;-117,361;-238,415;-194,241;73,210;196,160;191,22;287,-2;402,-133;292,-198;195,-261;67,-296;-69,-174;-162,-275;-288,-291",
    [115] = "-319,397;-188,396;-162,349;-101,330;17,367;50,480;128,487;221,414;174,369;239,324;224,244;170,222;78,242;41,153;59,16;-7,134;32,215;214,651;57,-95;19,-174;128,-148",
    [95] = "-319,397;-188,396;-162,349;-101,330;17,367;50,480;128,487;221,414;174,369;239,324;224,244;170,222;78,242;41,153;59,16;-7,134;32,215;214,651;57,-95;19,-174;128,-148",
    [119] = "-412,362;-190,394;41,501;-44,189;118,155;288,117;298,249;383,161;530,63;611,127;240,0;-36,260;318,-39;396,-87;468,-141;489,293;380,-379;219,-420;56,-370;-143,-312;-173,193;-342,36",
    [97] = "-412,362;-190,394;41,501;-44,189;118,155;288,117;298,249;383,161;530,63;611,127;240,0;-36,260;318,-39;396,-87;468,-141;489,293;380,-379;219,-420;56,-370;-143,-312;-173,193;-342,36",
    [105] = "-431,441;-500,288;-397,234;-313,157;-156,395;-114,125;-34,119;-3,-3;-83,-128;-292,-80;121,78;217,134;110,288;161,303;275,-42;159,-60;52,-170;234,-288;110,-283;358,-246",
    [84] = "-431,441;-500,288;-397,234;-313,157;-156,395;-114,125;-34,119;-3,-3;-83,-128;-292,-80;121,78;217,134;110,288;161,303;275,-42;159,-60;52,-170;234,-288;110,-283;358,-246",
    [120] = "-38,-227;-26,-154;258,-150;372,-152;510,-246;480,-39;456,56;557,99;478,292;344,322;234,341;230,238;148,279;84,151;5,161;-49,293;-141,260;-221,320;-51,88;-131,0",
    [98] = "-38,-227;-26,-154;258,-150;372,-152;510,-246;480,-39;456,56;557,99;478,292;344,322;234,341;230,238;148,279;84,151;5,161;-49,293;-141,260;-221,320;-51,88;-131,0",
    [110] = "-315,-592;-250,-408;-117,-484;-78,-357;-236,-182;-238,-74;-368,-82;-461,-37;-473,-143;-606,-118;-642,-274;-345,263;-277,230;-144,208;-149,337;-76,261;166,190;289,158;348,214;94,-360;276,-297",
    [91] = "-315,-592;-250,-408;-117,-484;-78,-357;-236,-182;-238,-74;-368,-82;-461,-37;-473,-143;-606,-118;-642,-274;-345,263;-277,230;-144,208;-149,337;-76,261;166,190;289,158;348,214;94,-360;276,-297",
    [111] = "-123,135;-159,-143;-285,-96;-98,-32;-1,71;56,-60;-12,-153;-276,-302;47,35;215,33;124,151;259,-121;182,-122;47,-178;69,-230;191,-176;63,-296;381,-252;335,-151;299,-62;284,69",
    [136] = "-123,135;-159,-143;-285,-96;-98,-32;-1,71;56,-60;-12,-153;-276,-302;47,35;215,33;124,151;259,-121;182,-122;47,-178;69,-230;191,-176;63,-296;381,-252;335,-151;299,-62;284,69",
    [112] = "-356,20;-190,83;-87,2;-60,-73;18,-104;44,-51;83,-58;154,-154;218,-147;288,-86;393,-69;450,73;155,125;162,98;201,-165;285,-88;357,-204;313,-196;235,-200;422,-194",
    [137] = "-356,20;-190,83;-87,2;-60,-73;18,-104;44,-51;83,-58;154,-154;218,-147;288,-86;393,-69;450,73;155,125;162,98;201,-165;285,-88;357,-204;313,-196;235,-200;422,-194",
    [102] = "-334,185;188,276;567,-6;195,-508;-135,-146;-480,-202;-690,183;-498,438;-761,590;-75,-63;-71,-293;-175,249;231,284;300,-141;198,-22;613,-413;412,-522;-104,-239;-443,65;-607,600",
    [108] = "465,591;397,364;322,53;430,-424;-122,-675;-324,-280;-482,-88;-240,-72;-462,243;-214,203;-54,142;188,93;354,417;517,479;392,260;-261,233;-250,439;-34,444;443,234;-254,97",
    [117] = "121,-69;107,-228;181,-663;110,-461;-280,-559;-204,-303;-75,-163;-229,-55;-239,120;-81,271;-210,346;-363,406;-234,500;-83,395;113,479;256,199;122,198;-16,34;-27,192;-61,348",
}
function N.vw_spot(V, z, m)
    local L = N.VW_POS[z]
    if not L then return nil end
    V.checked = V.checked or {}
    local bad = V.bad and os.clock() - V.bad.t < 180 and V.bad or nil
    local function pick(skip_checked)
        local best, bd, bi
        local i = 0
        for x, y in L:gmatch('(%-?%d+),(%-?%d+)') do
            i = i + 1
            x, y = tonumber(x), tonumber(y)
            local d = math.sqrt((x - m.x) ^ 2 + (y - m.y) ^ 2)
            local key = z .. ':' .. i
            if d > 15 and not (skip_checked and V.checked[key])
               and not (bad and math.sqrt((x - bad.x) ^ 2 + (y - bad.y) ^ 2) < 60) and (not bd or d < bd) then
                best, bd, bi = {x = x, y = y}, d, key
            end
        end
        return best, bd, bi
    end
    local s, d, k = pick(true)
    if not s then V.checked = {}; s, d, k = pick(true) end
    if s then V.checked[k] = true end
    return s, d
end
N.VW = nil
function N.vw_say(V, text)
    V.last_say = os.clock()
    if V.reply then V.reply(my_name() .. ': ' .. text) end
    dbg('voidwalker: ' .. text)
end
function N.vw_stop(why)
    local V = N.VW
    if not V then return false end
    V.on = false
    N.VW = nil
    if N.MW then windower.ffxi.run(false); N.MW = nil end
    windower.ffxi.run(false)
    if V.fighting and aa_whitelist_set then pcall(aa_whitelist_set, nil) end
    if V.reply then V.reply(string.format('%s: farm %s stopped (%s) -- %d kill%s of it, %d other Voidwalker%s.', my_name(), V.tname or V.target.name,
        tostring(why or 'stopped'), V.kills, V.kills == 1 and '' or 's', V.others, V.others == 1 and '' or 's')) end
    return true
end
-- the abyssite's lines while resting
windower.register_event('incoming text', function(original)
    local V = N.VW
    if not V or type(original) ~= 'string' then return end
    if original:find('[AA]', 1, true) then return end   -- v7.87: AA's own lines aren't the game's
    local low = original:lower()
    if low:find('abyssite', 1, true) or low:find('voidwalker', 1, true) or (V.healing and (low:find('beam', 1, true) or low:find('yalm', 1, true))) then
        local clean = original:gsub('[%z\1-\31\127-\255]', '')
        V.msgs[#V.msgs + 1] = {t = os.clock(), text = clean, low = clean:lower()}
        if #V.msgs > 20 then table.remove(V.msgs, 1) end
        dbg('voidwalker: game says "' .. clean .. '"')
    end
end)
-- one /heal: what the abyssite said -> {none | nolight | faint | beam (d, dx, dy, tier)}
N.VW_DIR = {north = {0, 1}, south = {0, -1}, east = {1, 0}, west = {-1, 0}}
function N.vw_read(lines)
    local r = {kind = 'none'}
    for _, m in ipairs(lines) do
        local l = m.low
        if l:find('no light', 1, true) then r.kind = 'nolight' end
        if l:find('light', 1, true) and not l:find('no light', 1, true) and r.kind == 'none' then r.kind = 'faint' end
        local d = l:match('(%d+)%s*yalm')
        local dx, dy = 0, 0
        for w in l:gmatch('%a+') do
            for key, v in pairs(N.VW_DIR) do
                local a, b = w:find(key, 1, true)
                if a then dx, dy = dx + v[1], dy + v[2] end
            end
        end
        if d or dx ~= 0 or dy ~= 0 then
            if l:find('feebl') then r.tier = 1 elseif l:find('soft') then r.tier = 2
            elseif l:find('solid') then r.tier = 3 elseif l:find('strong') then r.tier = 4 end
            if dx ~= 0 or dy ~= 0 then
                local n = math.sqrt(dx * dx + dy * dy)
                r.kind, r.dx, r.dy, r.d = 'beam', dx / n, dy / n, tonumber(d) or r.d
            elseif d then r.d = tonumber(d) end
        end
    end
    return r
end
-- a monster that came up claimed to you / with the hunted name, close by
function N.vw_popped(V, before)
    local p = windower.ffxi.get_player()
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if type(name) == 'string' and name ~= '' and not before[idx] then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and (m.hpp or 0) > 0 and m.spawn_type == 16 and math.sqrt(m.distance or 9999) < 25
               and ((p and m.claim_id == p.id) or N.VW_T[name:lower()] or N.vw_is_t(V, name)) then
                return m
            end
        end
    end
end
-- v7.91 (Mark, 12-28: "try to avoid the /heal near an aggresive mob so that we
-- don't get aggro"): a live mob within 20y that would aggro you (aggressive in
-- the zone's mob data, sight / hearing / magic / low HP, and not too low a level
-- for you -- nav.stealth_gap) -> the nearest such, or nil
function N.vw_threat()
    local p = windower.ffxi.get_player()
    local me_m = windower.ffxi.get_mob_by_target('me')
    if not (p and me_m and me_m.x and N.mob_zone_read) then return nil end
    local z = zone_id()
    local S = N.STZ
    if not (S and S.zone == z) then S = {zone = z, data = N.mob_zone_read(z)}; N.STZ = S end
    S.t = os.clock()
    local lvl = tonumber(p.main_job_level) or 99
    local gap = N.st_gap(lvl)   -- v8.07
    local agg = {}
    -- v8.14 (Mark, 12-28: "/heal near an aggressive mob doesn't matter if you you
    -- stealthed. But if the mob is TRUE, then try to avoid still if possible"): a
    -- mob your Sneak / Invisible already hides you from is no reason to step away;
    -- true sight / sound (T) always is
    local inv, snk = N.st_has(69), N.st_has(71)
    for _, e in ipairs(S.data and S.data.list or {}) do
        local f = e.flags or ''
        if f:find('A') and ((e.lmax or lvl) + gap >= lvl or N.aggro_known(z, e.name)) then
            local hidden = not f:find('T') and (inv or not f:find('s')) and (snk or not f:find('h'))
            if not hidden then agg[e.name:lower()] = true end
        end
    end
    local best, bd
    for _, mb in pairs(windower.ffxi.get_mob_array() or {}) do
        if mb and mb.spawn_type == 16 and mb.x and mb.name and (mb.hpp or 0) > 0 and (mb.claim_id or 0) == 0
           and agg[mb.name:lower()] then
            local d = math.sqrt((mb.x - me_m.x) ^ 2 + (mb.y - me_m.y) ^ 2)
            if d <= 20 and (not bd or d < bd) then best, bd = mb, d end
        end
    end
    return best, bd
end
function N.vw_heal(V)
    do   -- v7.91: not next to a mob that would aggro -- step away first
        local th, td = N.vw_threat()
        if th then
            local m = windower.ffxi.get_mob_by_target('me')
            if m and m.x then
                local dx, dy = m.x - th.x, m.y - th.y
                local n = math.sqrt(dx * dx + dy * dy)
                if n < 0.1 then dx, dy, n = 1, 0, 1 end
                local step = 28 - td
                N.vw_say(V, string.format('%s (aggressive) is %dy away -- stepping %dy off before resting.', th.name, math.floor(td + 0.5), math.floor(step + 0.5)))
                N.mw_nm_start('a spot away from ' .. th.name, zone_id(), m.x + dx / n * step, m.y + dy / n * step, V.ctx)
                local t0 = os.clock()
                coroutine.sleep(1)
                while N.VW == V and N.MW and os.clock() - t0 < 20 and not N.vw_attacker() do coroutine.sleep(0.5) end   -- v7.92: stop to fight
                if N.MW then windower.ffxi.run(false); N.MW = nil end
                V.moved = (V.moved or 0) + 1
                if V.moved <= 3 then return {kind = 'moved'} end
            end
        end
        V.moved = 0
    end
    local p = me()
    if not p or p.status ~= 0 then return nil end
    if N.mounted and N.mounted() then N.dismount_wait() end
    local before = {}
    for idx, name in pairs(windower.ffxi.get_mob_list() or {}) do
        if type(name) == 'string' and name ~= '' then
            local m = windower.ffxi.get_mob_by_index(idx)
            if m and m.valid_target and m.spawn_type == 16 then before[idx] = true end
        end
    end
    V.msgs = {}
    V.healing = true
    windower.ffxi.run(false)
    coroutine.sleep(0.5)
    send('input /heal on')
    local t0, pop = os.clock(), nil
    while N.VW == V and os.clock() - t0 < 7 do
        coroutine.sleep(0.5)
        pop = N.vw_popped(V, before)
        if pop then break end
        if #V.msgs > 0 and os.clock() - V.msgs[#V.msgs].t > 1.5 then break end
    end
    V.healing = false
    local pl = me()
    if pl and pl.status == 33 then send('input /heal off'); coroutine.sleep(2) end
    local r = N.vw_read(V.msgs)
    r.pop = pop or N.vw_popped(V, before)
    return r
end
-- v7.92 (Mark, 12-28: "//aa farm xxxx needs to fight mobs that are attacking the
-- character ... otherwise they could eventually die"): between Voidwalker fights
-- AutoAttack is stopped, so an Orcish Grappler that followed you kept hitting
-- you while AA walked and rested. A mob claimed by you / your party (or
-- targeting you) within 30y is fought first, wherever the farm is.
-- v7.98 (Mark, 12-28: "its not working... I have 5 mobs attacking my trusts right
-- now"): the mob tables' target / claim fields didn't show it -- every action a
-- monster aims at you or a party member (Trusts too: melee, TP moves, spells)
-- is seen and kept 15 s: that monster is an attacker
N.VW_HIT = {}
windower.register_event('action', function(act)
    if not (N.VW or (N.PF and N.PF.on == true) or (N.RF and N.RF.on)) or type(act) ~= 'table' or not act.actor_id or not act.targets then return end   -- v8.87: + pop farm
    local c = act.category
    if c ~= 1 and c ~= 4 and c ~= 7 and c ~= 8 and c ~= 11 then return end
    if N.VW_HIT[act.actor_id] and os.clock() - N.VW_HIT[act.actor_id] < 5 then return end   -- v8.04: noted just now
    local ids = N.VW_PIDS
    if not ids or os.clock() - (N.VW_PIDS_T or 0) > 2 then   -- v8.04: your party's ids, every 2 s at most
        ids = {}
        local p = windower.ffxi.get_player()
        if p then ids[p.id] = true end
        local pty = windower.ffxi.get_party() or {}
        for _, k in ipairs({'p1', 'p2', 'p3', 'p4', 'p5'}) do
            local m = pty[k]
            if type(m) == 'table' and m.mob and m.mob.id then ids[m.mob.id] = true end
        end
        N.VW_PIDS, N.VW_PIDS_T = ids, os.clock()
    end
    if ids[act.actor_id] then return end   -- one of yours acting
    local hit = false
    for _, tg in ipairs(act.targets) do if tg and ids[tg.id] then hit = true; break end end
    if not hit then return end
    local a = windower.ffxi.get_mob_by_id(act.actor_id)
    if not (a and a.spawn_type == 16) then return end
    for _, tg in ipairs(act.targets) do
        if tg and ids[tg.id] then N.VW_HIT[act.actor_id] = os.clock(); return end
    end
end)
function N.vw_attacker()
    local p = windower.ffxi.get_player()
    local me_m = windower.ffxi.get_mob_by_target('me')
    if not (p and me_m and me_m.x) then return nil end
    local ids = {[p.id] = true}
    local idx = {[me_m.index] = true}   -- v7.97: whom it is hitting -- you, your Trusts, your party
    local pty = windower.ffxi.get_party() or {}
    for _, k in ipairs({'p1', 'p2', 'p3', 'p4', 'p5'}) do
        local m = pty[k]
        if type(m) == 'table' and m.mob and m.mob.id then ids[m.mob.id] = true; idx[m.mob.index] = true end
    end
    local best, bd
    for _, mb in pairs(windower.ffxi.get_mob_array() or {}) do
        if mb and mb.spawn_type == 16 and mb.x and (mb.hpp or 0) > 0 and mb.valid_target
           and (ids[mb.claim_id or 0] or (mb.status == 1 and mb.target_index and idx[mb.target_index])
                or (N.VW_HIT[mb.id] and os.clock() - N.VW_HIT[mb.id] < 15)) then   -- v7.98: seen hitting you / a Trust
            local d = math.sqrt((mb.x - me_m.x) ^ 2 + (mb.y - me_m.y) ^ 2)
            if d <= 30 and (not bd or d < bd) then best, bd = mb, d end
        end
    end
    for id, tm in pairs(N.VW_HIT) do if os.clock() - tm > 60 then N.VW_HIT[id] = nil end end   -- v7.98: tidy
    return best
end
-- v8.87 (Mark, 12-29 12:30: "im getting attacked by heerocasphonx right now and I am not
-- attacking back"): at 12:26:25 the kill step for Resilient Mane ended as AA pulled the next
-- Hieracosphinx; the farm went for visitant time with AutoAttack stopped, and the sphinx hit
-- you all the way. In a pop farm, a mob on you / your party (claimed, targeting, or seen
-- hitting in the last 15 s, within 30y) while AutoAttack isn't fighting: every walk waits,
-- AA fights that one mob (by its ID), then the farm goes on
function N.pf_defend_tick()
    local PF = N.PF
    -- v8.91: a route farm's walk too (13:45: "Jaguarundi dealt with" -- then the farm pop:Muscaliet
    -- walk went on 70 s with another Jaguarundi hitting you): whenever AutoAttack isn't fighting
    if N.DEFEND or N.VW or not ((PF and PF.on == true) or (N.RF and N.RF.on)) then return end
    local now = os.clock()
    if now < (N.DEF_T or 0) then return end
    N.DEF_T = now + 1
    if aa_auto_on and aa_auto_on() then return end
    local mob = N.vw_attacker()
    if not mob then return end
    N.DEF_IGN = N.DEF_IGN or {}
    if (N.DEF_IGN[mob.id] or 0) > now then return end   -- v9.09: one it couldn't fight a moment ago
    N.DEFEND = mob.id
    coroutine.schedule(function()
        local say = function(s) if PF and PF.on then N.pf_say(PF, s) elseif N.RF.reply then N.RF.reply(my_name() .. ': ' .. s) end end
        say(string.format('%s is attacking you -- fighting it before going on.', tostring(mob.name)))
        windower.ffxi.run(false)
        local prev = nil   -- v8.91: the route farm's whitelist back after
        if N.RF and N.RF.on and aa_mob_whitelist then
            local wl = aa_mob_whitelist()
            if type(wl) == 'table' then prev = {}; for k, v in pairs(wl) do prev[k] = v end end
        end
        if aa_whitelist_set then pcall(aa_whitelist_set, {mob.id}) end
        send('aa pull')
        local t0, gone = os.clock(), nil
        local function going() return (PF and PF.on and N.PF == PF) or (N.RF and N.RF.on) end
        local again = os.clock()
        -- v9.09 (16:09-16:25: the farm stood silent 15+ min): no harm done to it in 45 s (out of
        -- reach, behind walls, not really on you) -> left alone for 2 min and the farm goes on
        local hp0, hit_t = mob.hpp or 100, os.clock()
        dbg(string.format('defend: %s (%d) at %d%% -- fighting it first.', tostring(mob.name), mob.id, hp0))
        while going() and os.clock() - t0 < 300 do
            coroutine.sleep(1)
            local m = windower.ffxi.get_mob_by_id(mob.id)
            if m and (m.hpp or 100) < hp0 then hp0, hit_t = m.hpp, os.clock() end
            if m and os.clock() - hit_t > 45 then
                N.DEF_IGN[mob.id] = os.clock() + 120
                dbg(string.format('defend: %s not hurt in 45 s -- left alone for 2 min, the farm goes on.', tostring(mob.name)))
                say(string.format('%s: could not get at it in 45 s -- leaving it, going on.', tostring(mob.name)))
                break
            end
            -- v9.08: AutoAttack stopped under it (a step's end): on again, on that mob
            if m and m.valid_target and (m.hpp or 0) > 0 and aa_running and not aa_running() and os.clock() - again > 3 then
                again = os.clock()
                if aa_whitelist_set then pcall(aa_whitelist_set, {mob.id}) end
                send('aa pull')
            end
            if not m or not m.valid_target or (m.hpp or 0) == 0 then
                gone = gone or os.clock()
                if os.clock() - gone > 2 then break end
            else gone = nil end
        end
        if PF then PF.keep_t = os.clock() + 3 end
        N.stop_guard = os.clock()
        send('aa stop')
        -- v9.02 (Mark, 12-29 14:49: "the farm seems like its waiting for a specific Jaguarundi??? it should
        -- be farming all of them by name"): the list saved when this fight began was put back -- at
        -- 14:48:26 that was the Hieracosphinx step's, though the farm had moved on to Jaguarundi at
        -- 14:48:23: AA pulled only Hieracosphinx. The farm's list now, whatever it is
        local cur = N.RF and N.RF.on and N.RF.wl_list
        if aa_whitelist_set then pcall(aa_whitelist_set, (cur and #cur > 0) and cur or ((N.RF and N.RF.on and prev and next(prev)) and prev or nil)) end
        coroutine.sleep(1)
        N.DEFEND = nil
        N.UA_T = 0
        -- v8.91: one more on you: the next one now, not the walk
        if going() then say(tostring(mob.name) .. ' dealt with -- going on.') end
    end, 0)
end
-- v8.92 (Mark, 12-29 13:49: "it just ran right by Minhocao"): on the walk for Muscaliet (13:48)
-- the farm went past Minhocao, up, its key item still needed. Now, in a pop farm, a timed NM
-- of the plan (one that spawns on its own) seen up, unclaimed, within 60y: the step now
-- ends and that NM is next
function N.pf_opp_tick()
    local PF = N.PF
    if not (PF and PF.on == true) or N.DEFEND or not PF.P then return end
    local now = os.clock()
    if now < (PF.opp_t or 0) then return end
    PF.opp_t = now + 1
    -- v8.97 (Mark, 12-29 14:34: "if a nm is on the to do list, and the character sees it, lets
    -- get it instead of walking past it"): this waited for AutoAttack to be stopped -- but on
    -- the farm's walks it runs (pull mode, the farm's whitelist), so it never looked (14:32-
    -- 14:34, Minhocao up by the walk to Muscaliet). Now: whenever you aren't in a fight
    local pl = windower.ffxi.get_player()
    if not pl or pl.status == 1 then return end
    local cur = PF.cur_st
    if now >= (PF.camp_t2 or 0) then   -- the plan's timed NMs, every 15 s
        PF.camp_t2 = now + 15
        local _, items, kis = N.pf_have(PF)
        local _, _, steps = N.pops_plan(PF.P, PF.q, items, kis, PF.only)
        local c = {}
        for _, s in ipairs(steps or {}) do if s.k == 'camp' and s.mob then c[N.pops_norm(s.mob)] = s.mob end end
        PF.camp_names = c
    end
    if not (PF.camp_names and next(PF.camp_names)) then return end
    local me_m = windower.ffxi.get_mob_by_target('me')
    if not (me_m and me_m.x) then return end
    for _, mb in pairs(windower.ffxi.get_mob_array() or {}) do
        if mb and mb.spawn_type == 16 and mb.name and (mb.hpp or 0) > 0 and mb.valid_target and mb.x and (mb.claim_id or 0) == 0 then
            local nm = PF.camp_names[N.pops_norm(mb.name)]
            if nm and not (cur and cur.k == 'camp' and cur.mob == nm) then
                local d = math.sqrt((mb.x - me_m.x) ^ 2 + (mb.y - me_m.y) ^ 2)
                if d <= 75 then   -- v8.97: was 60
                    PF.opp_t = now + 30
                    PF.prefer = nm
                    PF.due = PF.due or {}
                    PF.due[nm] = nil
                    N.pf_say(PF, string.format('%s is up %dy away and unclaimed -- going for it now (you need its key item); the step before after.', N.pops_pretty(nm), math.floor(d + 0.5)))
                    if N.RF and N.RF.on then N.rf_stop('pop farm: ' .. N.pops_pretty(nm) .. ' is up nearby') end
                    return
                end
            end
        end
    end
end

-- ===========================================================================
-- v9.15 (Mark, 12-29 22:25: "If AA is constantly aware of all MOBS in range, then it should
-- have known it was popped (not by the character), and then was claimed, and then killed,
-- and logged that timing ... lets increase the awareness of AA Farm to track all mobs within
-- range for understanding of what is where, when, and killed when, for proper planning").
-- Where every mob spawns / roams / respawns was learned already (mob learning, data/mobs/).
-- New: the NMs -- the pop farm's NMs and every NM of aa_nms.lua in this zone -- are watched
-- once a second: up (popped / spawned), claimed (by whom), killed (when, by whom). Each
-- event goes to data/nm_log/<zone>.txt (one line, appended -- nothing kept in memory but
-- the few NMs in sight). For the farm:
--   * someone else's NM of the plan up: its step waits (other steps meanwhile) until it dies;
--   * it died: its kill time is kept (@nmk:, as for your own kills) -- a timed NM's respawn
--     wait counts from it, a pop NM's ??? is free again;
--   * aa farm status says what was seen ("Abas: killed by Foo 22:17 (up 2 min)").
-- A kill is "seen" when its HP hits 0, or it vanishes with you within 40y (in sight).
-- ===========================================================================
N.NMW = N.NMW or {zone = 0, ids = {}, recent = {}, t = 0}
function N.nmw_names()
    local z = zone_id()
    local W = N.NMW
    if W.names_z ~= z then   -- the zone's NMs from aa_nms.lua (read once per zone, names only)
        W.names_z, W.znames = z, {}
        local ok, list = pcall(function() local c = loadfile(windower.addon_path .. 'aa_nms.lua'); return c and c() end)
        if ok and type(list) == 'table' then
            for _, line in ipairs(list) do
                local n, zz = tostring(line):match('^([^\t]+)\t(%d+)')
                if n and tonumber(zz) == z then W.znames[N.pops_norm(n)] = n end
            end
        end
        collectgarbage('step', 200)
    end
    local plan = {}
    local P = N.PF and N.PF.P
    if P then
        for _, e in ipairs(P.nm or {}) do plan[N.pops_norm(e.name)] = e.name end
        for _, d in ipairs(P.drop or {}) do if d.nm or W.znames[N.pops_norm(d.name)] then plan[N.pops_norm(d.name)] = d.name end end   -- v9.22
    end
    return W.znames, plan
end
function N.nmw_ours()
    local o = {}
    local pt = windower.ffxi.get_party() or {}
    for _, k in ipairs({'p0', 'p1', 'p2', 'p3', 'p4', 'p5', 'a10', 'a11', 'a12', 'a13', 'a14', 'a15', 'a20', 'a21', 'a22', 'a23', 'a24', 'a25'}) do
        local m = pt[k] and pt[k].mob
        if m and m.id then o[m.id] = true; if m.pet_index then local pm = windower.ffxi.get_mob_by_index(m.pet_index); if pm then o[pm.id] = true end end end
    end
    return o
end
function N.nmw_log(rec, ev, who)
    local W = N.NMW
    local line = string.format('%s\t%s\t%d\t%s\t%s\t%d,%d', os.date('%Y-%m-%d %H:%M:%S'), rec.name, rec.id, ev, who or '', math.floor((rec.x or 0) + 0.5), math.floor((rec.y or 0) + 0.5))
    local dir = windower.addon_path .. 'data/nm_log/'
    if not W.dir_ok then
        W.dir_ok = true
        if windower.create_dir and not (windower.dir_exists and windower.dir_exists(dir)) then pcall(windower.create_dir, dir) end
    end
    local f = io.open(dir .. tostring(W.zone) .. '.txt', 'a')
    if f then f:write(line .. '\n'); f:close() end
    dbg('NM WATCH: ' .. line)
end
function N.nmw_get(name)   -- the latest seen of an NM: {up=, claim=, by=, dead=, mine=}
    return N.NMW.recent[N.pops_norm(name)]
end
function N.nmw_tick()
    local now = os.clock()
    local W = N.NMW
    if now < (W.t or 0) then return end
    W.t = now + 1
    local z = zone_id()
    if W.zone ~= z then W.zone, W.ids, W.recent = z, {}, {} end
    local me = windower.ffxi.get_mob_by_target('me')
    if not (me and me.x) then return end
    local znames, plan = N.nmw_names()
    if not (next(znames) or next(plan)) then return end
    local ours = N.nmw_ours()
    local PF = N.PF
    local seen = {}
    for _, x in pairs(windower.ffxi.get_mob_array() or {}) do
        if x.spawn_type == 16 and x.id and x.name and x.x then
            local nn = N.pops_norm(x.name)
            local pname = plan[nn]
            if pname or znames[nn] then
                local r = W.ids[x.id]
                if (x.hpp or 0) > 0 then
                    seen[x.id] = true
                    if not r then
                        r = {id = x.id, name = x.name, nn = nn, up = os.time(), claim = 0, plan = pname}
                        W.ids[x.id] = r
                        r.x, r.y = x.x, x.y
                        N.nmw_log(r, 'up', (x.claim_id or 0) ~= 0 and 'claimed' or 'unclaimed')
                        W.recent[nn] = {up = r.up, id = x.id}
                    end
                    r.x, r.y, r.hpp, r.seen = x.x, x.y, x.hpp, now
                    r.d = math.sqrt((x.x - me.x) ^ 2 + (x.y - me.y) ^ 2)
                    local c = tonumber(x.claim_id) or 0
                    if c ~= r.claim then
                        r.claim = c
                        if c ~= 0 then
                            local cm = windower.ffxi.get_mob_by_id(c)
                            r.by, r.mine = cm and cm.name or tostring(c), ours[c] or false
                            N.nmw_log(r, 'claimed', r.by .. (r.mine and ' (you/party)' or ''))
                            local rc = W.recent[nn] or {}
                            rc.claim, rc.by, rc.mine, rc.dead = os.time(), r.by, r.mine, nil
                            W.recent[nn] = rc
                            if pname and not r.mine and PF and PF.on then
                                N.pf_say(PF, string.format('%s is up and %s has it (%dy away) -- its step waits until it dies; other steps meanwhile.', N.pops_pretty(pname), r.by, math.floor(r.d + 0.5)))
                            end
                        end
                    end
                    if pname and r.claim ~= 0 and not r.mine and PF and PF.on then   -- someone else's: its step waits
                        PF.due = PF.due or {}
                        PF.due[pname] = os.clock() + 120
                    end
                elseif r and not r.dead then
                    r.dead = true
                    N.nmw_dead(r, ours)
                end
            end
        end
    end
    for id, r in pairs(W.ids) do
        if not seen[id] and not r.dead then
            if (r.d or 99) <= 40 and now - (r.seen or 0) < 5 then   -- vanished in sight: killed
                r.dead = true
                N.nmw_dead(r, ours)
            elseif now - (r.seen or 0) > 600 then
                W.ids[id] = nil   -- out of sight 10 min: let go
            end
        elseif r.dead and now - (r.seen or 0) > 60 then
            W.ids[id] = nil
        end
    end
end
function N.nmw_dead(r, ours)
    local W = N.NMW
    local t = os.time()
    local by = r.by or 'unknown'
    N.nmw_log(r, 'killed', by .. (r.mine and ' (you/party)' or '') .. string.format(' up %ds', t - (r.up or t)))
    local rc = W.recent[r.nn] or {}
    rc.dead, rc.by, rc.mine, rc.upfor = t, by, r.mine, t - (r.up or t)
    W.recent[r.nn] = rc
    local PF = N.PF
    if not N.used then return end
    -- as the chat line does for your own kills (v8.98): the kill time kept on disk -- v9.22: for
    -- every NM watched (its record may be older than the farm: Adze 08:24:53, farm 08:25)
    local k = '@nmk:' .. r.nn
    if t - (tonumber(N.used[k]) or 0) > 60 then N.used[k] = t; pcall(save_char) end
    if not r.plan and PF and PF.P then local _, plan = N.nmw_names(); r.plan = plan and plan[r.nn] end
    if not (r.plan and PF and PF.P) then return end
    if PF.due then for kk in pairs(PF.due) do if N.pops_norm(kk) == r.nn then PF.due[kk] = nil end end end
    if PF.on and not r.mine then
        N.pf_say(PF, string.format('%s was killed by %s at %s (it was up %s) -- kept for planning; its step is worked out again.',
            N.pops_pretty(r.plan), by, os.date('%H:%M', t), N.pf_mins(rc.upfor)))
    end
end
function N.nmw_status(reply)
    local W = N.NMW
    local parts = {}
    for nn, rc in pairs(W.recent or {}) do
        local nm = (W.znames and W.znames[nn]) or nn
        if rc.dead then
            parts[#parts + 1] = string.format('%s killed %s by %s', N.pops_pretty(nm), os.date('%H:%M', rc.dead), rc.mine and 'you' or tostring(rc.by))
        elseif rc.claim then
            parts[#parts + 1] = string.format('%s up, %s has it (since %s)', N.pops_pretty(nm), rc.mine and 'you' or tostring(rc.by), os.date('%H:%M', rc.claim))
        elseif rc.up then
            parts[#parts + 1] = string.format('%s up, unclaimed (since %s)', N.pops_pretty(nm), os.date('%H:%M', rc.up))
        end
    end
    if #parts > 0 then reply('   NMs seen here: ' .. table.concat(parts, '; ') .. '.') end
end
function N.vw_fight(V, mob, plain)
    V.fighting = true
    do   -- v7.94 (Mark: "thats fine, sounds good"): the other one of the target's tier popped
        local vt = N.VW_T[tostring(mob.name):lower()]
        if not plain and vt and not N.vw_is_t(V, vt.name) and vt.tier == V.target.tier then
            N.vw_say(V, string.format('%s popped, not %s -- the same abyssite finds both and it is claimed to you, so it is fought; its kill can turn the %s Abyssite up too.',
                mob.name, V.target.name, N.vw_kiname(V.target.g, vt.tier)))
        end
    end
    N.vw_say(V, plain and string.format('%s is attacking you -- fighting it first.', mob.name) or string.format('%s is up -- fighting it.', mob.name))
    -- v8.17 (Mark, 12-28: "after a mob aggros me while farming, it seems to auto-pull
    -- another mob near by that isn't aggro to me"): the whitelist held the NAME, so
    -- at the kill AA switched to the next Bat Eye in range and Provoked it (19:37:08).
    -- Now only that mob (by its ID) -- a second one that is really on you is fought
    -- next by the farm itself
    if aa_whitelist_set then pcall(aa_whitelist_set, {mob.id}) end
    send('aa pull')
    local t0 = os.clock()
    local gone_t = nil
    while N.VW == V and os.clock() - t0 < 900 do
        coroutine.sleep(1)
        local m = windower.ffxi.get_mob_by_id(mob.id)
        if not m or not m.valid_target or (m.hpp or 0) == 0 then
            gone_t = gone_t or os.clock()
            if os.clock() - gone_t > 2 then break end
        else gone_t = nil end
    end
    if N.VW ~= V then return false end
    N.stop_guard = os.clock()
    send('aa stop')
    if aa_whitelist_set then pcall(aa_whitelist_set, nil) end
    V.fighting = false
    local m = windower.ffxi.get_mob_by_id(mob.id)
    local dead = not m or (m.hpp or 0) == 0
    if dead and plain then   -- v7.92: one that attacked you -- not a Voidwalker
        N.vw_say(V, mob.name .. ' killed -- back to the hunt.')
        return dead
    end
    if dead then
        local nm = mob.name
        local tt = N.vw_is_t(V, nm)
        N.vw_day(nm)   -- v8.05: kills per day
        if tt then
            V.kills = V.kills + 1
            local k = 'vwkill:' .. nm
            local n = N.vw_count(nm)
            N.learned[k] = string.format('%d,%d', n + 1, os.time())
            N.learned['vwz:' .. nm .. ':' .. zone_id()] = os.time()   -- v8.05: the hour is per zone
            if N.save_learned then pcall(N.save_learned) end
            N.vw_say(V, string.format('%s killed (%d this farm, %d in all) -- back in %s in 60:00%s.', nm, V.kills, n + 1, zname(zone_id()),
                #V.zones > 1 and ' (each zone has its own hour)' or ''))
            if V.goal and n + 1 >= V.goal then
                tt.done = true
                N.vw_say(V, string.format('%s: %d kills in all -- the target of %d is reached.', nm, n + 1, V.goal))
            end
        else
            if N.save_learned then pcall(N.save_learned) end
            V.others = V.others + 1
            N.vw_say(V, string.format('%s killed (%d Voidwalker%s this farm).', nm, V.others, V.others == 1 and '' or 's'))
        end
        coroutine.sleep(4)   -- a new key item comes after the kill
        -- v7.88 (Mark, 12-28: "it just killed Quagmire, but did the clear abyssite
        -- turn into colorful?"): say what the abyssite is now
        local g = V.target.g
        local up = nil
        for tr = 4, 2, -1 do if has_ki(N.vw_ki(g, tr)) and not (V.kis and V.kis[tr]) then up = tr; break end end
        V.kis = {}
        for tr = 1, 4 do V.kis[tr] = has_ki(N.vw_ki(g, tr)) end
        local tk = 'vwtries:' .. g.key .. ':' .. tostring(V.hunt or 1)   -- v7.94: kept across reloads
        if up then
            N.vw_say(V, string.format('the abyssite turned %s after %d kill%s -- tier %d from now on.', N.vw_kiname(g, up),
                (tonumber(N.learned[tk]) or 0) + 1, (tonumber(N.learned[tk]) or 0) == 0 and '' or 's', up))
            do   -- v8.05: how many kills each upgrade took (the last 10)
                local uk = 'vwup:' .. g.key .. ':' .. tostring(V.hunt or 1)
                local L = {}
                for x in tostring(N.learned[uk] or ''):gmatch('%d+') do L[#L + 1] = x end
                L[#L + 1] = tostring((tonumber(N.learned[tk]) or 0) + 1)
                while #L > 10 do table.remove(L, 1) end
                N.learned[uk] = table.concat(L, ',')
            end
            N.learned[tk] = nil
            if N.save_learned then pcall(N.save_learned) end
        elseif V.hunt and V.hunt < V.target.tier then
            V.tries = (tonumber(N.learned[tk]) or 0) + 1
            N.learned[tk] = V.tries
            if N.save_learned then pcall(N.save_learned) end
            N.vw_say(V, string.format('the abyssite is still %s (%d kill%s of tier %d so far) -- hunting another.', N.vw_kiname(g, V.hunt),
                V.tries, V.tries == 1 and '' or 's', V.hunt))
        end
        if V.goal then   -- v8.05: every target at its kill target -> done
            local all = true
            for _, x in ipairs(V.targets) do if not x.done then all = false end end
            if all then N.vw_stop('kill target of ' .. V.goal .. ' reached') end
        end
    end
    return dead
end
function N.vw_goto_zone(V, z)
    if zone_id() == z then return true end
    -- v8.02: leaving a town with a Curio Vendor Moogle; v8.09: short of Instant Warp / pots: one first
    -- v8.12 (Mark, 12-28: "If I am out running //aa nav, //aa farm, dont take me back to
    -- town for pots and stuff.. that is just stuff to top off when in town and going
    -- out"): no side trip from the field -- topped up only when a trip leaves a town (v8.10)
    if N.TOWN[zone_id()] then N.warp_restock(V.ctx, V.reply or function() end) end
    V.going = true   -- v7.90: no Trusts until there
    N.vw_say(V, 'going to ' .. zname(z) .. '.')
    local o, label = best_for('#z' .. z)
    if not o then N.vw_say(V, 'no way to ' .. zname(z) .. ' found.'); return false end
    run_option(o, V.ctx, label, '#z' .. z)
    local t0 = os.clock()
    while N.VW == V and zone_id() ~= z and os.clock() - t0 < (N.STOCKING and 2400 or 900) do coroutine.sleep(2) end   -- v8.10: a stock-up first takes longer
    V.going = nil
    if zone_id() ~= z then return false end
    coroutine.sleep(5)
    return true
end
-- v8.05 (Mark, 12-28): several targets ("aa farm Feuerunke Erebus"), a kill target
-- ("aa farm Feuerunke 6"), the hour kept per zone ("Voidwalker NMs have a timer
-- specific to zone ... lets hit up the other 3 zones"), rest on low HP, history
function N.vw_parse(words)
    local w = {}
    for _, x in ipairs(words or {}) do w[#w + 1] = tostring(x) end
    local goal = nil
    if #w > 1 and tonumber(w[#w]) then goal = math.floor(tonumber(w[#w])); w[#w] = nil end
    if goal and goal < 1 then goal = nil end
    local L, i = {}, 1
    while i <= #w do
        local hit = nil
        for j = #w, i, -1 do
            local vt = N.VW_T[table.concat(w, ' ', i, j):lower()]
            if vt then hit = vt; i = j + 1; break end
        end
        if not hit then return nil end
        local dup = false
        for _, x in ipairs(L) do if x == hit then dup = true end end
        if not dup then L[#L + 1] = hit end
    end
    if #L == 0 then return nil end
    return L, goal
end
function N.vw_is_t(V, name)
    for _, x in ipairs(V.targets or {}) do if x.name == name then return x end end
end
function N.vw_count(name) return tonumber(tostring(N.learned['vwkill:' .. name] or ''):match('^(%d+)')) or 0 end
function N.vw_left(name, z)   -- seconds until it is back in zone z (nil = up)
    local kt = tonumber(N.learned['vwz:' .. name .. ':' .. tostring(z)] or '')
    local l = kt and (3600 - (os.time() - kt)) or nil
    return (l and l > 0) and l or nil
end
-- nil = one of the targets (not done yet) is up in zone z; else the soonest it is
-- (a "no light" there in the last 10 min counts as 10 min)
function N.vw_zone_left(V, z)
    local best, up = nil, false
    for _, x in ipairs(V.targets) do
        if not x.done then
            local l = N.vw_left(x.name, z)
            if not l then up = true elseif not best or l < best then best = l end
        end
    end
    if up then best = nil end
    local nl = V.nl and V.nl[z] and 600 - (os.clock() - V.nl[z])
    if nl and nl > 0 then return math.max(nl, best or 0) end
    return best
end
function N.vw_counts(V)
    local L = {}
    for _, x in ipairs(V.targets) do L[#L + 1] = (#V.targets > 1 and (x.name .. ' ') or '') .. N.vw_count(x.name) end
    return table.concat(L, ', ') .. ' killed in all'
end
function N.vw_day(name)
    local k = 'vwday:' .. os.date('%Y-%m-%d') .. ':' .. name
    N.learned[k] = (tonumber(N.learned[k]) or 0) + 1
    local old = os.date('%Y-%m-%d', os.time() - 14 * 86400)
    for kk in pairs(N.learned) do
        local dd = type(kk) == 'string' and kk:match('^vwday:(%d+%-%d+%-%d+):')
        if dd and dd < old then N.learned[kk] = nil end
    end
end
-- low HP (nav.farm_rest_hp, 50%; 0 = off): /heal up to nav.farm_rest_full (90%) before going on
function N.vw_rest(V)
    local p = windower.ffxi.get_player()
    local lim = tonumber(opt('farm_rest_hp')) or 50
    if not (p and p.vitals and lim > 0 and (p.vitals.hpp or 100) < lim and p.status == 0) then return false end
    if N.vw_attacker() then return false end
    local full = tonumber(opt('farm_rest_full')) or 90
    N.vw_say(V, string.format('HP %d%% -- resting to %d%% before going on (nav.farm_rest_hp %d).', p.vitals.hpp, full, lim))
    V.phase = 'resting (low HP)'
    send('input /heal on')
    local t0 = os.clock()
    while N.VW == V and os.clock() - t0 < 240 do
        coroutine.sleep(1)
        p = windower.ffxi.get_player()
        if not (p and p.vitals) or (p.vitals.hpp or 0) >= full or N.vw_attacker() or (p.status ~= 33 and os.clock() - t0 > 5) then break end
    end
    p = windower.ffxi.get_player()
    if p and p.status == 33 then send('input /heal off'); coroutine.sleep(1.5) end
    return true
end
function N.vw_hist(reply)
    local days, ups, tries, tm = {}, {}, {}, {}
    for k, v in pairs(N.learned) do
        if type(k) == 'string' and k:sub(1, 2) == 'vw' then
            local d, nm = k:match('^vwday:(%d+%-%d+%-%d+):(.+)$')
            if d then days[d] = days[d] or {}; days[d][#days[d] + 1] = nm .. ' ' .. tostring(v) end
            local ua, ut = k:match('^vwup:(.+):(%d)$')
            if ua then ups[#ups + 1] = {a = ua, t = tonumber(ut), v = tostring(v)} end
            local ta, tt = k:match('^vwtries:(.+):(%d)$')
            if ta then tries[#tries + 1] = string.format('%s tier %s: %s kill(s) so far without turning up', ta, tt, tostring(v)) end
            local zn, zz = k:match('^vwz:(.+):(%d+)$')
            if zn then
                local l = N.vw_left(zn, zz)
                if l then tm[#tm + 1] = string.format('%s in %s back in %s', zn, zname(tonumber(zz)), N.ms(l)) end
            end
        end
    end
    local ds = {}
    for d in pairs(days) do ds[#ds + 1] = d end
    table.sort(ds, function(a, b) return a > b end)
    if #ds == 0 and #ups == 0 and #tries == 0 and #tm == 0 then return false end
    reply(my_name() .. ': Voidwalker kills per day:')
    for i = 1, math.min(#ds, 7) do
        table.sort(days[ds[i]])
        reply(string.format('%s:   %s: %s', my_name(), ds[i], table.concat(days[ds[i]], ', ')))
    end
    for _, u in ipairs(ups) do
        local n, s = 0, 0
        for x in u.v:gmatch('%d+') do n = n + 1; s = s + tonumber(x) end
        reply(string.format('%s:   %s abyssite tier %d -> %d took %s kill(s)%s', my_name(), u.a, u.t, u.t + 1, (u.v:gsub(',', ', ')),
            n > 1 and string.format(' (%.1f on average)', s / n) or ''))
    end
    for _, x in ipairs(tries) do reply(my_name() .. ':   ' .. x) end
    if #tm > 0 then reply(my_name() .. ':   timers: ' .. table.concat(tm, '; ')) end
    return true
end
function N.vw_loop(V)
    while N.VW == V and V.on do
        local now = os.clock()
        local g, need = V.target.g, V.target.tier
        local hunt = nil
        for tr = need, 1, -1 do   -- v7.85: its own tier, else the one below (to turn the abyssite up)
            if has_ki(N.vw_ki(g, tr)) then hunt = tr; break end
        end
        if not hunt then
            if need > 1 and has_ki(N.VW_KI.colorful) then
                N.vw_say(V, string.format('%s needs the %s Abyssite -- you hold another kind (a kill of this area\'s tier %d turns it up).', V.target.name, N.vw_kiname(g, need), need - 1))
            else
                -- v7.86: bought by hand once -> AA buys it (no menu)
                local L = N.kb_get(243, 'Assai Nybaem', N.VW_KI.clear)
                if L and N.vw_buy_clear(V, L) then hunt = 1
                elseif N.VW == V then
                    N.vw_say(V, 'no abyssite -- buy a Clear Abyssite (1,000 gil) from Assai Nybaem in Ru\'Lude Gardens (G-10) by hand once (AA learns it and buys it itself from then on), then aa farm ' .. V.target.name .. ' again. Walking you there.')
                    local o, label = best_for('#n243:-34:-77:Assai Nybaem')
                    if o then run_option(o, V.ctx, label, '#n243:-34:-77:Assai Nybaem') end
                end
            end
            if not hunt then return N.vw_stop('no abyssite') end
        end
        -- v7.93 (Mark, 12-28: "Yacumama has a 1 hour respawn time. after a colorful
        -- abyssite is gained, there is no point in /heal to get a mob pop until the
        -- 1 hour timer is up"): the hour counts from the last kill that was kept
        -- (vwkill:, saved) -- also after a reload / a new aa farm; no /heal till then
        -- (a Colorful /heal could pop the other tier 2 and turn the abyssite Blue)
        local left = nil
        if hunt == need and need >= 2 then
            -- v8.05 (Mark, 12-28: "Voidwalker NMs have a timer specific to zone. Instead of
            -- waiting an hour, lets hit up the other 3 zones and kill them there"): on its
            -- hour here -> the first zone of the area where it is up; on its hour in every
            -- zone -> wait in the zone where it is back first
            local zc = V.zones[V.zi]
            left = N.vw_zone_left(V, zc)
            if left then
                local bi, bl = nil, nil
                for i, zz in ipairs(V.zones) do
                    local l = N.vw_zone_left(V, zz)
                    if not l then bi, bl = i, nil; break end
                    if not bl or l < bl then bi, bl = i, l end
                end
                if bi and bi ~= V.zi then
                    N.vw_say(V, string.format('%s: back in %s in %s (each zone keeps its own hour) -- %s.', V.tname, N.ms(left), zname(zc),
                        bl and string.format('every zone is on its hour; waiting in %s, back there in %s', zname(V.zones[bi]), N.ms(bl))
                        or ('hunting in ' .. zname(V.zones[bi]))))
                    V.zi, V.wait_told, V.wander = bi, nil, 0
                end
                left = bl
            end
        end
        if left and left > 0 then
            if not V.wait_told then
                V.wait_told = true
                if zone_id() == V.zones[V.zi] and V.trust_zone ~= zone_id() then   -- v8.00: Trusts first
                    V.trust_zone, V.trust_t = zone_id(), os.clock()
                    N.trust_gate(V.ctx)
                end
                -- v7.96 (Mark, 12-28: "lets have the farm go back to the expected spawn
                -- location of the NM when the spawn time wait starts"): a Voidwalker
                -- comes back on one of the zone's spawn spots (any of them) -- AA waits
                -- on the spot with the most of them within the abyssite's 300y reach,
                -- so the first /heal when the hour is up finds it wherever it is
                local z = V.zones[V.zi]
                if N.vw_goto_zone(V, z) then
                    local w = N.vw_wait_spot(z)
                    local m = windower.ffxi.get_mob_by_target('me')
                    if w and m and m.x and math.sqrt((w.x - m.x) ^ 2 + (w.y - m.y) ^ 2) > 8 then
                        N.vw_say(V, string.format('%s respawns an hour after its last kill -- no /heal until then (%s); waiting at (%d, %d), %d of its %d spawn spots within the abyssite\'s reach.',
                            V.tname, N.ms(left), w.x, w.y, w.n, w.all))
                        N.mw_nm_start('the Voidwalker waiting spot', z, w.x, w.y, V.ctx, nil, 3)
                        local t0 = os.clock()
                        coroutine.sleep(1)
                        while N.VW == V and N.MW and os.clock() - t0 < 120 and not N.vw_attacker() do coroutine.sleep(0.5) end
                        if N.MW then windower.ffxi.run(false); N.MW = nil end
                    else
                        N.vw_say(V, string.format('%s respawns an hour after its last kill -- no /heal until then (%s); AA waits here.', V.tname, N.ms(left)))
                    end
                end
            end
            V.phase = string.format('waiting for %s -- back in %s in %s (%s)', V.tname, N.ms(left), zname(V.zones[V.zi]), N.vw_counts(V))   -- v8.03/v8.05
            if now - (V.last_say or 0) > 60 then N.vw_say(V, 'farm ' .. V.tname .. ' -- ' .. V.phase .. '.') end
            N.vw_rest(V)   -- v8.05
            -- v7.97 (Mark, 12-28: "when an aa farm is running, need to kill the mobs that
            -- attack the character/player... they are being ignored"): the hour's wait
            -- only slept -- three Orcs beat on Joachim for minutes. Checked every second.
            local a = N.vw_attacker()
            if a then N.vw_fight(V, a, not N.VW_T[tostring(a.name):lower()])
            else
                for _ = 1, 5 do
                    if N.VW ~= V or N.vw_attacker() then break end
                    coroutine.sleep(1)
                end
            end
        else
            V.hunt = hunt
            V.wait_told = nil   -- v7.96: the next wait walks to the waiting spot again
            local z = V.zones[V.zi]
            if not N.vw_goto_zone(V, z) then
                V.zi = V.zi % #V.zones + 1
                coroutine.sleep(2)
            else
                -- v8.00 (Mark, 12-28: "as soon as /aa farm xxxx is ran, and the character is in
                -- the right zone, trusts need to be next, before looking for fights or /heal to
                -- pop or check on mobs"): once per zone (and again if some are missing)
                if V.trust_zone ~= zone_id() or (aa_trusts_short and aa_trusts_short() > 0 and os.clock() - (V.trust_t or 0) > 60) then
                    V.trust_zone, V.trust_t = zone_id(), os.clock()
                    N.trust_gate(V.ctx)
                end
                N.vw_rest(V)   -- v8.05 (Mark: low-HP safety)
                local p = me()
                if p and p.status == 33 then send('input /heal off'); coroutine.sleep(2)   -- still resting: up
                elseif p and p.status ~= 0 then   -- fighting / mounted: wait it out
                    if p.status == 1 then coroutine.sleep(2) else coroutine.sleep(1) end
                elseif N.MW then coroutine.sleep(1)
                elseif N.vw_attacker() then   -- v7.92: something is on you: fight it first
                    local a = N.vw_attacker()
                    if a then N.vw_fight(V, a, not (N.VW_T[tostring(a.name):lower()])) end
                else
                    local r = N.vw_heal(V)
                    if N.VW ~= V then return end
                    if r and r.pop then
                        N.vw_fight(V, r.pop)
                        V.empty = 0
                    elseif r and r.kind == 'moved' then   -- v7.91: stepped off an aggressive mob, rest from here
                        coroutine.sleep(0.5)
                    elseif not r or r.kind == 'none' then
                        V.none = (V.none or 0) + 1
                        if V.none >= 3 then
                            N.vw_say(V, 'the abyssite says nothing when resting here -- see the log for what the game said; trying the next zone.')
                            V.none, V.zi = 0, V.zi % #V.zones + 1
                        end
                    elseif r.kind == 'nolight' then
                        V.nl = V.nl or {}; V.nl[z] = os.clock()   -- v8.05: none here for 10 min
                        V.empty = (V.empty or 0) + 1
                        N.vw_say(V, string.format('nothing to find in %s right now -- next zone.', zname(z)))
                        V.zi = V.zi % #V.zones + 1
                        if V.empty >= #V.zones then
                            V.empty = 0
                            N.vw_say(V, 'none in any of the zones -- trying again in 2 minutes.')
                            coroutine.sleep(120)
                        end
                    else
                        V.none, V.empty = 0, 0
                        local m = windower.ffxi.get_mob_by_target('me')
                        if m and m.x then
                            local dx, dy, step, spot, stop = nil, nil, nil, nil, 1
                            -- v7.94 (Mark: "please avoid the blue and focus only on clear and
                            -- colorful... AVOID blue"): a beam of a tier above the one hunted
                            -- (solidly = tier 3, Krabkatoa: popping it breaks the Blue) is not
                            -- followed -- its spot is avoided (60y, 3 min) and spawn spots
                            -- away from it are checked instead
                            local avoid = r.kind == 'beam' and r.tier and r.tier > V.hunt and r.tier > V.target.tier
                            if avoid and m.x then
                                V.bad = {x = m.x + r.dx * (r.d or 50), y = m.y + r.dy * (r.d or 50), t = os.clock()}
                                N.vw_say(V, string.format('that beam is tier %d (%s) -- not going there; checking spawn spots away from it.',
                                    r.tier, r.tier == 3 and 'it would break the ' .. N.vw_kiname(V.target.g, 3) .. ' Abyssite' or 'not hunted'))
                            end
                            if r.kind == 'beam' and not avoid then
                                V.wander = 0   -- v7.88
                                dx, dy = r.dx, r.dy
                                -- v7.94 (Mark: "seems like the walking distance might be short a
                                -- bit"): the whole distance (it stopped 4y short of a spot already
                                -- 15y short); under 15y: 3y short -- it pops within 4y
                                if r.d then
                                    step = r.d >= 15 and math.min(r.d, 150) or (r.d - 3)
                                    if step < 1.5 then step = nil end
                                else step = 50 end
                            else   -- a faint light (or a beam avoided): the nearest spawn spot not checked yet
                                V.wander = (V.wander or 0) + 1
                                -- v7.88: 6 scouting walks and no beam: the next zone, back here later (v7.94: 8)
                                if V.wander > 8 and #V.zones > 1 then
                                    V.wander = 0
                                    V.zi = V.zi % #V.zones + 1
                                    N.vw_say(V, string.format('no beam after 8 scouting walks in %s -- trying %s.', zname(z), zname(V.zones[V.zi])))
                                    m = nil
                                end
                                if m then
                                    local sd
                                    spot, sd = N.vw_spot(V, z, m)
                                    if spot then
                                        dx, dy = (spot.x - m.x) / sd, (spot.y - m.y) / sd
                                        step, stop = sd, 3
                                    else
                                        local a = math.rad((V.wander * 100) % 360)
                                        dx, dy, step = math.cos(a), math.sin(a), 120
                                    end
                                end
                            end
                            if r.d and r.d <= 4 and not avoid then
                                V.close = (V.close or 0) + 1   -- right on it: rest again
                                if V.close > 2 then step = math.max(r.d, 2); V.close = 0 else step = nil end   -- v7.95: then run to it
                            end
                            if step and m then
                                local tx, ty = m.x + dx * step, m.y + dy * step
                                if spot then tx, ty = spot.x, spot.y end
                                V.phase = string.format('heading %s %dy (%s)', r.kind == 'beam' and not avoid and 'that way' or 'out', math.floor(step + 0.5),
                                    r.d and (r.d .. 'y to it') or 'no distance')
                                if r.kind == 'beam' and not avoid then
                                    N.vw_say(V, string.format('the abyssite points %s%s -- walking %dy.', N.vw_dirtxt(dx, dy),
                                        r.d and (' (' .. r.d .. 'y)') or '', math.floor(step + 0.5)))
                                else
                                    N.vw_say(V, string.format('%s -- to the nearest Voidwalker spawn spot, %s %dy (%d of 8).',
                                        avoid and 'avoiding that one' or 'faint light (one is alive, 300y+ away)', N.vw_dirtxt(dx, dy), math.floor(step + 0.5), V.wander))
                                end
                                if not spot and step < 12 then
                                    -- v7.95 (Mark, 12-28: "at 5 yalms message... he doesnt move... is
                                    -- there a better way?"): a few yalms is just run that way -- no mesh
                                    -- way (it found nothing to walk for so short a hop)
                                    N.vw_nudge(V, dx, dy, step)
                                else
                                    N.mw_nm_start(spot and 'a Voidwalker spawn spot' or 'the spot the abyssite pointed to', z, tx, ty, V.ctx, nil, stop)
                                    local t0 = os.clock()
                                    coroutine.sleep(1)
                                    while N.VW == V and N.MW and os.clock() - t0 < 90 and not N.vw_attacker() do coroutine.sleep(0.5) end   -- v7.92: stop to fight
                                    if N.MW then windower.ffxi.run(false); N.MW = nil end
                                end
                                coroutine.sleep(0.5)
                            end
                        end
                    end
                end
            end
        end
    end
end
-- v7.95: run straight that way until dist yalms are covered (3 s at most per 10y)
function N.vw_nudge(V, dx, dy, dist)
    local m0 = windower.ffxi.get_mob_by_target('me')
    if not (m0 and m0.x) then return end
    local x0, y0 = m0.x, m0.y
    local t0 = os.clock()
    windower.ffxi.run(dx, dy)
    while N.VW == V and os.clock() - t0 < 1 + dist * 0.35 do
        coroutine.sleep(0.1)
        local m = windower.ffxi.get_mob_by_target('me')
        if not (m and m.x) or math.sqrt((m.x - x0) ^ 2 + (m.y - y0) ^ 2) >= dist then break end
    end
    windower.ffxi.run(false)
end
-- v7.96: the zone's spawn spot with the most spawn spots within 280y (then the
-- smallest total distance to them) -- where to wait for a respawn
function N.vw_wait_spot(z)
    local L = N.VW_POS[z]
    if not L then return nil end
    local pts = {}
    for x, y in L:gmatch('(%-?%d+),(%-?%d+)') do pts[#pts + 1] = {x = tonumber(x), y = tonumber(y)} end
    local best, bn, bs
    for _, p in ipairs(pts) do
        local n, s = 0, 0
        for _, q in ipairs(pts) do
            local d = math.sqrt((p.x - q.x) ^ 2 + (p.y - q.y) ^ 2)
            if d <= 280 then n = n + 1 end
            s = s + d
        end
        if not bn or n > bn or (n == bn and s < bs) then best, bn, bs = p, n, s end
    end
    return best and {x = best.x, y = best.y, n = bn, all = #pts} or nil
end
function N.vw_dirtxt(dx, dy)
    local a = math.deg(math.atan2(dx, dy)) % 360
    local names = {'north', 'northeast', 'east', 'southeast', 'south', 'southwest', 'west', 'northwest'}
    return names[math.floor((a + 22.5) / 45) % 8 + 1]
end
function N.vw_start(ctx, T, reply, more, goal)
    if N.VW then N.vw_stop('restarted') end
    if N.RF and N.RF.on and N.rf_stop then N.rf_stop('voidwalker farm') end
    if aa_running and aa_running() then N.stop_guard = os.clock(); send('aa stop') end
    if T.tier == 4 then   -- Yilbegan: the area you're in (else San d'Oria's)
        for _, g in ipairs(N.VW_GROUPS) do for _, z in ipairs(g.zones) do if z == zone_id() then T.g = g end end end
    end
    local V = {on = true, target = T, ctx = ctx, reply = reply, kills = 0, others = 0, zi = 1, msgs = {}, zones = T.g.zones}
    for i, z in ipairs(V.zones) do if z == zone_id() then V.zi = i end end
    V.targets = {{name = T.name, tier = T.tier, g = T.g}}   -- v8.05: copies (done marks stay in this farm)
    for _, t2 in ipairs(more or {}) do V.targets[#V.targets + 1] = {name = t2.name, tier = t2.tier, g = t2.g} end
    V.goal = goal
    local nms, todo = {}, 0
    for _, x in ipairs(V.targets) do
        nms[#nms + 1] = x.name
        if goal and N.vw_count(x.name) >= goal then x.done = true else todo = todo + 1 end
        -- a kill time from before v8.05 (no zone kept): the area's first zone
        local kt = tonumber(tostring(N.learned['vwkill:' .. x.name] or ''):match(',(%d+)$'))
        local any = false
        for _, z in ipairs(V.zones) do if N.learned['vwz:' .. x.name .. ':' .. z] then any = true end end
        if kt and not any and os.time() - kt < 3600 then N.learned['vwz:' .. x.name .. ':' .. V.zones[1]] = kt end
    end
    V.tname = table.concat(nms, ' / ')
    if goal and todo == 0 then
        return reply(string.format('%s: %s -- %s already, the target of %d is reached; nothing to farm.', my_name(), V.tname, N.vw_counts(V), goal))
    end
    V.kis = {}   -- v7.88: the abyssites held at the start (a new one after a kill = turned up)
    for tr = 1, 4 do V.kis[tr] = has_ki(N.vw_ki(T.g, tr)) end
    N.VW = V
    local have = nil
    for tr = T.tier, 1, -1 do if has_ki(N.vw_ki(T.g, tr)) then have = tr; break end end
    reply(string.format('%s: farm %s (Voidwalker, %s, tier %d, %s Abyssite) -- %s; /heal to read the abyssite, walk where it points, fight what pops (aa farm stop ends it).',
        my_name(), V.tname, T.g.key, T.tier, N.vw_kiname(T.g, T.tier),
        not have and 'no abyssite for it yet' or have == T.tier and ('hunting it in ' .. zname(V.zones[V.zi])) or
        string.format('%s Abyssite: hunting tier %d until it turns up', N.vw_kiname(T.g, have), have)))
    if goal then reply(string.format('%s: stops at %d kills in all%s (%s so far).', my_name(), goal, #V.targets > 1 and ' of each' or '', N.vw_counts(V))) end
    coroutine.schedule(function() N.vw_loop(V) end, 0)
end
function aa_farm_command(ctx, words, reply)
    -- v8.48: aa farm spot <mob> -- your target's spot (that mob), else where you stand, kept
    -- as a spawn spot of <mob> in this zone (data/mobs/<zone>.lua, shipped at release)
    if (words and words[1] or ''):lower() == 'spot' then
        local nm = table.concat(words, ' ', 2)
        local tg = windower.ffxi.get_mob_by_target('t')
        local me = windower.ffxi.get_mob_by_target('me')
        if nm == '' and tg and tg.spawn_type == 16 then nm = tg.name end
        if nm == '' or not (me and me.x) then return reply(my_name() .. ': aa farm spot <mob name> -- stand where it spawns, or target one.') end
        local Z = N.ml_zone()
        local e = Z.data.by[nm:lower()]
        if not e then
            e = {name = nm, zone = Z.zone, flags = '', ids = {}, idl = {}, spots = {}, roam = {}, timed = 0, new = true}
            Z.data.list[#Z.data.list + 1] = e; Z.data.by[nm:lower()] = e
        end
        local src = (tg and tg.spawn_type == 16 and tg.name:lower() == e.name:lower()) and tg or me
        local l = N.ml_l(Z, e.name)
        if src == tg and not e.ids[tg.id] then
            e.ids[tg.id] = true; e.idl[#e.idl + 1] = tg.id
            l.ids = (l.ids ~= '' and (l.ids .. ',') or '') .. tg.id
        end
        e.spots[#e.spots + 1] = {x = src.x, y = src.y, z = src.z, learned = true}
        l.spots = (l.spots ~= '' and (l.spots .. ';') or '') .. string.format('%d,%d,%d', math.floor(src.x + 0.5), math.floor(src.y + 0.5), math.floor((src.z or 0) + 0.5))
        Z.dirty = true
        pcall(N.ml_save)
        if N.PF then N.PF.nodata = nil end   -- tried again right away
        return reply(string.format('%s: %s -- spawn spot (%d, %d) kept for %s (%d spot%s now); aa farm %s works from here.', my_name(), e.name,
            math.floor(src.x + 0.5), math.floor(src.y + 0.5), zname(Z.zone), #e.spots, #e.spots == 1 and '' or 's', e.name))
    end
    AA_TRUST_HOLD = os.clock() + 8   -- v7.90: until the farm knows whether it travels first
    do   -- v8.02: Instant Warp scrolls first, when a Curio Vendor Moogle is right here
        local a1 = (words and words[1] or ''):lower()
        if not AA_WR_SKIP and a1 ~= '' and a1 ~= 'stop' and a1 ~= 'off' and a1 ~= 'history'
           and N.restock_due() then   -- v8.07: scrolls or Sneak / Invisible tools
            local mob, d = shop_mob({['Curio Vendor Moogle'] = true})
            if mob and d <= (tonumber(opt('walk_range')) or 50) then
                return coroutine.schedule(function()
                    N.warp_restock(ctx, reply)
                    AA_WR_SKIP = true
                    aa_farm_command(ctx, words, reply)
                    AA_WR_SKIP = nil
                end, 0)
            end
        end
    end
    -- v7.25: "aa farm <x> stealth" (keep Sneak / Invisible up while farming, as
    -- the mobs there need) and "force" (the trip goes on without them)
    do
        local keep, st, fo = {}, false, false
        for _, w in ipairs(words or {}) do
            local lw = tostring(w):lower()
            if lw == 'stealth' then st = true elseif lw == 'force' then fo = true else keep[#keep + 1] = w end
        end
        words = keep
        N.FARM_NEXT = {stealth = st, force = fo}
    end
    local a = (words[1] or ''):lower()
    local F = N.FB
    if a == 'next' or a == 'skip' or N.FB_WORD[a] then
        local cur = (F.target and F.target.zone) or (N.FB_BOSS[zone_id()] and zone_id()) or 291
        -- v6.50: no target yet (just started / reloaded): the zone after the saved last kill
        local z = N.FB_WORD[a] or ((F.target and not F.target.dead) and N.fb_next_zone(F.target.zone)) or N.fb_guess() or N.fb_next_zone(cur)
        if not F.on then
            aa_farm_command(ctx, {'beads'}, reply)
            F = N.FB
        end
        F.reply, F.ctx = reply, ctx
        N.fb_goto(z, (a == 'next' or a == 'skip') and 'next dragon' or 'by hand')
        return
    end
    if a == 'lean' then   -- v6.65
        local w, A = (words[2] or ''):lower(), N.LN.active
        F.reply = F.reply or reply
        if w == 'off' then
            N.LN.paused = true
            if A then coroutine.schedule(function() N.ln_restore('aa farm lean off') end, 0)
            else reply(my_name() .. ': lean: off until AA is reloaded.') end
        elseif w == 'on' then
            N.LN.paused = nil
            if F.on then coroutine.schedule(N.ln_start, 0) else reply(my_name() .. ': lean: on with the next aa farm beads.') end
        else
            reply(my_name() .. ': lean: ' .. ((A and #A.addons > 0) and ('unloaded for the farm: ' .. table.concat(A.addons, ', ')) or
                (N.LN.paused and 'off' or 'ready, nothing unloaded')) .. ' (aa farm lean on | off).')
        end
        return
    end
    if a == 'history' or a == 'hist' or a == 'last' then   -- v6.64
        local vwh = N.vw_hist(reply)   -- v8.05: Voidwalkers first
        local H = N.fb_hist().history
        if #H == 0 then
            if not vwh then reply(my_name() .. ': no Domain Invasion or Voidwalker kills kept yet.') end
            return
        end
        if vwh then reply(my_name() .. ': Domain Invasion:') end
        for i = 1, math.min(#H, 6) do reply(string.format('%s: %d. %s', my_name(), i, N.fb_hist_line(H[i]))) end
        return
    end
    if (a == 'status' or a == 'st') then   -- v8.83; v8.90: errors said, the last farm when none runs
        if not (N.PF and N.PF.P) then return reply(my_name() .. ': no pop farm this session -- aa farm <item> starts one.') end
        if not N.PF.on then reply(string.format('%s: (pop farm %s is not running -- where its loop stands now)', my_name(), tostring(N.PF.label))) end
        local ok, e = pcall(N.pf_status, N.PF, reply)
        if not ok then reply(my_name() .. ': farm status failed -- ' .. tostring(e)); dbg('farm status: ' .. tostring(e)) end
        return true
    end
    if a == 'stop' or a == 'off' then
        local pf = N.pf_stop and N.pf_stop('aa farm stop')   -- v7.43
        local rf = N.rf_stop('aa farm stop')   -- v6.91
        local vf = N.vw_stop and N.vw_stop('aa farm stop')   -- v7.83
        rf = rf or pf or vf
        if not N.fb_stop() and not rf then reply(my_name() .. ': farm is not running.') end
        return
    end
    do   -- v7.83: a Voidwalker NM (Yacumama ...)
        local L, goal = N.vw_parse(words)   -- v8.05: several (same abyssite), and a kill target
        if L then
            for i = 2, #L do
                if L[i].g ~= L[1].g or L[i].tier ~= L[1].tier then
                    return reply(string.format("%s: %s and %s can't be farmed together -- one abyssite must find both (the same area and tier): %s tier %d, %s tier %d.",
                        my_name(), L[1].name, L[i].name, L[1].g.key, L[1].tier, L[i].g.key, L[i].tier))
                end
            end
            local more = {}
            for i = 2, #L do more[#more + 1] = L[i] end
            return N.vw_start(ctx, L[1], reply, more, goal)
        end
    end
    if a ~= '' and a ~= 'beads' and a ~= 'bead' and a ~= 'di' and N.rt_get(a) then   -- v6.91: aa farm <route>
        return N.rf_start(ctx, a, words, reply)
    end
    -- v7.41: aa farm <pop item | key item> [count] -- the plan (walking it: the next stage)
    if a ~= '' and N.pops_read then
        local q = table.concat(words, ' '):gsub('%s+[Ff][Rr][Oo][Mm]%s+%S+$', ''):gsub('%s+%d+$', '')   -- v7.47: from <#>
        local nq = N.pops_norm(q)
        local nqs = nq:gsub('s$', '')
        local P = N.pops_read()
        local hit = false
        for _, k in pairs(P and P.iname or {}) do local nk = N.pops_norm(k); if nk == nq or nk == nqs then hit = true; break end end
        for _, k in pairs(P and P.kname or {}) do local nk = N.pops_norm(k); if nk == nq or nk == nqs then hit = true; break end end
        if hit and N.pf_start(ctx, words, reply) then return end   -- v7.43: walks the plan
        if hit then return aa_pops_command(ctx, words, reply) end
    end
    if a ~= '' and a ~= 'beads' and a ~= 'bead' and a ~= 'di' and N.nm_farm and N.nm_farm(ctx, words, reply) then return end   -- v7.07
    if a ~= '' and a ~= 'beads' and a ~= 'bead' and a ~= 'di' and N.mob_farm and N.mob_farm(ctx, words, reply) then return end   -- v7.23
    if a == 'beads' or a == 'bead' or a == 'di' then
        -- v6.47 (Mark, 12-22: "a command to start on a certain DI, such as
        -- '//aa farm beads qufim' or '//aa farm beads naga'"): a zone / dragon word
        local w2 = (words[2] or ''):lower():gsub("[^%a']", '')
        if w2 == 'la' and (words[3] or ''):lower() == 'theine' then w2 = 'theine' end
        local start_z = N.FB_WORD[w2]
        if w2 == 'next' or w2 == 'skip' then   -- v6.50: aa farm beads next
            if not F.on then aa_farm_command(ctx, {'beads'}, reply) end
            return aa_farm_command(ctx, {'next'}, reply)
        end
        if w2 ~= '' and not start_z then
            return reply(my_name() .. ': "' .. tostring(words[2]) .. '" is not a Domain Invasion zone -- zitah / qufim / azi, ruaun / misareaux / naga, reisen / theine / quetz.')
        end
        if start_z then
            if not F.on then aa_farm_command(ctx, {'beads'}, reply) end
            N.FB.reply, N.FB.ctx = reply, ctx
            N.fb_goto(start_z, 'starting here')
            return
        end
        if F.on then return reply(my_name() .. ': farm beads is already running (aa farm stop).') end
        local keep = {seen = F.seen, last_dead = F.last_dead, target = F.target}
        N.FB = {on = true, ctx = ctx, reply = reply, t0 = os.clock(), beads = 0, kills = 0,
                seen = keep.seen, last_dead = keep.last_dead,
                target = (keep.target and not keep.target.dead and os.clock() - keep.target.t < 900) and keep.target or nil}
        reply(my_name() .. ': farm beads -- Domain Invasion dragons (Azi Dahaka, Naga Raja, Quetzalcoatl); aa farm stop ends it.')
        local F2 = N.FB
        local h1, nz = N.fb_hist().history[1], N.fb_guess()   -- v6.64
        if h1 and nz then
            reply(string.format('%s: last kill: %s -> next: %s in %s.', my_name(), N.fb_hist_line(h1), tostring(N.FB_BOSS[nz]), zname(nz)))
        elseif h1 then
            reply(string.format('%s: last kill: %s -- too long ago to know which one is next.', my_name(), N.fb_hist_line(h1)))
        end
        coroutine.schedule(function() N.fb_loop(F2) end, 0)
        coroutine.schedule(function() N.fb_guard(F2) end, 0)   -- v6.67
        coroutine.schedule(function() if N.FB == F2 and F2.on then N.ln_start() end end, 1)   -- v6.65
        return
    end
    if N.PF.on and a == '' then   -- v8.83: the full status
        local ok, e = pcall(N.pf_status, N.PF, reply)
        if not ok then reply(my_name() .. ': farm status failed -- ' .. tostring(e)) end
        return true
    end
    if N.PF.on and a == '' then   -- v7.43
        local PF = N.PF
        return reply(string.format('%s: pop farm %s -- %s; have %d%s; %d step%s, %d NM%s popped in %d min.', my_name(), PF.label, tostring(PF.phase or 'starting'),
            PF.have or 0, PF.want and (' of ' .. PF.want) or '', PF.steps or 0, (PF.steps or 0) == 1 and '' or 's', PF.pops or 0, (PF.pops or 0) == 1 and '' or 's',
            math.floor((os.clock() - PF.t0) / 60)))
    end
    if N.RF.on and a == '' then   -- v6.91
        local R = N.RF
        return reply(string.format('%s: farm %s -- %s; %d mob%s, %d lap%s in %d min.', my_name(), R.name, tostring(R.phase),
            R.kills or 0, (R.kills or 0) == 1 and '' or 's', R.laps or 0, (R.laps or 0) == 1 and '' or 's', math.floor((os.clock() - R.t0) / 60)))
    end
    if F.on then
        local hrs = math.max((os.clock() - (F.t0 or os.clock())) / 3600, 1 / 60)
        return reply(string.format('%s: farm beads -- %s; %d escha beads from %d dragon%s (%.0f/h)%s.', my_name(), tostring(F.phase or 'starting'),
            F.beads or 0, F.kills or 0, (F.kills or 0) == 1 and '' or 's', (F.beads or 0) / hrs,
            F.seen and string.format('; last word: %s %s in %s', F.seen.boss or '?', F.seen.stage, zname(F.seen.zone)) or ''))
    end
    reply('aa farm <route> [mob, mob ...] (walk a recorded route back and forth, pull the whitelist) | aa farm beads [zitah|qufim|azi|ruaun|misareaux|naga|reisen|theine|quetz] (Domain Invasion dragons, zone to zone) | aa farm next (the next zone) | aa farm zitah / ruaun / reisen | aa farm history (last kills) | aa farm lean [on|off] | aa farm stop | aa farm (status)')
end


-- ===========================================================================
-- v6.73: aa find <item> (Mark, 12-23: "How can I send a find command to
-- scrachee so that he doesn't have to, and then he and I will both get
-- results? Something like '/t scracheebrat aa find sugar', '/p aa find
-- marble'"). Searches the characters on this PC: the one logged in live (every
-- bag), the others from findAll's saved data (addons/findAll/data/<name>.lua).
--   //aa find sugar             -> this PC, in your own chat
--   /t scracheebrat aa find sugar -> his PC answers you by tell (you both see it)
--   /p aa find marble           -> each member answers in party chat for their
--                                  own character; "... all" adds their PC's others
-- Everything is local to this function (nav.lua is at the 200-locals limit).
-- ===========================================================================
-- v6.77 (Mark, 12-23: "'/p aa find cur galli' should use the currency
-- search, and /p aa find quest xxx' should use quest search, and same for all
-- the advanced //find functions"): aa find <findAll word> ... runs findAll
-- itself (cur / quest / mission / next / title / aug / gear / pots ...) and
-- passes on what it prints. findAll's lines are caught from the chat (its
-- colours only) for a few seconds after the command.
N.FIND = {cap = nil, modes = {[8] = true, [158] = true, [160] = true, [167] = true, [207] = true},
          KW = {cur = true, curr = true, currency = true, currencies = true, money = true,
                quest = true, quests = true, mission = true, missions = true, next = true,
                title = true, titles = true, aug = true, augs = true, augment = true, augments = true, gear = true,
                pots = true, pot = true, oils = true, powders = true,
                plates = true}}   -- v6.87: findAll 2.4.0 //find plates (Sortie plate timers)
windower.register_event('incoming text', function(original, modified, mode)
    local c = N.FIND.cap
    if not c or os.clock() > c.until_t or not N.FIND.modes[mode] then return end
    local s = tostring(original or ''):gsub('[\30\31].', '')
    if windower.from_shift_jis then s = windower.from_shift_jis(s) end
    s = s:gsub('[%c]', ' '):gsub('^%s+', ''):gsub('%s+$', '')
    if s == '' or s:find('^%[AA%]') then return end
    s = s:gsub('^findAll:%s*', '')
    c.lines[#c.lines + 1] = (#s > 118) and (s:sub(1, 115) .. '...') or s
    c.last = os.clock()
end)
function aa_find_command(ctx, words, reply)
    local w = {}
    for _, x in ipairs(words or {}) do w[#w + 1] = tostring(x) end
    local all = false
    if #w > 1 and w[#w]:lower() == 'all' then all = true; table.remove(w) end
    local q = table.concat(w, ' '):lower():gsub('^%s+', ''):gsub('%s+$', '')
    local pl = windower.ffxi.get_player()
    local me_n = pl and pl.name or '?'
    if q == '' then
        return reply('aa find <item or part of its name> [all] -- every character on this PC (you live, the others from findAll data). '
            .. '/t <name> aa find <item>: that PC answers by tell. /p aa find <item>: each member answers for themselves ("all" adds their PC\'s others). '
            .. 'Key items too (aa find ki <words> = key items only). findAll searches: aa find cur <words> | quest / mission <words> | next | title <words> | aug <words> | pots | plates.')
    end
    local others = (ctx.src ~= 'party') or all
    -- v6.77: findAll's own searches (currency, quest, mission, title, aug, pots ...)
    local fw = {}
    for _, x in ipairs(w) do if not x:match('^[:!]') then fw[#fw + 1] = x end end
    if fw[1] and N.FIND.KW[fw[1]:lower()] then
        local fcmd = 'findall ' .. (others and '' or (':' .. me_n .. ' ')) .. table.concat(fw, ' ')
        if ctx.src == 'local' then return windower.send_command(fcmd) end   -- findAll prints it here itself
        if N.FIND.cap then return reply(me_n .. ': another aa find is still running -- try again in a few seconds.') end
        local c = {lines = {}, until_t = os.clock() + 9, last = nil}
        N.FIND.cap = c
        windower.send_command(fcmd)
        coroutine.schedule(function()
            local t0 = os.clock()
            while os.clock() - t0 < 9 do
                coroutine.sleep(0.3)
                if c.last and os.clock() - c.last > 1.2 then break end
                if not c.last and os.clock() - t0 > 4 then break end
            end
            if N.FIND.cap == c then N.FIND.cap = nil end
            if #c.lines == 0 then
                return reply(string.format('%s: findAll did not answer "find %s" (is findAll loaded on this client?).', me_n, table.concat(fw, ' ')))
            end
            local cap = (ctx.src == 'party') and 6 or 10
            local out = {}
            for i, line in ipairs(c.lines) do
                if i > cap then out[#out + 1] = string.format('... %d more line%s (//find %s on that PC).', #c.lines - cap, #c.lines - cap == 1 and '' or 's', table.concat(fw, ' ')); break end
                out[#out + 1] = (i == 1 and (me_n .. ': ') or '') .. line
            end
            for i, line in ipairs(out) do
                reply(line)
                if ctx.src == 'tell' and i < #out then coroutine.sleep(1.5) end
            end
        end, 0)
        return
    end
    -- v6.78 (Mark, 12-23: "what about key items?"): key items are searched
    -- too (you live, the others from findAll's "key items" list); "aa find ki
    -- <words>" / "key items <words>" = key items only.
    local ki_only = false
    do
        local f1 = (w[1] or ''):lower()
        if f1 == 'ki' or f1 == 'kis' or f1 == 'keyitem' or f1 == 'keyitems' then
            ki_only = true; table.remove(w, 1)
        elseif f1 == 'key' and (w[2] or ''):lower():match('^items?$') then
            ki_only = true; table.remove(w, 1); table.remove(w, 1)
        end
        if ki_only then
            q = table.concat(w, ' '):lower():gsub('^%s+', ''):gsub('%s+$', '')
            if q == '' then return reply('aa find ki <words> -- key items whose name has those words, on every character on this PC.') end
        end
    end
    local qw = {}
    for x in q:gmatch('%S+') do x = x:gsub("[^%w']", ''); if x ~= '' then qw[#qw + 1] = x end end
    local function match(n)
        if n == '' then return false end
        if n:find(q, 1, true) then return true end
        if #qw == 0 then return false end
        local nw, j = {}, 1
        for x in n:gmatch("[%w']+") do nw[#nw + 1] = x end
        for _, x in ipairs(qw) do
            while j <= #nw and nw[j]:sub(1, #x) ~= x do j = j + 1 end
            if j > #nw then return false end
            j = j + 1
        end
        return true
    end
    local cache = {}
    local function hit(id)
        id = tonumber(id)
        if not id or id == 0 or id == 65535 then return nil end
        local v = cache[id]
        if v == nil then
            v = false
            local it = res.items[id]
            if it and (match((it.en or ''):lower()) or match((it.enl or ''):lower())) then v = it.en end
            cache[id] = v
        end
        return v or nil
    end
    local function short(bag)
        bag = tostring(bag)
        return (bag:gsub('^wardrobe', 'ward'):gsub('^inventory$', 'inv'))
    end
    local R, chars = {}, 0   -- R[item][char] = {n = total, bags = {bag = n}}
    local function add(item, who, bag, n)
        R[item] = R[item] or {}
        local c = R[item][who] or {n = 0, bags = {}, order = {}}
        R[item][who] = c
        c.n = c.n + n
        if not c.bags[bag] then c.order[#c.order + 1] = bag end
        c.bags[bag] = (c.bags[bag] or 0) + n
    end
    local K, kcache = {}, {}   -- v6.78: K[key item name][character] = true
    local function khit(id)
        id = tonumber(id)
        if not id then return nil end
        local v = kcache[id]
        if v == nil then
            v = false
            local k = res.key_items[id]
            if k and match((k.en or ''):lower()) then v = k.en end
            kcache[id] = v
        end
        return v or nil
    end
    local function kadd(nm, who) K[nm] = K[nm] or {}; K[nm][who] = true end
    for _, id in ipairs((windower.ffxi.get_key_items and windower.ffxi.get_key_items()) or {}) do
        local nm = khit(id)
        if nm then kadd(nm, me_n) end
    end
    -- you: live, every bag
    local items = (not ki_only) and windower.ffxi.get_items() or {}
    for bag, b in pairs(items) do
        if type(b) == 'table' and bag ~= 'temporary' and bag ~= 'treasure' then
            for i = 1, (tonumber(b.max) or 80) do
                local e = b[i]
                local nm = type(e) == 'table' and (e.count or 0) > 0 and hit(e.id)
                if nm then add(nm, me_n, short(bag), e.count) end
            end
        end
    end
    chars = 1
    -- the others on this PC: findAll's saved data
    local fdir = (windower.windower_path or '') .. 'addons/findAll/data/'
    if others and windower.get_dir then
        for _, f in pairs(windower.get_dir(fdir) or {}) do
            local who = tostring(f):match('^(%u%l+)%.lua$')
            if who and who ~= me_n then
                local chunk = loadfile(fdir .. f)
                local ok, t = false, nil
                if chunk then ok, t = pcall(chunk) end
                if ok and type(t) == 'table' then
                    chars = chars + 1
                    for bag, b in pairs(t) do
                        if type(b) == 'table' and bag == 'key items' then   -- v6.78
                            for id in pairs(b) do
                                local nm = khit(id)
                                if nm then kadd(nm, who) end
                            end
                        elseif not ki_only and type(b) == 'table' and bag ~= 'temporary' then
                            for id, n in pairs(b) do
                                local nm = tonumber(n) and tonumber(n) > 0 and hit(id)
                                if nm then add(nm, who, short(bag), tonumber(n)) end
                            end
                        end
                    end
                end
            end
        end
    end
    -- lines: "Maple Sugar: Scracheebrat 12 (inv), Goldvf 99 (safe 66, sack 33)"
    local names = {}
    for k in pairs(R) do names[#names + 1] = k end
    table.sort(names)
    local knames = {}
    for k in pairs(K) do knames[#knames + 1] = k end
    table.sort(knames)
    local where = others and string.format('%d character%s on %s\'s PC', chars, chars == 1 and '' or 's', me_n) or me_n
    local out = {}
    if #names == 0 and #knames == 0 then
        out[1] = string.format('%s: nothing matching "%s" (%s).', me_n, q, where)
    else
        local what = {}
        if #names > 0 then what[#what + 1] = string.format('%d item%s', #names, #names == 1 and '' or 's') end
        if #knames > 0 then what[#what + 1] = string.format('%d key item%s', #knames, #knames == 1 and '' or 's') end
        out[1] = string.format('%s: %s matching "%s" (%s):', me_n, table.concat(what, ' + '), q, where)
        for _, item in ipairs(names) do
            local who = {}
            for k, c in pairs(R[item]) do who[#who + 1] = {k = k, c = c} end
            table.sort(who, function(a, b) if a.c.n ~= b.c.n then return a.c.n > b.c.n end return a.k < b.k end)
            local line = item .. ':'
            for i, x in ipairs(who) do
                local bs = {}
                for _, bg in ipairs(x.c.order) do bs[#bs + 1] = (#x.c.order > 1) and (bg .. ' ' .. x.c.bags[bg]) or bg end
                local part = string.format(' %s %d (%s)%s', x.k, x.c.n, table.concat(bs, ', '), i < #who and ',' or '')
                if #line + #part > 105 then out[#out + 1] = line; line = '  ' .. item .. ' (cont.):' end
                line = line .. part
            end
            out[#out + 1] = line
        end
        for _, kn in ipairs(knames) do   -- v6.78: "KI Chocobo companion: Goldvf, Shadowhammer"
            local who = {}
            for k in pairs(K[kn]) do who[#who + 1] = k end
            table.sort(who)
            local line = 'KI ' .. kn .. ':'
            for i, k in ipairs(who) do
                local part = ' ' .. k .. (i < #who and ',' or '')
                if #line + #part > 105 then out[#out + 1] = line; line = '  KI ' .. kn .. ' (cont.):' end
                line = line .. part
            end
            out[#out + 1] = line
        end
    end
    local cap = (ctx.src == 'party') and 5 or (ctx.src == 'tell') and 9 or 60
    if #out > cap then
        local more = #out - cap + 1
        for i = #out, cap, -1 do out[i] = nil end
        out[#out + 1] = string.format('... %d more line%s -- be more specific (or //aa find %s on that PC).', more, more == 1 and '' or 's', q)
    end
    coroutine.schedule(function()
        for i, line in ipairs(out) do
            reply(line)
            if ctx.src == 'tell' and i < #out then coroutine.sleep(1.5) end   -- tells sent too fast get dropped
        end
    end, 0)
end

-- v7.55 (Mark, 12-27: "i want ALL the meshes to download at one time when aa update
-- is ran"): after an update (AA reloads) -- and on any load while some are missing --
-- every zone's walk mesh downloads in the background, 30 s after loading, one a
-- second, paused while you fight or zone. nav.mesh_auto = false: only when needed.
-- v7.70 (Mark, 12-27: "it doesn't seem to be downloading them with '//aa update
-- force'"): after an update (aa_party leaves data/mesh_check.flag) the check runs
-- 10 s after loading and always says what it found (it was silent when every file
-- matched, so it looked like nothing happened); aa_mesh_validate(say) for aa_party.
function aa_mesh_validate(say)
    local M = N.mesh()
    if not (M and M.validate) then return say('mesh: the mesh walker (nav_mesh.lua) is missing -- aa update force.') end
    return M.validate(say)
end
N.MESH_FLAG = windower.addon_path .. 'data/mesh_check.flag'
do
    local fh = io.open(N.MESH_FLAG, 'r')
    if fh then fh:close(); N.MESH_AFTER_UPDATE = true end
end
coroutine.schedule(function()
    if not N.MESH_AFTER_UPDATE then coroutine.sleep(20) end   -- 30 s after a plain load, 10 s after an update
    if N.MESH_AFTER_UPDATE then os.remove(N.MESH_FLAG) end
    if opt('mesh') == false then return end
    if opt('mesh_auto') == false and not N.MESH_AFTER_UPDATE then return end
    local M = N.mesh()
    if not (M and M.missing and M.get_all) then
        if N.MESH_AFTER_UPDATE then windower.add_to_chat(167, '[AA] mesh: the mesh walker (nav_mesh.lua) is missing -- aa update force.') end
        return
    end
    if M.validate then   -- v7.69: every file checked against GitHub's mesh index (sizes)
        return M.validate(function(t) windower.add_to_chat(207, '[AA] ' .. t) end, not N.MESH_AFTER_UPDATE)
    end
    local n = M.missing()
    if n == 0 then return end
    M.get_all(function(t) windower.add_to_chat(207, '[AA] ' .. t) end)
end, 10)
N._test = {search = search, route = route, best_for = best_for, opt_how = opt_how, devices_here = devices_here,
           BY_MAP = function() return BY_MAP end, LANDMARKS = function() return LANDMARKS end,
           record_params = record_params, locked = locked}
return N
