--[[
    aa_party.lua -- AutoAttack party commands (v4.44, v4.45: retrust / lot, v4.46: Trust join window,
    v4.47: aa stack goes to the exact X/Y, v4.48: aa stack always on the leader,
    v4.49: Trust waits report every 10s, v4.50: fast assist for aa fight members,
    v4.51: aa sneak / invis, v4.52: aa warp / aa 299, v4.53: Warp Ring on the right ring,
    old ring put back, v4.57: aa disband drops Trusts first, then breaks up,
    v4.58: aa disband clears a leftover party of 1,
    v4.60: aa reload [all], v4.61: slim item lookups (aa_item / aa_item_named),
    v4.62: aa update [all|force] -- newest release from GitHub, then reload,
    v4.64: aa update fix -- no yield inside pcall,
    v4.65: aa update check | aa version | aa rollback [all] | richer ping,
    v4.67: your own party line runs on your own character too, however it
    was typed (/p, party chat mode, macro) -- caught from the party echo,
    v4.68: party lines go out at least 2s apart -- a reply right after your
    own line was dropped by the game,
    v4.69: pull / assist / ws / move / ds answer the sender,
    v4.70: aa gsc [on|off|auto] -- group skillchain switch, answers the sender,
    v4.90: aa gsc ? -- every AA re-sends its profile; aa~g lines are hidden,
    v5.52: aa fight member's corpse switch is verified; engage packet when /attack on didn't take,
    v5.56: aa leader <name> sync <name> (either order): sync first, then the leader is passed,
    v5.57: waiting for a fight to end (invite / retrust): 3 min, sender gets mob HP% every 30s,
    v5.59: AA's own aa stop no longer cancels the invite / retrust that sent it; no ';' in chat,
    v5.66: aa pop <farm> -- pop-item NM farming (farm the drop, trade it to the ???, kill the NM, repeat),
    v5.68: aa pop farm spots (walked in order from the ???) + QUIET gate for aa fight members,
    v5.69: aa pop fights ONLY the NM once it is up (found by nm_id, its game name),
    v5.70: aa pop: pop items in hand -> no pulls / no targeting, straight to the ???; several pop item sets (Koios),
    v5.72: aa pop fight spot = 5y area, never pulled back mid-fight,
    v5.73: aa pop: engaged on a mob nobody is fighting doesn't hold it up,
    v5.80: aa pop walks only along the route (back onto it first after a fight),
    v5.81: aa pop finds the NM by name when nm_id is missing or wrong,
    v5.82: (autoattack.lua) mobs attacking you are fought whatever their name,
    v5.85: aa pop record / resume (record spots without being pulled back); aa pop walks only to its spots,
    v5.86: (autoattack.lua) a mob out of pull range is let go; aa pop spots use the real pull reach,
    v4.75: stacking watch -- aa fight members re-stack on the leader mid-fight
    (within restack_max), the leader keeps its aa fight spot),
    v5.06: aa nav <zone or place> -- fastest warp there (nav.lua); /p aa nav = every AA
    in the party, each its own fastest way; aa_nav_ring = rings on ring2 like aa warp)

    Loaded by autoattack.lua. Lets your friends (party.friends in
    aa_config.lua) control this character's AutoAttack with /tell or party
    chat. Every command starts with "aa":

        /tell Shadowhammer aa invite me sync shadow leader myth fight
        /p aa fight

    Only names in party.friends are obeyed. Party-chat commands are only
    obeyed from friends who are in your party. Replies always start with
    "[AA]", and AA-to-AA messages with "aa~", so one AA never sets off
    another by accident.

    Commands (by /tell, by /p, or typed here as //aa <command>):
      invite me|<name> [sync <name>] [leader <name>] [fight]
      fight | stop | stack | follow [name] | unfollow | cancel
      disband | leave | leader <name> | sync <name> | unsync
      trusts [group] | retr | retrust | rest | mount [name] | dismount | pass | lot
      status | ping | help | version | reload [all] | update [all|force|check] | rollback [all]
      pull [dir] | assist | ws on|off | move <mode> | ds [clear] | gsc [on|off|auto]   (answer the sender)
      nav <zone or place> | nav cancel   (v5.06: each AA warps there its own fastest way)
      //aa party   (typed only) -- friends, settings and what the party code is doing

    See README.md "Party commands" for the details.
]]

local packets = require('packets')
local res     = require('resources')

local P = {gen = 0, busy = nil, step = 'idle', replies = {},
           follow = nil, follow_fight = false, stack = nil, running = false,
           said = {}, invite_from = nil, move_next = 0,
           last_join = nil, watch_next = 0, watch_players = nil, watch_lead = nil,
           leader_id = nil, engaging = false, fast_last = {}}
AA_PARTY = P

-- ---------------------------------------------------------------------------
-- settings
-- ---------------------------------------------------------------------------
local D = {
    enabled        = true,
    friends        = {},
    party_range    = 1,      -- yalms: "on top of each other" (aa fight / aa stack)
    stack_precision = 0.3,   -- yalms: aa stack / aa fight stop this close to the exact X/Y
    follow_range   = 1,      -- yalms: how close aa follow keeps you
    stack_watch    = true,   -- v4.75: aa fight members re-stack on the leader when they drift
    restack_slack  = 1.0,    -- v4.75: yalms past party_range before a re-stack
    restack_max    = 10,
    no_alliance    = true,   -- v5.76: break up an alliance while AA works (no Trusts in an alliance)
    switch_verify  = true,   -- v5.52: aa fight member's switch off a corpse is watched (/attack on if the game drops you)
    engage_packet  = true,   -- v5.52: /attack on that didn't take -> engage packet once
    assist_fallback = true,  -- v5.48: fast assist uses the game's /assist <leader> when the target packet misses     -- v4.75: farthest a member re-stacks while fighting (farther: between fights)
    restack_delay  = 2,      -- v4.75: s off the stack before re-stacking
    restack_far_secs = 20,   -- v4.78: farther than restack_max this long while fighting: re-stack anyway (0 = never)
    stack_after_kill = true, -- v5.02: aa fight members stack on the leader after every kill
    stack_kill_min = 0.5,    -- v5.02: yalms off the leader before the after-kill stack runs
    stack_kill_max = 30,     -- v5.02: farthest a member runs for the after-kill stack
    stack_on_oor   = true,   -- v5.02: melee out of range while engaged -> stack on the leader
    stack_timeout  = 30,     -- s a member runs toward the leader before giving up
    stack_wait     = 5,      -- s the leader waits for members to stack before the first pull
    trust_wait     = 120,    -- s after dropping trusts before the inviting leader calls them again
    finish_timeout = 180,    -- s to finish the mobs fighting the party before an invite / retrust is cancelled (v5.57: 300 -> 180)
    finish_progress = 30,
    invite_wait    = 180,    -- v5.77: s an invitee has to accept (was 30)
    invite_check   = 60,     -- v5.77: s between checks on a pending invitee (Trusts / alliance) and a resend    -- v5.57: s between "still fighting: <mob> at N% HP" replies to the sender
    reply_timeout  = 8,      -- s to wait for another character's AA to answer
    auto_accept    = true,   -- accept party invites from friends
    mount          = 'Raptor',
    warp_ring      = 'Warp Ring',  -- aa warp without a Warp II mage
    warp_ring_delay = 11,    -- s between equipping the Warp Ring and using it
    warp_zone_wait = 8,      -- v6.51: s after a zone-in before a warp ring is put on
    warp_claim_wait = 3,     -- s for the party's Warp II mages to speak up
    warp_wait      = 90,     -- s to wait for the mage's Warp II before using the ring
    retr_command   = '/retr all',
}
local function opt(k)
    local c = AA_CFG and AA_CFG.party
    local v = nil
    if type(c) == 'table' then v = c[k] end   -- v5.04: 'x and c[k] or nil' turned false into nil
    if v == nil then return D[k] end
    return v
end

-- friends: [lowercase name or nick] = proper name
local function friend_map()
    local map = {}
    for _, f in ipairs(opt('friends') or {}) do
        local name = type(f) == 'table' and f.name or f
        if type(name) == 'string' and name ~= '' then
            map[name:lower()] = name
            if type(f) == 'table' and type(f.nick) == 'string' and f.nick ~= '' then
                map[f.nick:lower()] = name
            end
        end
    end
    return map
end

-- ---------------------------------------------------------------------------
-- small helpers
-- ---------------------------------------------------------------------------
local function me() return windower.ffxi.get_player() end
local function my_name() local p = me(); return p and p.name or '' end
local function zone_id() local i = windower.ffxi.get_info(); return i and i.zone or 0 end
local function say(msg) info_msg('PARTY: ' .. msg) end
local function dbg(msg) if aa_dbg then aa_dbg('PARTY: ' .. msg) end end
local function send(str) if aa_send then aa_send(str) else windower.send_command(str) end end
-- v5.59: AA's own "aa stop" (to end the fight loop before an invite, retrust,
-- rest, warp ...) stops only the fight. Since v5.31 every //aa stop also
-- stopped the running party sequence, so an invite that waited for the fight
-- cancelled itself the moment the fight ended (11-25 16:10:53, Vayne's invite:
-- "STOP: invite Vayne, fighting stopped.").
local function stop_fight_only()
    P.own_stop = os.clock()
    send('aa stop')
end
-- v5.59: Windower splits a command at ';' -- "; gives up in 3:00." was cut off
-- every progress tell. Chat text never carries one.
local function chat_safe(text) return (tostring(text):gsub(';', ',')) end

local function is_friend(name)
    return name and friend_map()[name:lower()] ~= nil
end

-- 'me' -> sender; friend name or nickname -> proper name; your own name too.
local function resolve(word, sender)
    if not word then return nil end
    word = word:lower()
    if word == 'me' then return sender end
    local own = my_name()
    if own ~= '' and word == own:lower() then return own end
    return friend_map()[word]
end

-- A party member is a Trust when its entity is an NPC (entity IDs of
-- players are below 0x01000000). Members out of range have no mob: players.
local function is_trust(m)
    local mob = m and m.mob
    return mob ~= nil and (mob.is_npc == true or (mob.id or 0) >= 0x1000000)
end

local function members()
    local list, party = {}, windower.ffxi.get_party()
    if not party then return list, nil end
    for i = 0, 5 do
        local m = party['p' .. i]
        if m and m.name then
            list[#list + 1] = {key = 'p' .. i, name = m.name, id = m.id or (m.mob and m.mob.id),
                               zone = m.zone, mob = m.mob, trust = is_trust(m)}
        end
    end
    return list, party
end
local function member(name)
    if not name then return nil end
    for _, m in ipairs(members()) do
        if m.name:lower() == name:lower() then return m end
    end
    return nil
end
local function players()    -- real players in the party (you included)
    local n = 0
    for _, m in ipairs(members()) do if not m.trust then n = n + 1 end end
    return math.max(n, 1)
end
local function trust_count()
    local n = 0
    for _, m in ipairs(members()) do if m.trust then n = n + 1 end end
    return n
end
local function has_players() return players() > 1 end
local function leader_name()
    local list, party = members()
    if not party or not has_players() then return my_name() end
    local lid = party.party1_leader
    for _, m in ipairs(list) do
        if lid and m.id == lid then return m.name end
    end
    if party.p0 and party.p0.is_leader then return my_name() end
    return nil
end
local function i_lead()
    if not has_players() then return true end
    -- v6.40: when the party leader id matches nobody (or isn't set yet), the
    -- party list packet's own leader flag decides (P.my_lead_flag, 0x0DD)
    local ln = leader_name()
    if ln then return ln == my_name() end
    return P.my_lead_flag == true
end
local function engaged() local p = me(); return p and p.status == 1 end

local function my_mob()
    local p = me()
    return p and p.id and windower.ffxi.get_mob_by_id(p.id) or nil
end
local function dist_to_name(name)
    local a, b = my_mob(), name and windower.ffxi.get_mob_by_name(name)
    if not a or not b or not a.x or not b.x then return nil, b end
    local dx, dy = b.x - a.x, b.y - a.y
    return math.sqrt(dx * dx + dy * dy), b
end

-- A mob is fighting the party: claimed by you / a member / Trust, targeting
-- one of you, or has hit one of you (hs_is_hot in autoattack.lua). Mobs that
-- are only nearby don't count.
local function party_fighting()
    local p = me()
    if not p then return false end
    if p.status == 1 then return true end
    local mobs = windower.ffxi.get_mob_array()
    if not mobs or not hs_party_sets or not hs_is_hot then return false end
    local ids, idx = hs_party_sets(p)
    for _, m in pairs(mobs) do
        if type(m) == 'table' and m.spawn_type == 16 and m.hpp and m.hpp > 0 and m.valid_target
           and hs_is_hot(m, ids, idx) then
            return true, m
        end
    end
    return false
end

-- trusts to aim for: the job's max_trusts, the zone limit, and 6 per party
local function trusts_wanted()
    local cfg = aa_get_config and aa_get_config()
    local tc = cfg and cfg.trusts
    if not tc or not tc.enabled then return 0 end
    local n = tc.max_trusts or 5
    if get_max_trusts then n = math.min(n, get_max_trusts()) end
    return math.max(0, math.min(n, 6 - players()))
end

-- ---------------------------------------------------------------------------
-- talking
-- ---------------------------------------------------------------------------
local function tell(name, text) send('input /tell ' .. name .. ' ' .. chat_safe(text)) end

-- v4.68: party chat lines from this character go out at least PARTY_GAP s
-- apart. Mythrandiir's own "aa version" (02:01:12) ran and its reply was sent
-- 0.57s later, but never showed in party chat: the game drops a second party
-- line sent that fast. P.party_last = when our last party line went out (or
-- is scheduled to); a later line is scheduled after the gap -- never a
-- coroutine.sleep here (reply runs inside do_update's pcall, see v4.64).
local PARTY_GAP = 2
P.party_last = P.party_last or -99
-- v6.28 (Mark, 12-17 00:33: "I think its hiding/intercepting aa commands/
-- messages that I or other clients are sending that I want to read/see"):
-- 00:26-00:32 Myth's AA sent ~30 "aa~g k" learned-data lines a minute after
-- the group formed; its answer to Shadow's party "aa update" (00:32:04 and
-- 00:32:36) waited behind them and never showed while Vayne's and Scrach's
-- did. Party lines now wait in one queue, still PARTY_GAP s apart, and go
-- out by priority: lines people read ("[AA] ...", "aa ...") first, then the
-- skillchain lines (aa~g), then the bulk learned-data sync (aa~g k).
P.pq = P.pq or {}
function P.pq_run()
    if P.pq_busy and os.clock() - (P.pq_busy_t or 0) < 120 then return end
    P.pq_busy, P.pq_busy_t = true, os.clock()
    coroutine.schedule(function()
        while #P.pq > 0 do
            local wait = P.party_last + PARTY_GAP - os.clock()
            if wait > 0 then coroutine.sleep(wait) end
            local bi = 1
            for i, q in ipairs(P.pq) do if q.pri < P.pq[bi].pri then bi = i end end
            local q = table.remove(P.pq, bi)
            P.party_last, P.pq_busy_t = os.clock(), os.clock()
            if os.clock() - q.t > 1 then dbg(string.format('party line held %.1fs: %s', os.clock() - q.t, q.line)) end
            send('input /p ' .. q.line)
        end
        P.pq_busy = false
    end, 0)
end
local function party_say(line)
    line = chat_safe(line)   -- v5.59
    local low = line:lower()
    local pri = low:find('^aa~g k ') and 3 or ((low:find('^aa~') and not low:find('^aa~f ')) and 2 or 1)
    P.pq[#P.pq + 1] = {line = line, pri = pri, t = os.clock()}
    P.pq_run()
end
function aa_party_say(line) party_say(line) end   -- v4.90: autoattack.lua's GSC lines
local function party_sent_now()   -- a party line of ours just went out (typed or macro)
    P.party_last = math.max(P.party_last, os.clock())
end

-- ctx = {src = 'tell' | 'party' | 'local', sender = name}
local function reply(ctx, text)
    text = '[AA] ' .. text
    if ctx.src == 'tell' and ctx.sender then
        tell(ctx.sender, text)
    elseif ctx.src == 'party' then
        P.said[text:lower()] = os.clock()
        party_say(text)   -- v4.68
    else
        windower.add_to_chat(207, text)
    end
    dbg('reply (' .. ctx.src .. '): ' .. text)
end

local handle_command  -- forward
local cmd_pop         -- v5.67: forward (defined with aa pop, after handle_command)

-- Say an "aa ..." command in party chat, and run it here too (your own party
-- line may not come back to you as a chat message).
local function party_command(text)
    P.said[text:lower()] = os.clock()
    party_say(text)   -- v4.68
    local me_name = my_name()
    coroutine.schedule(function()
        handle_command({src = 'party', sender = me_name, self = true}, text)
    end, 0.5)
end

function aa_party_run(text) party_command(text) end   -- v5.06: nav.lua's party lines

-- ---------------------------------------------------------------------------
-- running a sequence (one at a time; aa cancel stops it)
-- ---------------------------------------------------------------------------
local function begin(ctx, name)
    if P.busy then
        reply(ctx, my_name() .. ' is busy: ' .. P.busy .. ' (' .. P.step .. '). Send "aa cancel" to stop it.')
        return nil
    end
    P.gen = P.gen + 1
    P.busy, P.step = name, 'starting'
    say('START ' .. name)
    return P.gen
end
local function alive(g) return g == P.gen end
local function done(g, ctx, text)
    if not alive(g) then return end
    P.busy, P.step = nil, 'idle'
    if text then reply(ctx, text) end
end
local function fail(g, ctx, text)
    if not alive(g) then return end
    say('STOPPED ' .. tostring(P.busy) .. ': ' .. text)
    P.busy, P.step = nil, 'idle'
    reply(ctx, text)
end
local function sleep(g, s)
    coroutine.sleep(s)
    return alive(g)
end

-- ---------------------------------------------------------------------------
-- v5.76: NO ALLIANCES (Mark, 2026-11-30: "We want to prevent alliance for EP
-- farming, and AA handling"). 11-30 01:38: an "aa invite me" from Scrach --
-- /retr all, /pcmd add, Scrach not in the party after 30s, invite cancelled;
-- at 01:42 the game said "That person is already in an alliance"; at 01:51
-- Scrach joined the party but Shadow stayed alliance leader, and from 01:53
-- every Trust call got "You cannot use Trust magic unless you are solo or the
-- party leader": no Trusts, PULL HOLD, 0 kills until 08:51 (~7h).
-- ---------------------------------------------------------------------------
local AL_KEYS = {'a10', 'a11', 'a12', 'a13', 'a14', 'a15', 'a20', 'a21', 'a22', 'a23', 'a24', 'a25'}
local function alliance_state()
    local party, pl = windower.ffxi.get_party(), me()
    local st = {on = false, others = {}, players = {}, al_lead = false, weak = false}
    if not party or not pl then return st end
    for _, k in ipairs(AL_KEYS) do
        local m = party[k]
        if type(m) == 'table' and m.name then
            st.on = true
            st.others[#st.others + 1] = m.name
            local mob = m.mob
            local trust = mob ~= nil and (mob.is_npc == true or (mob.id or 0) >= 0x1000000)
            if not trust then st.players[#st.players + 1] = m.name end
        end
    end
    local p2, p3 = tonumber(party.party2_leader) or 0, tonumber(party.party3_leader) or 0
    if p2 ~= 0 or p3 ~= 0 then st.on = true end
    local al = tonumber(party.alliance_leader) or 0
    st.al_lead = al ~= 0 and al == pl.id
    -- an alliance of one party may show only an alliance leader; used only once
    -- the game has refused Trust magic (not trusted as proof on its own)
    st.weak = al ~= 0
    return st
end
-- break up (alliance leader) or leave (party leader); false when we can't
local function alliance_break(st, why)
    local now = os.clock()
    if now < (P.al_next or 0) then return false end
    P.al_next = now + 10
    if st.al_lead then
        say('ALLIANCE: ' .. why .. ' -- breaking it up (/acmd breakup).')
        send('input /acmd breakup')
    elseif i_lead() then
        say('ALLIANCE: ' .. why .. ' -- my party leaves it (/acmd leave).')
        send('input /acmd leave')
    else
        return false
    end
    P.al_tries = (P.al_tries or 0) + 1
    return true
end

-- AA-to-AA question: tell "aa~<verb> <n> <args>", wait for "aa~r <n> <answer>"
local function ask(g, name, verb, args)
    local n = tostring(math.random(1000, 9999))
    P.replies[n] = nil
    tell(name, 'aa~' .. verb .. ' ' .. n .. (args and (' ' .. args) or ''))
    local t0 = os.clock()
    while os.clock() - t0 < opt('reply_timeout') do
        coroutine.sleep(0.5)
        if not alive(g) then return nil end
        if P.replies[n] then
            local a = P.replies[n]; P.replies[n] = nil
            return a
        end
    end
    return nil
end

-- v7.33: a friend by name, nickname or the start of either (4+ letters:
-- "scrache" = Scracheebrat); nil if none / more than one
function aa_friend_resolve(word)
    word = tostring(word or ''):lower():gsub('^%s+', ''):gsub('%s+$', '')
    if word == '' or word:find('%s') then return nil end
    local map = friend_map()
    if map[word] then return map[word] end
    if my_name():lower() == word then return my_name() end
    if #word < 4 then return nil end
    local hit
    for k, name in pairs(map) do
        if k:sub(1, #word) == word then
            if hit and hit ~= name then return nil end
            hit = name
        end
    end
    return hit
end
-- v7.33: where is that friend? {z, x, y, h, v (1 = moving)} or nil (in a coroutine)
function aa_friend_pos(name)
    local a = ask(P.gen, name, 'pos')
    if not a then return nil end
    local t = {}
    for k, v in a:gmatch('(%a)(%-?[%d%.]+)') do t[k] = tonumber(v) end
    if not (t.z and t.x and t.y) then return nil end
    return t
end

-- where is <name>? {zone, p (0 no party | 1 Trusts only | 2 with players), e, l}
local function where(g, name)
    if name == my_name() then
        return {zone = zone_id(), p = has_players() and 2 or (trust_count() > 0 and 1 or 0),
                e = engaged() and 1 or 0, l = i_lead() and 1 or 0, mine = true}
    end
    local m = member(name)
    if m and m.zone then return {zone = m.zone, mine = true} end
    local a = ask(g, name, 'q')
    if not a then return nil end
    local t = {}
    for k, v in a:gmatch('(%a)(%d+)') do t[k] = tonumber(v) end
    t.zone = t.z
    return t.zone and t or nil
end

-- ---------------------------------------------------------------------------
-- moving: aa stack (run onto someone) and aa follow (stay with someone)
-- ---------------------------------------------------------------------------
local function run_stop()
    if P.running then windower.ffxi.run(false); P.running = false end
end

local function move_tick()
    local now = os.clock()
    -- v4.47: stacking checks every frame (it has to stop on an exact spot)
    if not P.stack then
        if now < P.move_next then return end
        P.move_next = now + 0.05
    end
    local name, range
    if P.stack then
        if now > P.stack.deadline then
            run_stop(); P.stack.result = false; P.stack = nil
            return
        end
        name, range = P.stack.name, opt('stack_precision')
    elseif P.follow and not P.follow_fight then   -- v5.05: aa follow only; aa fight doesn't follow
        name, range = P.follow, opt('follow_range')
        -- v6.30: a mirrored click (nav.lua) is walking / talking: leave it be
        if AA_FOLLOW_BUSY and now - AA_FOLLOW_BUSY < 5 then return end
        if AA_NAV_REC then return end   -- v6.48: you are recording an aa nav route
    else
        run_stop()
        return
    end
    local p = me()
    -- engaged: the main loop does the moving (v4.75: except a re-stack on the
    -- leader). Dead / resting: don't move.
    if not p or (p.status == 1 and not (P.stack and P.stack.engaged_ok)) or p.status == 2
       or p.status == 3 or p.status == 33 or (mv and mv.active) then
        run_stop()
        return
    end
    local d, t = dist_to_name(name)
    -- v6.30 (Mark, 12-18: "if the leader ... goes into a door or a cave,
    -- those following should do the same"): keep where the leader was and
    -- which way they went; when they vanish into another zone, run to that
    -- spot and on the same way for up to 10s, through the zone line.
    if not P.stack and P.follow then
        if d and t then
            local fl = P.fl_last
            if not fl or math.sqrt((t.x - fl.x) ^ 2 + (t.y - fl.y) ^ 2) > 0.5 then
                P.fl_last = {x = t.x, y = t.y, px = fl and fl.x or t.x, py = fl and fl.y or t.y, t = now, z = zone_id()}
            else
                fl.t = now
            end
            P.fl_chase = nil
        else
            local fl, lm = P.fl_last, member(name)
            if fl and fl.z == zone_id() and now - fl.t < 8 and lm and lm.zone and lm.zone ~= zone_id()
               and opt('follow_zone') ~= false then
                P.fl_chase = P.fl_chase or {t = now}
                local a = my_mob()
                if a and a.x and now - P.fl_chase.t < 10 then
                    if not P.fl_chase.said then
                        P.fl_chase.said = true
                        say('FOLLOW: ' .. name .. ' left the zone -- following through.')
                    end
                    local dx, dy = fl.x - a.x, fl.y - a.y
                    if math.sqrt(dx * dx + dy * dy) < 1.5 then dx, dy = fl.x - fl.px, fl.y - fl.py end
                    if dx ~= 0 or dy ~= 0 then windower.ffxi.run(dx, dy); P.running = true end
                    return
                end
            end
        end
    end
    if not d then run_stop(); return end
    local start_at = P.stack and range or (range + 0.5)   -- follow: a little slack so it doesn't stutter
    if d <= range or (not P.running and d <= start_at) then
        run_stop()
        if P.stack then
            -- v4.47: on the spot -- done once it holds for a few frames
            P.stack.hold = (P.stack.hold or 0) + 1
            if P.stack.hold >= 3 then
                if P.stack.engaged_ok and face_mob_direct then   -- v4.75: back on the mob
                    local tm = windower.ffxi.get_mob_by_target('t')
                    if tm and tm.hpp and tm.hpp > 0 then face_mob_direct(tm) end
                end
                P.stack.result = true; P.stack = nil
            end
        end
    else
        if P.stack then P.stack.hold = 0 end
        local a = my_mob()
        if a then
            -- v4.47: the last yalm in short steps (run one frame, check, run
            -- again) so it stops on the X/Y instead of running past it
            if P.stack and d < 1.0 and P.running then
                run_stop()
            else
                windower.ffxi.run(t.x - a.x, t.y - a.y)
                P.running = true
            end
        end
    end
end

-- run onto <name>'s exact X/Y (within stack_precision); true when there
local function stack_on(name, timeout, g, engaged_ok)
    P.stack = {name = name, deadline = os.clock() + (timeout or opt('stack_timeout')), engaged_ok = engaged_ok}
    local s = P.stack
    while s.result == nil do
        coroutine.sleep(0.2)
        if g and not alive(g) then
            if P.stack == s then P.stack = nil; run_stop() end
            return false
        end
    end
    return s.result
end

-- v4.75: STACKING WATCH (Mark, 2026-11-18: "we need to watch for this, and if
-- this happens, need to re-stack. Stacking while fighting is fine... as long
-- as they are already close (within 10 yalms)."). aa fight members only.
local function stack_watch()
    local now = os.clock()
    if now < (P.sw_next or 0) then return end
    P.sw_next = now + 0.5
    if not P.follow_fight or not P.follow or P.stack or opt('stack_watch') == false or not aa_running() then
        P.sw_since = nil
        return
    end
    local p = me()
    if not p or p.status ~= 1 then P.sw_since = nil; P.sw_far = nil; return end   -- not engaged: follow moves you
    if mv and mv.active then return end
    local d = dist_to_name(P.follow)
    if not d then return end
    if d <= opt('party_range') + opt('restack_slack') then P.sw_since = nil; P.sw_far = nil; return end
    if d > opt('restack_max') then
        if not P.sw_far then
            P.sw_far = now
            say(string.format('STACK: %.1fy from %s -- too far to re-stack mid-fight, stacking between fights.', d, P.follow))
        end
        -- v4.78: with hot switching "between fights" never comes -- after
        -- restack_far_secs go anyway (the mob follows you)
        local far = tonumber(opt('restack_far_secs')) or 0
        if far <= 0 or now - P.sw_far < far then return end
        P.sw_far = nil
        P.restacks = (P.restacks or 0) + 1
        say(string.format('STACK: still %.1fy from %s after %ds of fighting -- re-stacking now (%d this session).',
            d, P.follow, far, P.restacks))
        P.stack = {name = P.follow, deadline = now + opt('stack_timeout'), engaged_ok = true}
        return
    end
    P.sw_since = P.sw_since or now
    if now - P.sw_since < opt('restack_delay') then return end
    P.sw_since = nil
    P.restacks = (P.restacks or 0) + 1
    say(string.format('STACK: %.1fy from %s while fighting -- re-stacking (%d this session).', d, P.follow, P.restacks))
    P.stack = {name = P.follow, deadline = now + opt('stack_timeout'), engaged_ok = true}
end

-- ---------------------------------------------------------------------------
-- AutoAttack mode control
-- ---------------------------------------------------------------------------
local function start_mode(mode)
    if aa_running() then
        if aa_get_mode() ~= mode then
            aa_set_mode(mode)
            say('switched to ' .. mode:upper() .. ' mode.')
        end
    else
        send('aa ' .. mode)
    end
end

-- v5.57: the mob the party is fighting and its HP%, for the progress replies:
-- our own target when engaged, else the first mob on the party
local function fight_mob()
    local p = me()
    if p and p.status == 1 then
        local t = windower.ffxi.get_mob_by_target('t')
        if t and t.spawn_type == 16 and (t.hpp or 0) > 0 then return t end
    end
    local _, m = party_fighting()
    if m then return m end
    -- v5.59: engaged with no target on the cursor (just switched): any live mob
    -- on the party, the lowest HP first (11-25 16:09:44 said "a mob")
    local mobs = windower.ffxi.get_mob_array()
    if not mobs or not hs_party_sets or not hs_is_hot or not p then return nil end
    local ids, idx = hs_party_sets(p)
    local best
    for _, x in pairs(mobs) do
        if type(x) == 'table' and x.spawn_type == 16 and x.hpp and x.hpp > 0 and x.valid_target
           and hs_is_hot(x, ids, idx) and (not best or x.hpp < best.hpp) then best = x end
    end
    return best
end
local function mmss(s)
    s = math.max(0, math.floor(s + 0.5))
    return string.format('%d:%02d', math.floor(s / 60), s % 60)
end
-- no new pulls; wait until no mob is fighting the party (true) or timeout (false)
-- v5.57 (Mark, 11-25: "give it 3 minutes to finish fighting ... a response back
-- to the requestor ... that gives the current mob HP %, so that the sender can
-- tell there is progress being made"): with ctx, the sender gets a line at the
-- start and every finish_progress s: "<mob> at N% HP -- <what> when it's over;
-- gives up in m:ss".
local function finish_fights(g, timeout, ctx, what)
    if aa_running() and aa_get_mode() == 'pull' then aa_set_mode('assist') end
    local t0, quiet = os.clock(), 0
    local every = tonumber(opt('finish_progress')) or 30
    local next_at = t0
    while os.clock() - t0 < timeout do
        local fighting = party_fighting()
        if fighting then quiet = 0 else quiet = quiet + 1 end
        if quiet >= 3 then return true end
        local now = os.clock()
        if ctx and fighting and every > 0 and now >= next_at then
            local m = fight_mob()
            local mob = m and string.format('%s at %d%% HP', m.name or 'mob', m.hpp or 0) or 'a mob'
            local first = next_at == t0
            local w = what or 'going on'
            reply(ctx, string.format('%s %s. %s when it\'s over, gives up in %s.',
                first and 'Finishing the current fight first (no new pulls):' or 'Still fighting:',
                mob, w:sub(1, 1):upper() .. w:sub(2), mmss(timeout - (now - t0))))
            next_at = (first and now or next_at) + every
        end
        if not sleep(g, 1) then return false end
    end
    return false
end

-- call Trusts until the party is full (or nothing more can be called)
local function call_all_trusts(g)
    if trusts_wanted() == 0 then return end
    -- v4.46: calls that failed earlier (e.g. inside the 120s join window) must
    -- not keep these Trusts on the 10-minute skip list
    if aa_trust_reset then aa_trust_reset() end
    local t0, last, same = os.clock(), -1, 0
    while alive(g) and os.clock() - t0 < 120 do
        if engaged() then return end
        if trust_count() >= trusts_wanted() or #members() >= 6 then return end
        if aa_trust_recheck then aa_trust_recheck() end
        call_trusts()
        local n = trust_count()
        if n == last then
            same = same + 1
            if same >= 3 then return end
        else
            same = 0
        end
        last = n
        if not sleep(g, 2) then return end
    end
end

local function drop_trusts(g)
    if trust_count() == 0 then return true end
    send('input ' .. opt('retr_command'))
    local t0 = os.clock()
    while os.clock() - t0 < 15 do
        if trust_count() == 0 then return true end
        if not sleep(g, 0.5) then return false end
    end
    return trust_count() == 0
end

-- wait trust_wait from <since> (nil = no wait). v4.46: the game blocks Trust
-- magic for 120s after a player joins the party, so invites wait from the
-- join (they waited from the Trust drop, and not at all with no Trusts out).
local function latest(a, b)
    if not a then return b end
    if not b then return a end
    return math.max(a, b)
end
-- v4.49: a countdown line every 10s (debug level 1) while waiting
local TRUST_WAIT_REPORT = 10
local function trust_countdown(left, why)
    say(string.format('TRUSTS: %ds left before calling Trusts (%s).', math.ceil(left), why))
end

local function wait_trust_time(g, since)
    if not since then return true end
    local wait_s = opt('trust_wait') - (os.clock() - since)
    if wait_s <= 0 then return true end
    say('waiting ' .. math.floor(wait_s) .. 's before calling Trusts.')
    local t_end = os.clock() + wait_s
    local next_report = os.clock() + TRUST_WAIT_REPORT
    while os.clock() < t_end do
        local left = t_end - os.clock()
        P.step = 'waiting ' .. math.ceil(left) .. 's for Trusts'
        if os.clock() >= next_report then
            trust_countdown(left, 'game: none for 120s after a player joins')
            next_report = next_report + TRUST_WAIT_REPORT
        end
        if not sleep(g, 1) then return false end
    end
    say('TRUSTS: wait over -- calling Trusts.')
    return true
end

-- v4.46: seconds left in the 120s "no Trusts after a player joins" window
-- (0 = none). The window is the leader's; passing the leader clears it.
-- v7.10: Trusts still to call here (0: enough, none set up, or none allowed in this zone)
function aa_trusts_short()
    local ok, w = pcall(trusts_wanted)
    if not ok or not w or w <= 0 then return 0 end
    local ok2, n = pcall(trust_count)
    return math.max(0, w - ((ok2 and n) or 0))
end
function aa_trust_hold()
    if not P.last_join then return 0 end
    local left = opt('trust_wait') - (os.clock() - P.last_join)
    if left <= 0 then P.last_join = nil; return 0 end
    return left
end

-- Level Sync has no text command: it is the party menu's 0x077 request
-- (Permissions 6 = sync to Target Name, 7 = Level Sync off).
local function level_sync(name, on)
    local ok, err = pcall(function()
        packets.inject(packets.new('outgoing', 0x077, {
            ['Target Name'] = name, ['Party Type'] = 0, ['Permissions'] = on and 6 or 7}))
    end)
    if not ok then say('Level Sync packet failed: ' .. tostring(err)) end
    return ok
end

-- v5.26: a new Level Sync while one is already on fails ("Level Sync could not
-- be activated. One or more party members are currently under the effect of a
-- status which prevents synchronization." -- 11-23 08:25, Myth's 02:32 sync
-- was still on; AA said "set" anyway). Now: same designee -> say so; another
-- designee -> turn the old sync off (the game takes 30s), wait, then sync.
-- The game's answer (activated / could not) decides what AA reports.
LEVEL_SYNC_BUFF = 269
local function sync_on()
    local p = me()
    for _, b in ipairs(p and p.buffs or {}) do if b == LEVEL_SYNC_BUFF then return true end end
    return false
end
windower.register_event('incoming text', function(original)
    if not original then return end
    if original:find('Level Sync activated', 1, true)
       or original:find('master level has been restricted', 1, true)
       or original:find('level has been restricted', 1, true) then
        P.sync_result, P.sync_ending = 'ok', nil
    elseif original:find('Level Sync could not be activated', 1, true) then
        P.sync_result = 'fail'
    elseif original:find('Level Sync will be deactivated', 1, true) then
        P.sync_ending = os.clock()
    elseif original:find('Level Sync effect wears off', 1, true) then
        P.sync_ending, P.sync_who = nil, nil
    end
end)

-- v5.27: retail ignores "Level Sync off" (0x077 ChangeKind 7) sent with the
-- leader's own name (11-23 09:01: no "will be deactivated" notice, 45s timeout).
-- The party menu sends it with the designee's name. The designee is flagged in
-- the party list packet 0x0DD: Flags (0x14, u16) bit 0x100 = LevelSyncFlg.
windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x0DD or not data or #data < 0x16 then return end
    local pid = data:byte(5) + data:byte(6) * 256 + data:byte(7) * 65536 + data:byte(8) * 16777216
    local flags = data:byte(0x15) + data:byte(0x16) * 256
    -- v6.40: our own entry's party leader flag (bit 0x04), i_lead's fallback
    local _pl = windower.ffxi.get_player()
    if _pl and _pl.id == pid then P.my_lead_flag = (math.floor(flags / 4) % 2 == 1) end
    local name
    for _, m in ipairs(members()) do
        if m.id == pid then name = m.name; break end
    end
    if not name then
        local ok, p = pcall(packets.parse, 'incoming', data)
        name = ok and p and p['Name'] or nil
        if name == '' then name = nil end
    end
    if not name then return end
    if math.floor(flags / 256) % 2 == 1 then   -- bit 0x100
        if P.sync_who ~= name then dbg('Level Sync designee (0x0DD): ' .. name) end
        P.sync_who = name
    elseif P.sync_who and P.sync_who:lower() == name:lower() then
        P.sync_who = nil
    end
end)

-- send "Level Sync off" and watch for the game's 30s notice: designee's name
-- first, then each player (designee unknown), then our own name
local function sync_off_request(nap)
    local tried, names = {}, {}
    local function add(n) if n and n ~= '' and not tried[n:lower()] then tried[n:lower()] = true; names[#names + 1] = n end end
    add(P.sync_who)
    for _, m in ipairs(members()) do if not m.trust then add(m.name) end end
    add(my_name())
    for _, n in ipairs(names) do
        P.sync_ending = nil
        dbg('Level Sync off request with name ' .. n)
        level_sync(n, false)
        local t0 = os.clock()
        while not P.sync_ending and os.clock() - t0 < 3 do
            if not nap(0.5) then return nil end
        end
        if P.sync_ending then
            dbg('Level Sync off accepted (name ' .. n .. ')')
            return true
        end
    end
    return false
end

-- wait until the old sync is gone: our buff drops, or 32s after the game's
-- "will be deactivated in 30 seconds" (a member out of range never had the buff)
local function wait_sync_off(nap)
    local t0 = os.clock()
    while true do
        if os.clock() - t0 > 45 then return false end
        local ending = P.sync_ending
        if not sync_on() and (not ending or os.clock() - ending > 32) then
            if ending or os.clock() - t0 > 3 then return true end
        end
        if not nap(1) then return nil end
    end
end

-- nap(s) sleeps and returns false if the caller was cancelled
local function set_level_sync(ctx, who, nap)
    nap = nap or function(s) coroutine.sleep(s); return true end
    if P.sync_busy and os.clock() - P.sync_busy < 60 then
        reply(ctx, 'Level Sync change already in progress -- wait for it.')
        return false
    end
    P.sync_busy = os.clock()
    local function out(ok, text) P.sync_busy = nil; if text then reply(ctx, text) end; return ok end
    local was = P.sync_who
    if sync_on() and was and was:lower() == who:lower() then
        return out(true, 'Level Sync is already on ' .. who .. '.')
    end
    for attempt = 1, 2 do
        if sync_on() or P.sync_ending then
            if not P.sync_ending then
                say('Level Sync already on' .. (was and (' (' .. was .. ')') or '') .. ' -- turning it off first.')
                reply(ctx, 'Level Sync is already on' .. (was and (' ' .. was) or '') ..
                      ' -- turning it off, then syncing to ' .. who .. ' (about 30s).')
                local r = sync_off_request(nap)   -- v5.27
                if r == nil then return out(false) end
                if not r then
                    return out(false, 'The game ignored "Level Sync off" (tried ' ..
                               (was or 'every member') .. '). Remove it from the party menu, then aa sync ' .. who .. '.')
                end
            end
            local off = wait_sync_off(nap)
            if off == nil then return out(false) end
            if not off then return out(false, 'Old Level Sync did not end within 45s -- not syncing to ' .. who .. '.') end
            if not nap(1) then return out(false) end
        end
        if not member(who) then return out(false, who .. ' is not in the party -- no Level Sync.') end
        P.sync_result = nil
        level_sync(who, true)
        local t0 = os.clock()
        while not P.sync_result and os.clock() - t0 < 6 do
            if not nap(0.5) then return out(false) end
        end
        if P.sync_result == 'ok' or (P.sync_result == nil and sync_on()) then
            P.sync_who = who
            say('Level Sync set to ' .. who .. '.')
            return out(true, 'Level Sync set to ' .. who .. '.')
        end
        if P.sync_result ~= 'fail' then
            return out(false, 'No answer from the game on Level Sync to ' .. who .. '.')
        end
        if attempt == 1 then
            -- refused: an old sync we could not see (not on us) may still be on --
            -- send "off" once and watch for the game's 30s notice
            say('Level Sync to ' .. who .. ' refused -- trying "sync off" first.')
            local r = sync_off_request(nap)   -- v5.27
            if r == nil then return out(false) end
            if not r then break end
            reply(ctx, 'An old Level Sync was still on -- ending it, then syncing to ' .. who .. ' (about 30s).')
        end
    end
    return out(false, 'Level Sync to ' .. who .. ' could not be activated: a party member has a status ' ..
               'that blocks it (e.g. Level Restriction from capped content).')
end

-- ---------------------------------------------------------------------------
-- aa fight: the leader pulls, members assist the leader's pulls
-- ---------------------------------------------------------------------------
-- v4.75: ASSIST / PULL on their own mean "stay where you are" (Mark, 11-18:
-- "If the player runs ASSIST, then they want to stay where they are. but if
-- aa fight is ran, we want to stack and fight."). They end aa fight's
-- following, re-stacking and the leader's fight spot. aa fight itself starts
-- ASSIST / PULL, so commands within FIGHT_OWN_SECS of it don't count.
FIGHT_OWN_SECS = 3
local function leave_fight_mode(why)
    if os.clock() - (P.fight_at or -99) < FIGHT_OWN_SECS then return end
    local had = P.follow_fight or (AA_ANCHOR ~= nil)
    if P.follow_fight then P.follow, P.follow_fight = nil, false; P.stack = nil; run_stop() end
    if aa_clear_anchor then aa_clear_anchor(why) end
    if had then say('FIGHT mode off (' .. why .. ') -- staying where you are, no stacking.') end
end

local function do_fight(ctx)
    P.fight_at = os.clock()   -- v4.75: the ASSIST / PULL this starts keeps fight mode
    if gsc_on_fight then pcall(gsc_on_fight) end   -- v4.90: profiles + learned damage
    if i_lead() then
        P.follow, P.follow_fight = nil, false
        -- wait (stack_wait at most) for party members in this zone to stack on us
        local t0 = os.clock()
        while os.clock() - t0 < opt('stack_wait') do
            local all = true
            for _, m in ipairs(members()) do
                if not m.trust and m.name ~= my_name() and m.zone == zone_id() then
                    local d = dist_to_name(m.name)
                    if not d or d > opt('party_range') + 0.5 then all = false; break end
                end
            end
            if all then break end
            coroutine.sleep(0.5)
        end
        -- v4.46: Trusts first. Inside the join window wait it out, then call
        -- them -- never pull with an empty party because the calls failed.
        if trusts_wanted() > 0 and trust_count() < trusts_wanted() and not engaged() then
            local g = P.gen
            local left = aa_trust_hold()
            if left > 0 then
                say(string.format('FIGHT: waiting %ds (no Trusts for 120s after a player joins), then calling Trusts.', math.ceil(left)))
                local t_end = os.clock() + left
                local next_report = os.clock() + TRUST_WAIT_REPORT
                while os.clock() < t_end do
                    if os.clock() >= next_report then
                        trust_countdown(t_end - os.clock(), 'then pulling')
                        next_report = next_report + TRUST_WAIT_REPORT
                    end
                    coroutine.sleep(1)
                    if g ~= P.gen then return end
                end
                say('TRUSTS: wait over -- calling Trusts.')
            end
            call_all_trusts(g)
            if g ~= P.gen then return end
            say('FIGHT: ' .. trust_count() .. ' Trust(s) in the party.')
        end
        if aa_set_anchor then aa_set_anchor() end   -- v4.75: the leader keeps this spot
        say('FIGHT: leader -- pulling.')
        P.fight_at = os.clock()
        start_mode('pull')
        return
    end
    local L = leader_name()
    local lm = member(L)
    if not L or not lm then reply(ctx, my_name() .. ': no party leader found -- not fighting.'); return end
    if lm.zone and lm.zone ~= zone_id() then
        reply(ctx, my_name() .. ': ' .. L .. ' is not in my zone -- not fighting.'); return
    end
    if not engaged() then
        local d = dist_to_name(L)
        if not d then reply(ctx, my_name() .. ": can't see " .. L .. ' -- not fighting.'); return end
        if d > opt('stack_precision') then
            say('FIGHT: stacking on ' .. L .. ' (' .. string.format('%.1f', d) .. 'y).')
            if not stack_on(L) then
                reply(ctx, my_name() .. ': could not get on top of ' .. L .. ' -- not fighting.')
                return
            end
        end
    else
        -- v4.75: already fighting -- stack anyway when close (11-18: Myth stayed
        -- off the stack for 30 min because aa fight came while he was engaged)
        local d = dist_to_name(L)
        if d and d > opt('party_range') + 0.5 and d <= opt('restack_max') then
            say('FIGHT: fighting, but ' .. string.format('%.1f', d) .. 'y from ' .. L .. ' -- stacking now.')
            stack_on(L, nil, nil, true)
        elseif d and d > opt('restack_max') then
            say('FIGHT: ' .. string.format('%.1f', d) .. 'y from ' .. L .. ' -- stacking after this fight.')
        end
    end
    P.follow, P.follow_fight = L, true
    say('FIGHT: assisting ' .. L .. "'s pulls (stacking on " .. L .. ' after each kill, no following).')
    P.fight_at = os.clock()
    start_mode('assist')
end

-- v5.31: aa stop stops EVERYTHING right away (Mark, 2026-11-23: "'aa stop'
-- should stop all aa loops and actions, such as nav, follow, fighting, etc."):
-- aa nav, follow / aa fight (following, stacking, re-stacking, fight spot), a
-- running sequence (invite, retrust, sneak, mount ... -- not an aa update),
-- a warp ring waiting to go off (your ring goes back), and the fight itself
-- (autoattack.lua: loop off, /attack off). Returns what was stopped.
local function stop_everything(why)
    local what = {}
    -- v6.94 (Mark, 12-26: "//aa stop should stop the same as //aa farm stop"):
    -- aa farm <route> / aa farm beads end too
    if aa_farm_stop then
        local ok, rf, fb = pcall(aa_farm_stop, why)
        if ok and rf then what[#what + 1] = 'farm route' end
        if ok and fb then what[#what + 1] = 'farm beads' end
    end
    if aa_nav_stop then
        local ok, r = pcall(aa_nav_stop)
        if ok and r then what[#what + 1] = 'nav' end
    end
    if P.follow then what[#what + 1] = (P.follow_fight and 'aa fight' or ('following ' .. P.follow)) end
    if P.stack then what[#what + 1] = 'stacking' end
    P.follow, P.follow_fight, P.stack = nil, false, nil
    run_stop()
    if aa_clear_anchor then aa_clear_anchor(why) end   -- v4.75
    if P.busy and P.busy ~= 'update' and not P.updating then
        what[#what + 1] = P.busy
        P.gen = P.gen + 1; P.busy, P.step = nil, 'idle'
    end
    if P.warp_ring_on or P.warping then
        what[#what + 1] = 'warp'
        P.warp_gen = (P.warp_gen or 0) + 1
        P.warping = false
        if P.warp_ring_on and aa_warp_restore then pcall(aa_warp_restore, false) end
    end
    if aa_pop_on and aa_pop_on() then aa_pop_stop(why); what[#what + 1] = 'aa pop' end   -- v5.66
    if aa_running and aa_running() then what[#what + 1] = 'fighting' end
    return what
end
AA_STOP_EVERYTHING = stop_everything

-- aa stop (tell / party): stop everything now (v5.31; before: finish the fight first)
local function do_stop(ctx)
    local what = stop_everything('aa stop')
    send('aa stop')   -- autoattack.lua: loop off, /attack off, moving off
    local txt = my_name() .. ': stopped' .. (#what > 0 and (' (' .. table.concat(what, ', ') .. ')') or ' (nothing was running)') .. '.'
    say(txt)
    if ctx.src ~= 'party' or #what > 0 then reply(ctx, txt) end
end

-- ---------------------------------------------------------------------------
-- aa invite
-- ---------------------------------------------------------------------------
local function run_invite(g, ctx, inv, sync, lead, fight)
    local requester = ctx.sender or my_name()
    local myz = zone_id()

    -- 1. same zone (the invitee; v6.27: the requester only for "aa invite me" --
    -- Mark, 12-16: "'aa invite vayne' should be like 'aa invite me' ... instead
    -- it invites vayne": the sender may be anywhere)
    P.step = 'zone check'
    local checked = {}
    -- v6.27: a player who isn't a friend (no AutoAttack to ask): just invite
    local noaa = (inv ~= requester) and not friend_map()[inv:lower()]
    local wherei = noaa and function() return nil end or where
    for _, who in ipairs({inv}) do
        if who ~= my_name() and not checked[who] then
            checked[who] = true
            if not noaa then
                local w = where(g, who)
                if not alive(g) then return end
                if not w then return fail(g, ctx, 'No answer from ' .. who .. "'s AutoAttack -- invite cancelled.") end
                if w.zone ~= myz then return fail(g, ctx, who .. ' is not in my zone -- invite cancelled.') end
                if who == inv then checked.inv = w end
            end
        end
    end
    local wi = checked.inv or wherei(g, inv)
    local already = member(inv) ~= nil

    -- 2. the invitee's own party
    if not already and wi then
        if wi.p == 2 then
            return fail(g, ctx, inv .. ' is in a party with other players -- they need "aa disband" or "aa leave" first.')
        elseif wi.p == 1 then
            P.step = 'asking ' .. inv .. ' to drop their Trusts'
            local a = ask(g, inv, 'd', requester)
            if not alive(g) then return end
            if not a then return fail(g, ctx, 'No answer from ' .. inv .. "'s AutoAttack -- invite cancelled.") end
            if not a:find('^ok') then
                return fail(g, ctx, inv .. " can't leave their party right now (" .. a .. ') -- invite cancelled.')
            end
        end
    end

    -- 3. finish the current fight (no new pulls)
    local was_running = aa_running()
    local was_mode = aa_get_mode()
    if not already and (was_running or party_fighting()) then
        P.step = 'finishing the current fight'
        if not finish_fights(g, opt('finish_timeout'), ctx, 'inviting ' .. inv) then
            if alive(g) and was_running and aa_running() then aa_set_mode(was_mode) end
            return fail(g, ctx, 'Still fighting after ' .. opt('finish_timeout') .. 's -- invite cancelled.')
        end
        if aa_running() then stop_fight_only() end
        P.follow_fight = false
        if not sleep(g, 1.5) then return end
    end

    -- 4. drop Trusts
    local dropped_at = nil
    if not already and trust_count() > 0 then
        P.step = 'dropping Trusts'
        if not drop_trusts(g) then
            if not alive(g) then return end
            return fail(g, ctx, 'Trusts did not leave -- invite cancelled.')
        end
        dropped_at = os.clock()
        if not sleep(g, 1) then return end
    end

    -- v5.76: never invite into an alliance, and re-check the invitee right
    -- before the invite (a solo invitee who has called Trusts since step 2 is a
    -- party leader -- accepting then can end in an alliance)
    if not already then
        local st = alliance_state()
        if st.on then
            P.step = 'breaking up the alliance'
            P.al_next, P.al_tries = 0, 0
            alliance_break(st, 'before inviting ' .. inv)
            if not sleep(g, 3) then return end
            st = alliance_state()
            if st.on then return fail(g, ctx, 'My party is in an alliance that would not break up -- invite cancelled (/acmd breakup by hand).') end
        end
        if inv ~= my_name() then
            local w2 = wherei(g, inv)
            if not alive(g) then return end
            if w2 and not w2.mine then
                if w2.a == 1 then
                    return fail(g, ctx, inv .. ' is in an alliance -- they need /acmd leave (or the alliance leader /acmd breakup) first. Invite cancelled.')
                elseif w2.p == 2 then
                    return fail(g, ctx, inv .. ' is in a party with other players -- they need "aa disband" or "aa leave" first.')
                elseif w2.p == 1 then
                    P.step = 'asking ' .. inv .. ' to drop their Trusts (again)'
                    local a = ask(g, inv, 'd', requester)
                    if not alive(g) then return end
                    if not a or not a:find('^ok') then
                        return fail(g, ctx, inv .. ' has Trusts out and could not drop them (' .. tostring(a or 'no answer') .. ') -- invite cancelled.')
                    end
                    if not sleep(g, 1) then return end
                end
            end
        end
    end

    -- 5. invite
    if not already then
        P.step = 'inviting ' .. inv
        send('input /pcmd add ' .. inv)
        -- v5.77: wait invite_wait (180s, was 30). Every invite_check s: the
        -- invitee's AA is asked again -- in an alliance -> cancel; Trusts out ->
        -- drop them (so a late accept can't make an alliance) -- then the invite
        -- goes out again and the sender hears how long is left.
        local t0 = os.clock()
        local wait = tonumber(opt('invite_wait')) or 180
        local every = tonumber(opt('invite_check')) or 60
        local next_check = t0 + every
        while not member(inv) do
            local now = os.clock()
            if now - t0 > wait then
                -- v5.76: the invitation stays open in their game -- accepting it late
                -- (with their own party by then) is how the 11-30 alliance happened
                P.inv_stale = {name = inv, t = os.clock()}
                if inv ~= my_name() then
                    tell(inv, '[AA] ' .. my_name() .. ': the invite timed out -- please decline it, then send "aa invite me" again.')
                end
                return fail(g, ctx, inv .. ' did not join within ' .. math.floor(wait) .. 's.')
            end
            if now >= next_check and inv ~= my_name() then
                next_check = now + every
                local w3 = wherei(g, inv)
                if not alive(g) then return end
                if member(inv) then break end
                if w3 and w3.a == 1 then
                    return fail(g, ctx, inv .. ' is in an alliance now -- invite cancelled (they need /acmd leave first).')
                elseif w3 and w3.p == 2 then
                    return fail(g, ctx, inv .. ' is in a party with other players now -- invite cancelled.')
                elseif w3 and w3.p == 1 then
                    local a = ask(g, inv, 'd', requester)
                    if not alive(g) then return end
                    if not a or not a:find('^ok') then
                        return fail(g, ctx, inv .. ' has Trusts out again and could not drop them -- invite cancelled.')
                    end
                end
                if member(inv) then break end
                local left = math.max(0, math.floor(wait - (os.clock() - t0)))
                reply(ctx, 'Still waiting for ' .. inv .. ' to accept the invite (' .. left .. 's left) -- sent it again.')
                send('input /pcmd add ' .. inv)
            end
            if not sleep(g, 1) then return end
        end
        P.last_join = os.clock()
        say(inv .. ' joined.')
        if not sleep(g, 2) then return end
    end

    -- 6. Level Sync
    if sync then
        P.step = 'Level Sync to ' .. sync
        if member(sync) then
            set_level_sync(ctx, sync, function(t) return sleep(g, t) end)   -- v5.26
            if not alive(g) then return end
            if not sleep(g, 2) then return end
        else
            reply(ctx, sync .. ' is not in the party -- no Level Sync.')
        end
    end

    -- 7. hand off the leader
    local resume = fight or was_running
    if lead and lead ~= my_name() then
        P.step = 'passing leader to ' .. lead
        send('input /pcmd leader ' .. lead)
        local t0 = os.clock()
        while leader_name() ~= lead do
            if os.clock() - t0 > 10 then break end
            if not sleep(g, 1) then return end
        end
        if leader_name() == lead then
            -- the new leader calls Trusts right away (no wait) and starts the fight
            local a = ask(g, lead, 'lead', 'f' .. (resume and 1 or 0))
            if not alive(g) then return end
            if not a then reply(ctx, 'No answer from ' .. lead .. "'s AutoAttack -- they need to call Trusts / fight themselves.") end
            return done(g, ctx, 'Done: ' .. inv .. ' in the party, leader is ' .. lead .. '.')
        end
        reply(ctx, 'Could not pass leader to ' .. lead .. ' -- I stay leader.')
    end

    -- 8. we are still the leader: wait for Trusts, call them, fight again
    if trusts_wanted() > 0 then
        if not wait_trust_time(g, latest(dropped_at, P.last_join)) then return end
        P.step = 'calling Trusts'
        call_all_trusts(g)
        if not alive(g) then return end
    end
    done(g, ctx, 'Done: ' .. inv .. ' is in the party.' .. (resume and ' Fighting again.' or ''))
    if resume then party_command('aa fight') end
end

local function cmd_invite(ctx, w)
    if not w[2] then return reply(ctx, 'Use: aa invite me|<name> [sync <name>] [leader <name>] [fight]') end
    local inv = resolve(w[2], ctx.sender)
    -- v6.27: any player name (not only friends): invited without AutoAttack checks
    if not inv and w[2]:match('^%a+$') and #w[2] >= 3 then inv = w[2]:sub(1, 1):upper() .. w[2]:sub(2):lower() end
    if not inv then return reply(ctx, '"' .. w[2] .. '" is not a player name.') end
    if inv == my_name() then return reply(ctx, "I can't invite myself.") end
    local sync, lead, fight = nil, nil, false
    local i = 3
    while w[i] do
        if w[i] == 'sync' or w[i] == 'leader' or w[i] == 'lead' then
            local who = resolve(w[i + 1], ctx.sender)
            if not who then return reply(ctx, '"' .. tostring(w[i + 1]) .. '" after ' .. w[i] .. ' is not on my friend list.') end
            if w[i] == 'sync' then sync = who else lead = who end
            i = i + 2
        elseif w[i] == 'fight' then
            fight = true; i = i + 1
        else
            return reply(ctx, 'Unknown word "' .. w[i] .. '". Use: aa invite me|<name> [sync <name>] [leader <name>] [fight]')
        end
    end
    if has_players() and not i_lead() then
        if ctx.src == 'party' then return end  -- in party chat only the leader acts
        return reply(ctx, 'Not party leader -- send this to ' .. tostring(leader_name()) .. '.')
    end
    local g = begin(ctx, 'invite ' .. inv)
    if g then
        run_invite(g, ctx, inv, sync, lead, fight)
    end
end

-- ---------------------------------------------------------------------------
-- v6.27: aa raise me | aa raise <name> (Mark, 12-16: "the receiver will use
-- that highest level raise they have, such as Raise II instead of Raise, on
-- the character of mention"). Arise > Raise III > Raise II > Raise: known,
-- castable by main or sub job, MP and recast ready. If the cast doesn't
-- start (job points, silence ...) the next one down is tried.
-- ---------------------------------------------------------------------------
P.RAISES = {{id = 494, en = 'Arise'}, {id = 140, en = 'Raise III'}, {id = 13, en = 'Raise II'}, {id = 12, en = 'Raise'}}
function P.raise_list()
    local p = me()
    if not p then return {} end
    local known = windower.ffxi.get_spells() or {}
    local rc = windower.ffxi.get_spell_recasts() or {}
    local mp = (p.vitals and p.vitals.mp) or 0
    local out = {}
    for _, r in ipairs(P.RAISES) do
        local sp = res.spells[r.id]
        if sp and known[r.id] then
            local lv = sp.levels or {}
            local ml, sl = lv[p.main_job_id], lv[p.sub_job_id]
            local job_ok = (ml and (ml <= (p.main_job_level or 0) or (ml > 99 and (p.main_job_level or 0) >= 99)))
                or (sl and sl <= (p.sub_job_level or 0))
            if job_ok and mp >= (sp.mp_cost or 0) and (rc[sp.recast_id] or 0) == 0 then out[#out + 1] = r.en end
        end
    end
    return out
end
function P.cmd_raise(ctx, w)
    if not w[2] then return reply(ctx, 'Use: aa raise me|<name>') end
    local who = resolve(w[2], ctx.sender)
    if not who and w[2]:match('^%a+$') and #w[2] >= 3 then who = w[2]:sub(1, 1):upper() .. w[2]:sub(2):lower() end
    if not who then return reply(ctx, '"' .. w[2] .. '" is not a player name.') end
    local mob = windower.ffxi.get_mob_by_name(who)
    if not mob then
        if ctx.src == 'party' then return end
        return reply(ctx, my_name() .. ': ' .. who .. ' is not near me (same zone, in sight).')
    end
    local ko = (mob.status == 2 or mob.status == 3) or (mob.hpp or 1) == 0
    if not ko then
        if ctx.src == 'party' then return end
        return reply(ctx, my_name() .. ': ' .. who .. ' is not KO\'d.')
    end
    local list = P.raise_list()
    if #list == 0 then
        if ctx.src == 'party' then return end   -- in party chat only those who can raise answer
        return reply(ctx, my_name() .. ': no Raise spell ready (not known / job / MP / recast).')
    end
    local d = math.sqrt(mob.distance or 0)
    if d > 21 then return reply(ctx, string.format('%s: %s is %dy away -- I raise from within 20y (bring me closer or come to me).', my_name(), who, math.floor(d + 0.5))) end
    coroutine.schedule(function()
        for _, sp in ipairs(list) do
            P.raise_cast = {t = os.clock(), started = false}
            send('input /ma "' .. sp .. '" ' .. who)
            local t0 = os.clock()
            while os.clock() - t0 < 3 and not P.raise_cast.started do coroutine.sleep(0.2) end
            if P.raise_cast.started then
                P.raise_cast = nil
                return reply(ctx, my_name() .. ': casting ' .. sp .. ' on ' .. who .. '.')
            end
            say('raise: ' .. sp .. ' did not start -- trying the next one.')
        end
        P.raise_cast = nil
        reply(ctx, my_name() .. ': could not cast a Raise on ' .. who .. ' (' .. table.concat(list, ', ') .. ' tried).')
    end, 0)
end
windower.register_event('action', function(act)   -- v6.27: my spell started (category 8)
    local rcz = P.raise_cast
    if not rcz or not act or act.category ~= 8 then return end
    local p = me()
    if p and act.actor_id == p.id and act.param ~= 28787 then rcz.started = true end
end)

-- ---------------------------------------------------------------------------
-- the other commands
-- ---------------------------------------------------------------------------
local function status_line()
    local p = me()
    if not p then return my_name() .. ': no player data.' end
    local v = p.vitals or {}
    local job = tostring(p.main_job) .. tostring(p.main_job_level or '') .. '/' .. tostring(p.sub_job or '-')
    local mode = aa_running() and aa_get_mode():upper() or 'OFF'
    local s = string.format('%s %s: %s | HP %d%% MP %d%% TP %d | %s',
        p.name, job, mode, v.hpp or 0, v.mpp or 0, v.tp or 0, i_lead() and 'leader' or ('leader ' .. tostring(leader_name())))
    if P.busy then s = s .. ' | ' .. P.busy .. ': ' .. P.step end
    if P.follow then s = s .. ' | following ' .. P.follow end
    return s
end

local HELP = {
    'aa invite me|<name> [sync <name>] [leader <name>] [fight] | raise me|<name>',
    'aa fight | stop | stack (on leader) | follow [name] | unfollow | cancel | status | ping',
    'aa disband | leave | leader <name> | sync <name> | unsync | trusts [grp] | retr | retrust',
    'aa rest | mount [name] | dismount | pass | lot | pull [dir] | assist | ws on|off',
    'aa sneak | invis | sneak invis  (spell, else Spectral Jig, else Silent Oil / Prism Powder)',
    'aa warp | aa 299  (party: a Warp II mage warps everyone, else each uses its Warp Ring)',
    'aa getempring | aa buy empring  (v8.23, 500 Escha Beads: drop your Emporox\'s Ring, get a new one from Emporox, wardrobe 6, use it, warp out)',
    'aa nav <zone or place>  (v5.06: each AA warps there its own fastest way) | aa nav cancel',
    'aa buy <item> [qty] | aa buy pots [n] | aa buy stockup (or aa stockup) | aa buy list [text] | aa buy scan  (v5.45: Curio Vendor / Green Thumb Moogle; v5.61: Asrahd; v6.08: pots)',
    'aa con <console command>  (v6.79: /t <name> aa con <cmd> or /t <name> /con <cmd> runs it on their client; /p aa con <cmd> on every party member; //x = console, /x = game command)',
    'aa find <item> [all]  (v6.73: every character on this PC; /t <name> aa find <item> asks their PC; /p aa find <item>: each member for themselves)',
    "aa trade seals | crests (every seal + crest, stored with Shami) | rems (Rem's Tales to Monisette) | trade list | trade swap <from> <to> [n] | trade rate 2|3|auto  (v5.49)",
    'aa pop <farm> | pop stop | pop status | pop pos | pop spot add [set]|list|del <n> [set]|clear [set]  (v5.66, v5.68 farm spots: farm the pop item, trade it to the ???, kill the NM, repeat -- aa_config.lua pop_farm)',
    'aa reload  (/t: that character, /p: everyone) | aa reload all  (whole party)',
    'aa update [me|force]  (whole party, any zone; "me" = only you -- newest AutoAttack from GitHub, then reload)',
    'aa update previous | aa update 4.88 | aa update list  (go back to an older version on GitHub; [me] = only you)',
    'aa version [me]  (whole party compares with GitHub)  |  aa rollback [all]  (back to the version before the last update)',
}

local function cmd_follow(ctx, w)
    local who = w[2] and resolve(w[2], ctx.sender) or nil
    if w[2] and not who then return reply(ctx, '"' .. w[2] .. '" is not on my friend list.') end
    if not who then
        if has_players() and not i_lead() then who = leader_name()
        elseif ctx.sender and ctx.sender ~= my_name() then who = ctx.sender end
    end
    if not who or who == my_name() then
        if ctx.src == 'party' and ctx.self then return end
        return reply(ctx, my_name() .. ': follow whom? (aa follow <name>)')
    end
    P.follow, P.follow_fight = who, false
    say('following ' .. who .. '.')
    if ctx.src ~= 'party' then reply(ctx, my_name() .. ' is following ' .. who .. '.') end
end

-- v4.48: always stacks on the party leader (a name after "stack" is ignored);
-- the leader itself stays put.
local function cmd_stack(ctx, w)
    if not has_players() then
        if ctx.src ~= 'party' then reply(ctx, my_name() .. ' is not in a party -- no leader to stack on.') end
        return
    end
    local who = leader_name()
    if not who then return reply(ctx, my_name() .. ': no party leader found -- not stacking.') end
    if who == my_name() then return end   -- the leader is the spot
    local lm = member(who)
    if lm and lm.zone and lm.zone ~= zone_id() then
        return reply(ctx, my_name() .. ': ' .. who .. ' is not in my zone -- not stacking.')
    end
    -- v4.78: stacks while fighting too (asked for; the mob follows you)
    local fighting = engaged()
    local d = dist_to_name(who)
    if not d then return reply(ctx, my_name() .. ": can't see " .. who .. '.') end
    if fighting then say(string.format('fighting, %.1fy from %s -- stacking anyway.', d, who)) end
    if stack_on(who, nil, nil, fighting) then
        local d2 = dist_to_name(who)
        say(string.format('stacked on %s (%.2fy).', who, d2 or 0))
    else
        reply(ctx, my_name() .. ': could not get on top of ' .. who .. '.')
    end
end

-- v4.57: drop our own Trusts FIRST, then /pcmd breakup (or leave), then
-- check the party really emptied and try again if it didn't. Sent with
-- Trusts still out, /pcmd breakup only released the Trusts and the players
-- stayed in the party (Scracheebrat, 2026-11-17).
local function wait_until(cond, secs)
    local t0 = os.clock()
    while not cond() and os.clock() - t0 < secs do coroutine.sleep(0.5) end
    return cond()
end

-- v4.58: true while the game still shows us in a party (we are flagged as
-- leader / a party leader id is set) but nobody else is in it.
local function solo_party()
    if has_players() or trust_count() > 0 then return false end
    local party = windower.ffxi.get_party()
    if not party then return false end
    if party.p0 and party.p0.is_leader == true then return true end
    local lid = party.party1_leader
    return lid ~= nil and lid ~= 0
end

local function cmd_disband(ctx, leave_only)
    local what = leave_only and 'leave' or 'disband'
    if engaged() or party_fighting() then
        return reply(ctx, my_name() .. " is fighting -- can't " .. what .. ' right now.')
    end
    P.follow_fight = false
    if aa_running() then stop_fight_only() end

    local dropped = false
    if i_lead() and trust_count() > 0 then
        dbg('DISBAND: releasing ' .. trust_count() .. ' Trust(s) before the ' .. what .. '.')
        send('input ' .. opt('retr_command'))
        dropped = true
        coroutine.sleep(1)
        if not wait_until(function() return trust_count() == 0 end, 5) then
            dbg('DISBAND: ' .. trust_count() .. ' Trust(s) still listed -- going ahead anyway.')
        end
        coroutine.sleep(1)
    end

    if not has_players() then
        -- v4.58: no players and no Trusts can still leave a "party of 1" with
        -- us as leader, which blocks invites. Break it up / leave it.
        if solo_party() then
            dbg('DISBAND: party of 1 still up -- clearing it.')
            for attempt = 1, 3 do
                local cmd = (attempt % 2 == 1) and 'input /pcmd breakup' or 'input /pcmd leave'
                dbg('DISBAND: party-of-1 attempt ' .. attempt .. ' -- ' .. cmd:sub(7) .. '.')
                send(cmd)
                if wait_until(function() return not solo_party() end, 3) then break end
            end
            if solo_party() then
                return reply(ctx, my_name() .. ' could not clear their party of 1 -- try /pcmd leave by hand.')
            end
            return reply(ctx, my_name() .. (dropped and ' dropped their Trusts and' or '')
                         .. ' disbanded their party of 1 -- ready for an invite.')
        end
        if dropped then
            return reply(ctx, my_name() .. ' dropped their Trusts -- ready for an invite.')
        end
        return reply(ctx, my_name() .. ' is not in a party -- ready for an invite.')
    end

    local breakup = false
    for attempt = 1, 3 do
        breakup = (not leave_only) and i_lead()
        dbg('DISBAND: attempt ' .. attempt .. ' -- ' .. (breakup and '/pcmd breakup' or '/pcmd leave') .. '.')
        send(breakup and 'input /pcmd breakup' or 'input /pcmd leave')
        if wait_until(function() return not has_players() end, 4) then break end
    end

    if has_players() then
        reply(ctx, my_name() .. ' could not ' .. what .. ' -- still in a party (leader: '
              .. tostring(leader_name()) .. ').')
    elseif breakup then
        reply(ctx, my_name() .. ' disbanded the party.')
    else
        reply(ctx, my_name() .. ' left the party.')
    end
end

local function need_lead(ctx)
    if i_lead() then return true end
    if ctx.src ~= 'party' then reply(ctx, my_name() .. ' is not party leader (' .. tostring(leader_name()) .. ' is).') end
    -- v6.40 (Mark, 12-21: "/p aa leader shadow sync myth on myths client ... didn't
    -- change leader or sync. same thing happened a few days ago"): a party
    -- command you typed yourself that needs the leader says why it didn't run
    local pt = windower.ffxi.get_party()
    dbg(string.format('need leader: leader_name=%s party1_leader=%s my 0x0DD leader flag=%s', tostring(leader_name()),
        tostring(pt and pt.party1_leader), tostring(P.my_lead_flag)))
    if ctx.src == 'party' and ctx.self then
        windower.add_to_chat(207, '[AA] ' .. my_name() .. ' is not the party leader here (' .. tostring(leader_name() or 'leader unknown') ..
            ') -- only the leader runs that. (debug: party1_leader ' .. tostring(pt and pt.party1_leader) .. ', flag ' .. tostring(P.my_lead_flag) .. ')')
    end
    return false
end

local function cmd_rest(ctx)
    if engaged() or party_fighting() then return reply(ctx, my_name() .. " is fighting -- can't rest.") end
    P.follow, P.follow_fight = nil, false
    run_stop()
    if aa_running() then stop_fight_only() end
    coroutine.sleep(1)
    send('input /heal on')
    say('resting until HP/MP are full.')
    local t0 = os.clock()
    coroutine.sleep(4)
    while os.clock() - t0 < 900 do
        local p = me()
        if not p or p.status ~= 33 then
            say('rest ended (no longer resting).')
            return
        end
        local v = p.vitals or {}
        if (v.hpp or 0) >= 100 and ((v.max_mp or 0) == 0 or (v.mpp or 0) >= 100) then
            send('input /heal off')
            say('HP/MP full -- stood up.')
            if ctx.src ~= 'party' then reply(ctx, my_name() .. ' is rested.') end
            return
        end
        coroutine.sleep(2)
    end
end

local function cmd_pool(ctx, lot)
    local items = windower.ffxi.get_items()
    local pool = items and items.treasure
    local n = 0
    if type(pool) == 'table' then
        for slot, it in pairs(pool) do
            if type(it) == 'table' and (it.item_id or 0) > 0 then
                if lot then windower.ffxi.lot_item(slot) else windower.ffxi.pass_item(slot) end
                n = n + 1
                coroutine.sleep(0.5)
            end
        end
    end
    say((lot and 'lotted on ' or 'passed ') .. n .. ' item(s) in the treasure pool.')
end

local function cmd_trusts(ctx, w)
    if has_players() and not need_lead(ctx) then return end
    local cfg = aa_get_config and aa_get_config()
    if not (cfg and cfg.trusts) then return reply(ctx, my_name() .. ': no trusts set up for this job.') end
    if w[2] then
        if type(cfg.trusts[w[2]]) ~= 'table' then
            return reply(ctx, my_name() .. ': no trust group "' .. w[2] .. '" for this job.')
        end
        cfg.trusts.trust_group = w[2]
        say('trust group set to ' .. w[2] .. ' (this session).')
    end
    if engaged() then return reply(ctx, my_name() .. " is fighting -- can't call Trusts now.") end
    local g = begin(ctx, 'calling Trusts')
    if not g then return end
    P.step = 'calling Trusts'
    call_all_trusts(g)
    done(g, ctx, nil)
    say(trust_count() .. ' Trust(s) in the party.')
end

-- aa retrust: finish the fight (no new pulls), drop the Trusts, wait
-- trust_wait, call them again, then go back to the mode it was in.
local function cmd_retrust(ctx)
    if has_players() and not need_lead(ctx) then return end
    if trusts_wanted() == 0 then return reply(ctx, my_name() .. ': no Trusts set up for this job.') end
    local g = begin(ctx, 'retrust')
    if not g then return end
    local was_running, was_mode = aa_running(), aa_get_mode()
    if was_running or party_fighting() then
        P.step = 'finishing the current fight'
        say('RETRUST: finishing the current fight first (no new pulls).')
        if not finish_fights(g, opt('finish_timeout'), ctx, 'redoing the Trusts') then
            if alive(g) and was_running and aa_running() then aa_set_mode(was_mode) end
            return fail(g, ctx, 'Still fighting after ' .. opt('finish_timeout') .. 's -- retrust cancelled.')
        end
        if aa_running() then stop_fight_only() end
        if not sleep(g, 1.5) then return end
    end
    local dropped_at = nil
    if trust_count() > 0 then
        P.step = 'dropping Trusts'
        if not drop_trusts(g) then
            if not alive(g) then return end
            return fail(g, ctx, 'Trusts did not leave -- retrust cancelled.')
        end
        dropped_at = os.clock()
    end
    if not wait_trust_time(g, latest(dropped_at, P.last_join)) then return end
    P.step = 'calling Trusts'
    call_all_trusts(g)
    if not alive(g) then return end
    done(g, ctx, nil)
    say('RETRUST: ' .. trust_count() .. ' Trust(s) in the party' .. (was_running and (' -- back to ' .. was_mode:upper() .. '.') or '.'))
    if ctx.src ~= 'party' then reply(ctx, my_name() .. ': retrust done, ' .. trust_count() .. ' Trust(s).') end
    if was_running then start_mode(was_mode) end
end

-- ---------------------------------------------------------------------------
-- v4.51: aa sneak | aa invis | aa sneak invis
--   Each character that doesn't already have the buff puts it up -- its own
--   spell first (main or sub job), else Spectral Jig (DNC main/sub, gives
--   both), else the item (Silent Oil = Sneak, Prism Powder = Invisible) --
--   then says in the same channel (/p or /t) that it has it and for how long.
-- ---------------------------------------------------------------------------
local BUFF = {sneak = {id = 71, name = 'Sneak', spell = 'Sneak', item = 'Silent Oil'},
              invis = {id = 69, name = 'Invisible', spell = 'Invisible', item = 'Prism Powder'}}
local BUFF_PERIOD = 0x100000000 / 60   -- the buff clock wraps every ~2.27 years
P.buff_end = {}                        -- [buff id] = os.time() it wears off (from 0x063)

windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x063 or not data or #data < 0xC8 or data:byte(5) ~= 9 then return end
    local now, ends = os.time(), {}
    for i = 1, 32 do
        local b = data:byte(i * 2 + 7) + data:byte(i * 2 + 8) * 256
        if b == 69 or b == 71 or b == 285 then   -- v8.37: + Visitant (Abyssea)
            local o = i * 4 + 0x45
            local raw = data:byte(o) + data:byte(o + 1) * 256 + data:byte(o + 2) * 65536 + data:byte(o + 3) * 16777216
            local base = 1009810800 + raw / 60
            local k = math.ceil((now - base) / BUFF_PERIOD)
            ends[b] = base + k * BUFF_PERIOD
        end
    end
    P.buff_end = ends
end)

local function has_buff(bid)
    local p = me()
    for _, b in ipairs(p and p.buffs or {}) do if b == bid then return true end end
    return false
end
-- v8.37: seconds left on one of those buffs (nav.lua: Visitant), nil = not known
function aa_buff_left(bid)
    local e = P.buff_end and P.buff_end[bid]
    if not e then return nil end
    local l = e - os.time()
    return l > 0 and l or 0
end
local function buff_left(bid)
    local e = P.buff_end[bid]
    if not e then return nil end
    local left = e - os.time()
    return left > 0 and left or nil
end
local function fmt_left(sec)
    if not sec then return '?' end
    sec = math.floor(sec)
    return string.format('%d:%02d', math.floor(sec / 60), sec % 60)
end

local function spell_ready(name)
    local sp = res.spells:with('en', name)
    local p = me()
    if not sp or not p then return false end
    local known = windower.ffxi.get_spells()
    if not known or not known[sp.id] then return false end
    local lv = sp.levels or {}
    local ok = (p.main_job_id and lv[p.main_job_id] and lv[p.main_job_id] <= (p.main_job_level or 0))
            or (p.sub_job_id and lv[p.sub_job_id] and lv[p.sub_job_id] <= (p.sub_job_level or 0))
    if not ok then return false end
    if (p.vitals and p.vitals.mp or 0) < (sp.mp_cost or 0) then return false end
    local rc = windower.ffxi.get_spell_recasts()
    return not (rc and (rc[sp.recast_id or sp.id] or 0) > 0)
end
local function jig_ready()
    local p = me()
    if not p then return false end
    local dnc = (p.main_job == 'DNC' and (p.main_job_level or 0) >= 25)
             or (p.sub_job == 'DNC' and (p.sub_job_level or 0) >= 25)
    if not dnc then return false end
    local ja = res.job_abilities:with('en', 'Spectral Jig')
    local rc = windower.ffxi.get_ability_recasts()
    return ja ~= nil and not (rc and (rc[ja.recast_id] or 0) > 0)
end
local function have_item(name)
    local it = aa_item_named(name)   -- v4.61
    local inv = it and windower.ffxi.get_items(0)
    if not inv then return false end
    for _, e in ipairs(inv) do
        if type(e) == 'table' and e.id == it.id and (e.count or 0) > 0 then return true end
    end
    return false
end

-- wait (max s) for the buff to show; true when it's on
local function wait_buff(bid, s)
    local t0 = os.clock()
    while os.clock() - t0 < s do
        if has_buff(bid) then return true end
        coroutine.sleep(0.25)
    end
    return has_buff(bid)
end

local function cmd_sneak(ctx, w)
    local want = {}
    for _, word in ipairs(w) do
        if word == 'sneak' then want[#want + 1] = 'sneak'
        elseif word == 'invis' or word == 'invisible' then want[#want + 1] = 'invis' end
    end
    -- always Sneak before Invisible (an action after Invisible would drop it)
    table.sort(want, function(a, b) return a == 'sneak' and b ~= 'sneak' end)
    if P.sneaking then return end
    local p = me()
    if not p then return end
    if p.status ~= 0 then
        return reply(ctx, my_name() .. ' is ' .. (p.status == 1 and 'fighting' or 'busy (mounted / resting?)') .. ' -- no ' ..
            table.concat((function() local t = {} for _, k in ipairs(want) do t[#t + 1] = BUFF[k].name end return t end)(), ' / ') .. '.')
    end
    P.sneaking = true
    local missing, why = {}, {}
    for _, k in ipairs(want) do if not has_buff(BUFF[k].id) then missing[#missing + 1] = k end end
    -- v8.15 (Mark, 12-28: "we need to make sure and stand still for using pots"):
    -- AA's walks hold still (nav.lua) and AA waits until you've stopped moving
    if #missing > 0 then
        AA_STAND = os.clock() + 25
        windower.ffxi.run(false)
        local m0 = windower.ffxi.get_mob_by_target('me')
        local t0 = os.clock()
        while m0 and m0.x and os.clock() - t0 < 2 do
            coroutine.sleep(0.25)
            local m1 = windower.ffxi.get_mob_by_target('me')
            if not (m1 and m1.x) or (math.abs(m1.x - m0.x) < 0.05 and math.abs(m1.y - m0.y) < 0.05) then break end
            m0 = m1
        end
    end
    -- v8.15: a Silent Oil (or any action) drops Invisible -- put it back after Sneak
    if has_buff(BUFF.invis.id) then
        local sn, iv = false, false
        for _, k in ipairs(missing) do if k == 'sneak' then sn = true elseif k == 'invis' then iv = true end end
        if sn and not iv then
            missing[#missing + 1] = 'invis'
            local inw = false
            for _, k in ipairs(want) do if k == 'invis' then inw = true end end
            if not inw then want[#want + 1] = 'invis' end
        end
    end
    local jigged = false
    for _, k in ipairs(missing) do
        local b = BUFF[k]
        if not has_buff(b.id) then
            local how
            if spell_ready(b.spell) then
                how = 'spell'; send('input /ma "' .. b.spell .. '" <me>')
            elseif not jigged and jig_ready() then
                how = 'jig'; jigged = true; send('input /ja "Spectral Jig" <me>')
            elseif have_item(b.item) then
                how = 'item'; send('input /item "' .. b.item .. '" <me>')
            end
            if not how then
                why[k] = 'no ' .. b.spell .. ' spell, Spectral Jig or ' .. b.item
            elseif not wait_buff(b.id, how == 'spell' and 10 or 6) then
                why[k] = how == 'spell' and (b.spell .. ' did not land')
                      or how == 'jig' and 'Spectral Jig did not land'
                      or (b.item .. ' did not land')
            else
                dbg(b.name .. ' up (' .. how .. ').')
            end
            coroutine.sleep(how == 'spell' and 2.5 or 1.5)   -- let the next action through
        end
    end
    coroutine.sleep(1)   -- the buff packet (0x063) follows the buff
    local parts = {}
    for _, k in ipairs(want) do
        local b = BUFF[k]
        if has_buff(b.id) then
            parts[#parts + 1] = b.name .. ' ' .. fmt_left(buff_left(b.id))
        else
            parts[#parts + 1] = 'NO ' .. b.name .. (why[k] and (' (' .. why[k] .. ')') or '')
        end
    end
    P.sneaking = false
    AA_STAND = nil   -- v8.15
    reply(ctx, my_name() .. ': ' .. table.concat(parts, ', '))
end

-- ---------------------------------------------------------------------------
-- v4.52: aa warp | aa 299
--   Party (/p): every character stops AA and following. Characters that can
--   cast Warp II say "[AA] <name>: I can Warp II." in /p; after
--   warp_claim_wait the first of them (by name) Warp IIs every other player
--   in the zone, then warps itself (Warp, or Warp II on itself). The others
--   wait for it (warp_wait), then fall back to the ring. With no Warp II mage,
--   each character equips its Warp Ring on the RIGHT ring (ring2), waits
--   warp_ring_delay and uses it; the ring that was there goes back on after
--   the warp (v4.53). By /tell or typed: just this character (Warp spell, else ring).
-- ---------------------------------------------------------------------------
P.warp_gen, P.warp_mages = 0, {}
local WARP_BAGS = {0, 8, 10, 11, 12, 13, 14, 15, 16}   -- inventory + wardrobes

local function spell_usable(name)     -- known, level, MP (recast not checked)
    local sp = res.spells:with('en', name)
    local p = me()
    if not sp or not p then return false end
    local known = windower.ffxi.get_spells()
    if not known or not known[sp.id] then return false end
    local lv = sp.levels or {}
    return ((p.main_job_id and lv[p.main_job_id] and lv[p.main_job_id] <= (p.main_job_level or 0))
         or (p.sub_job_id and lv[p.sub_job_id] and lv[p.sub_job_id] <= (p.sub_job_level or 0))) and true or false
end
local function wait_spell(name, wg, max_s)
    local t0 = os.clock()
    while os.clock() - t0 < max_s do
        if P.warp_gen ~= wg then return false end
        if spell_ready(name) then return true end
        coroutine.sleep(1)
    end
    return spell_ready(name)
end
local function have_item_any(name)
    local it = aa_item_named(name)   -- v4.61
    if not it then return false end
    for _, bag in ipairs(WARP_BAGS) do
        local items = windower.ffxi.get_items(bag)
        if type(items) == 'table' then
            for _, e in ipairs(items) do
                if type(e) == 'table' and e.id == it.id then return true end
            end
        end
    end
    return false
end
local function wait_zoned(zone0, wg, max_s)
    local t0 = os.clock()
    while os.clock() - t0 < max_s do
        if P.warp_gen ~= wg or zone_id() ~= zone0 then return true end
        coroutine.sleep(0.5)
    end
    return zone_id() ~= zone0
end

-- v4.53: the item in the right ring slot now (nil = empty / unknown)
local function right_ring_name()
    local eq = windower.ffxi.get_items('equipment')   -- v4.61: equipment only
    if not eq or not eq.right_ring or eq.right_ring == 0 then return nil end
    local it = windower.ffxi.get_items(eq.right_ring_bag or 0, eq.right_ring)
    local r = it and it.id and it.id > 0 and aa_item(it.id)   -- v4.61
    return r and r.en or nil
end

-- v4.53: after the warp (zoned) or a failed ring: old ring back on, unlock ring2
function aa_warp_restore(wait_load)
    if not P.warp_ring_on then return end
    P.warp_ring_on = false
    local old = P.warp_old_ring
    P.warp_old_ring = nil
    coroutine.schedule(function()
        if wait_load then
            -- wait for the new zone to finish loading
            local t0 = os.clock()
            while os.clock() - t0 < 30 do
                local p, eq = me(), windower.ffxi.get_items('equipment')   -- v4.61
                if p and p.name and eq then break end
                coroutine.sleep(1)
            end
            coroutine.sleep(3)
        end
        if old and old ~= opt('warp_ring') then
            send('input /equip ring2 "' .. old .. '"')
            say('WARP: ' .. old .. ' back on the right ring.')
            coroutine.sleep(1)
        end
        send('gs enable ring2')
    end, wait_load and 2 or 0)
end

-- v6.51 (Mark, 12-22: "Risenjima ring failed to go off. Please look at the
-- timing.. it may have tried to equip too soon after zoning"): using a warp
-- ring, the way aa warp / aa nav do it, safely --
--   1. warp_zone_wait (8s) after a zone-in first (gear can't change while the
--      zone loads, so the /equip was lost and the /item then failed);
--   2. gs disable ring2, then /equip -- checked, sent again up to 4 times;
--   3. warp_ring_delay counted from when it is really on;
--   4. /item; not gone in 15s: on again if it came off, its delay, once more.
-- true = zoned, false = it did not go off, nil = cancelled.
-- v8.01 (Mark, 12-28: "when using the warp ring, sometimes it will already be
-- equiped, and the timer is ready, can you check that so we don't wait for 11
-- seconds unnecesarily?"): seconds until the right ring can be used -- from
-- when AA put it on, else the ring's own activation / reuse times; nil = unknown
P.ring_on_t = P.ring_on_t or {}
-- v8.24: right after AA loads, when it was put on isn't known: taken as just now
-- (the Warp Ring "already on and ready" at 23:23 failed to activate -- GearSwap
-- had put it back on a moment before the reload)
do
    local rn = right_ring_name()
    if rn and not P.ring_on_t[rn] then P.ring_on_t[rn] = os.clock() end
end
-- v8.08 (Mark, 12-28: "warp ring being ON already doesn't mean its ready. GearSwap
-- puts it on after a fight"): every ring put on the right ring -- by GearSwap, by
-- hand or by AA -- starts its equip delay; the server's equip update (0x050) for
-- the right ring slot (14) is timed, so "already on" waits what is left of it
windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x050 then return end
    local ok, pk = pcall(packets.parse, 'incoming', data)
    if not (ok and pk) or pk['Equipment Slot'] ~= 14 or (pk['Inventory Index'] or 0) == 0 then return end
    local it = windower.ffxi.get_items(pk['Inventory Bag'] or 0, pk['Inventory Index'])
    local r = it and it.id and it.id > 0 and aa_item(it.id)
    if r and r.en then P.ring_on_t[r.en] = os.clock() end
end)
function P.ring_left(ring)
    local t = P.ring_on_t[ring]
    local delay = tonumber(opt('warp_ring_delay')) or 11
    local left = t and math.max(0, delay - (os.clock() - t)) or nil
    local eq = windower.ffxi.get_items('equipment')
    if eq and eq.right_ring and eq.right_ring ~= 0 then
        local it = windower.ffxi.get_items(eq.right_ring_bag or 0, eq.right_ring)
        local okx, ext = pcall(require, 'extdata')
        if it and okx and ext then
            local ok, info = pcall(ext.decode, it)
            if ok and type(info) == 'table' and tonumber(info.activation_time) then
                local now = os.time()
                local l2 = math.max(0, tonumber(info.activation_time) - now, (tonumber(info.next_use_time) or 0) - now)
                if l2 <= delay + 2 then left = left and math.max(left, l2) or l2 end
            end
        end
    end
    return left
end
function P.ring_go(ring, wg, zone0, tag)
    local zoned_at = (P.zone_quiet or -100) - 15
    local settle = tonumber(opt('warp_zone_wait')) or 8
    if os.clock() - zoned_at < settle then
        say(string.format('%s: just zoned -- %s in %ds.', tag, ring, math.ceil(settle - (os.clock() - zoned_at))))
    end
    while os.clock() - zoned_at < settle do
        coroutine.sleep(0.5)
        if P.warp_gen ~= wg then return nil end
    end
    local function put_on()
        send('gs disable ring2')
        for _ = 1, 4 do
            if right_ring_name() == ring then return true end
            send('input /equip ring2 "' .. ring .. '"')
            local t0 = os.clock()
            while os.clock() - t0 < 2.5 do
                coroutine.sleep(0.5)
                if P.warp_gen ~= wg then return nil end
                if right_ring_name() == ring then return true end
            end
        end
        return right_ring_name() == ring
    end
    local function ring_delay(secs)
        local t_end = os.clock() + (secs or opt('warp_ring_delay'))
        while os.clock() < t_end do
            coroutine.sleep(0.5)
            if P.warp_gen ~= wg then return false end
        end
        return true
    end
    -- v9.56: on its reuse by AA's own note of its last use: not tried (02:19 / 02:20: "already on and
    -- ready" with 5 min still to go)
    local cdl = aa_ring_cd_left and aa_ring_cd_left(ring)
    if cdl and cdl > 15 then
        say(string.format('%s: %s is on its reuse timer (%dm %02ds left) -- not using it.', tag, ring, math.floor(cdl / 60), cdl % 60))
        return false
    end
    local was_on = right_ring_name() == ring   -- v8.01
    local on = put_on()
    if on == nil then return nil end
    if not on then say(tag .. ': ' .. ring .. ' would not go on the right ring.'); return false end
    local wait = opt('warp_ring_delay')
    if was_on then
        local left = P.ring_left(ring)
        if left then wait = math.ceil(left) end
    else
        P.ring_on_t[ring] = os.clock()
    end
    if wait <= 0 then
        say(string.format('%s: %s is already on and ready -- using it now.', tag, ring))
    else
        say(string.format('%s: %s on the right ring (was %s) -- using it in %ds.', tag, ring, tostring(P.warp_old_ring or 'empty'), wait))
    end
    if wait > 0 and not ring_delay(wait) then return nil end
    for try = 1, 2 do
        send('input /item "' .. ring .. '" <me>')
        -- v9.74: 25 (was 15): the zone changes 16-18 s after /item, so "did not go off" came nearly every time
        if wait_zoned(zone0, wg, 25) then
            if aa_ring_used then pcall(aa_ring_used, ring) end   -- v9.56: its reuse starts now
            return P.warp_gen == wg or nil
        end
        if P.warp_gen ~= wg then return nil end
        if try == 2 then break end
        say(tag .. ': ' .. ring .. ' did not go off -- trying once more.')
        if right_ring_name() ~= ring then
            local on2 = put_on()
            if not on2 then return on2 == nil and nil or false end
            if not ring_delay() then return nil end
        elseif wait < (tonumber(opt('warp_ring_delay')) or 11) then   -- v8.01: the short wait was wrong: the whole delay
            if not ring_delay() then return nil end
        else
            coroutine.sleep(2)
        end
    end
    return false
end

local function warp_ring(ctx, wg, zone0)
    local ring = opt('warp_ring')
    if not have_item_any(ring) then
        return reply(ctx, my_name() .. ': no ' .. ring .. ' -- not warping.')
    end
    P.warp_old_ring = right_ring_name()
    P.warp_ring_on = true
    local r = P.ring_go(ring, wg, zone0, 'WARP')   -- v6.51
    if r == false then
        aa_warp_restore(false)
        reply(ctx, my_name() .. ': ' .. ring .. ' did not go off (still on its reuse timer?).')
    end
end

-- v5.06: aa nav uses a warp ring (Warp Ring, Dim. Rings, Tavnazian Ring) the
-- aa warp way: on the RIGHT ring (ring2), gs disable ring2, warp_ring_delay,
-- /item; the old ring goes back after the zone (aa_warp_restore). note(text)
-- is told when the ring does not go off. Returns false, why when it can't start.
function aa_nav_ring(ring, note)
    if P.warp_ring_on or P.warping then return false, 'a warp ring is already being used.' end
    if not have_item_any(ring) then return false, 'no ' .. ring .. '.' end
    P.warp_gen = P.warp_gen + 1
    local wg, zone0 = P.warp_gen, zone_id()
    P.warp_old_ring = right_ring_name()
    P.warp_ring_on = true
    coroutine.schedule(function()
        local r = P.ring_go(ring, wg, zone0, 'NAV')   -- v6.51
        if r == false then
            aa_warp_restore(false)
            if note then note(ring .. ' did not go off (still on its reuse timer?).') end
        end
    end, 0)
    return true
end

local function warp_self_spell(wg, zone0)
    for _, sp in ipairs({'Warp', 'Warp II'}) do
        if spell_usable(sp) and wait_spell(sp, wg, 60) then
            send('input /ma "' .. sp .. '" <me>')
            if wait_zoned(zone0, wg, 15) then return true end
        end
    end
    return false
end

local function warp_party(ctx, wg, zone0)
    for _, m in ipairs(members()) do
        if P.warp_gen ~= wg then return end
        if not m.trust and m.name ~= my_name() and m.zone == zone0 then
            local d = dist_to_name(m.name)
            if not d or d > 20 then
                reply(ctx, my_name() .. ': ' .. m.name .. ' is out of Warp II range -- use your ring.')
            else
                local done = false
                for _ = 1, 2 do
                    if not wait_spell('Warp II', wg, 90) then break end
                    send('input /ma "Warp II" ' .. m.name)
                    local t0 = os.clock()
                    while os.clock() - t0 < 15 do
                        coroutine.sleep(0.5)
                        if P.warp_gen ~= wg then return end
                        local mm = member(m.name)
                        if not mm or mm.zone ~= zone0 then done = true; break end
                    end
                    if done then break end
                end
                say('WARP: ' .. m.name .. (done and ' warped.' or ' was NOT warped.'))
            end
        end
    end
    if P.warp_gen ~= wg then return end
    if not warp_self_spell(wg, zone0) and P.warp_gen == wg then
        say('WARP: could not warp myself by spell -- using the ring.')
        warp_ring(ctx, wg, zone0)
    end
end

local function cmd_warp(ctx)
    if P.warping then return end
    local p = me()
    if not p then return end
    if p.status ~= 0 and p.status ~= 85 and p.status ~= 5 then
        return reply(ctx, my_name() .. ' is ' .. (p.status == 1 and 'fighting' or 'busy') .. ' -- not warping.')
    end
    P.warping = true
    P.warp_mages = {}
    P.warp_gen = P.warp_gen + 1
    AA_NAV_EXPECT_HOME = os.clock()   -- v5.06: aa nav learns where Warp takes you
    local wg, zone0 = P.warp_gen, zone_id()
    P.follow, P.follow_fight, P.stack = nil, false, nil
    run_stop()
    if aa_running() then stop_fight_only() end
    if p.status == 85 or p.status == 5 then send('input /dismount'); coroutine.sleep(1.5) end
    if ctx.src ~= 'party' or not has_players() then
        -- just me: my own Warp spell, else my ring
        if not ((spell_usable('Warp') or spell_usable('Warp II')) and warp_self_spell(wg, zone0)) and P.warp_gen == wg then
            warp_ring(ctx, wg, zone0)
        end
        if P.warp_gen == wg then P.warping = false end
        return
    end
    if spell_usable('Warp II') then
        P.warp_mages[my_name()] = true
        party_say('[AA] ' .. my_name() .. ': I can Warp II.')   -- v4.68
    end
    coroutine.sleep(opt('warp_claim_wait'))
    if P.warp_gen ~= wg then return end
    local names = {}
    for n in pairs(P.warp_mages) do
        if n == my_name() or member(n) then names[#names + 1] = n end
    end
    table.sort(names)
    local warper = names[1]
    if warper == my_name() then
        say('WARP: I have Warp II -- warping the party, then myself.')
        warp_party(ctx, wg, zone0)
    elseif warper then
        say('WARP: waiting for ' .. warper .. "'s Warp II.")
        if not wait_zoned(zone0, wg, opt('warp_wait')) and P.warp_gen == wg then
            say('WARP: no Warp II from ' .. warper .. ' -- using the ring.')
            warp_ring(ctx, wg, zone0)
        end
    else
        warp_ring(ctx, wg, zone0)
    end
    if P.warp_gen == wg then P.warping = false end
end

-- ---------------------------------------------------------------------------
-- AA-to-AA messages ("aa~<verb> <n> ...")
-- ---------------------------------------------------------------------------
local function handle_proto(sender, text)
    local verb, n, rest = text:match('^[Aa][Aa]~(%a+)%s+(%d+)%s*(.*)$')
    if not verb then return end
    verb = verb:lower()
    if verb == 'r' then
        P.replies[n] = rest
        return
    end
    coroutine.schedule(function()
        if verb == 'pos' then   -- v7.33: where am I (aa nav <friend> / aa where <friend>)
            local m1 = windower.ffxi.get_mob_by_target('me')
            if not (m1 and m1.x) then return end
            coroutine.sleep(0.5)
            local m2 = windower.ffxi.get_mob_by_target('me') or m1
            local mv = ((m2.x - m1.x) ^ 2 + (m2.y - m1.y) ^ 2 > 0.09) and 1 or 0
            tell(sender, string.format('aa~r %s z%d x%.1f y%.1f h%.1f v%d', n, zone_id(), m2.x, m2.y, m2.z or 0, mv))
            return
        end
        if verb == 'q' then
            local pstate = has_players() and 2 or (trust_count() > 0 and 1 or 0)
            local _al = alliance_state()   -- v5.76: " a1" = in an alliance (older AAs ignore it)
            tell(sender, string.format('aa~r %s z%d p%d e%d l%d a%d', n, zone_id(), pstate,
                (engaged() or party_fighting()) and 1 or 0, i_lead() and 1 or 0, _al.on and 1 or 0))
        elseif verb == 'd' then
            -- getting ready for an invite: drop the Trust-only party, unless fighting
            local requester = (rest ~= '' and rest) or sender
            if engaged() or party_fighting() then
                if requester ~= sender then
                    tell(requester, '[AA] ' .. my_name() .. " is fighting -- can't join right now.")
                end
                tell(sender, 'aa~r ' .. n .. ' no fighting')
                return
            end
            if has_players() then tell(sender, 'aa~r ' .. n .. ' no players'); return end
            P.follow_fight = false
            if aa_running() then stop_fight_only(); coroutine.sleep(1) end
            local g = P.gen
            drop_trusts(g)
            tell(sender, 'aa~r ' .. n .. ((trust_count() == 0) and ' ok' or ' no trusts'))
        elseif verb == 'lead' then
            -- we were just made leader by an invite: Trusts now (no wait), then fight
            tell(sender, 'aa~r ' .. n .. ' ok')
            local fight = rest:lower():find('f1') ~= nil
            local t0 = os.clock()
            while not i_lead() and os.clock() - t0 < 10 do coroutine.sleep(1) end
            if not i_lead() then say('asked to lead, but I am not the leader.'); return end
            P.last_join = nil  -- v4.46: a new leader isn't held by the join window
            say('I am the new leader' .. (fight and ' -- calling Trusts, then fighting.' or ' -- calling Trusts.'))
            if not aa_running() and not P.busy then
                P.gen = P.gen + 1
                local g = P.gen
                P.busy, P.step = 'new leader', 'calling Trusts'
                call_all_trusts(g)
                if alive(g) then P.busy, P.step = nil, 'idle' end
            end
            if fight then party_command('aa fight') end
        end
    end, 0)
end

-- ---------------------------------------------------------------------------
-- commands ("aa <command> ...")
-- ---------------------------------------------------------------------------
local PASS_THROUGH = {pull = true, assist = true, ws = true, move = true, ds = true, gsc = true, quiet = true}  -- v4.70: gsc, v5.95: quiet

-- v4.69: pass-through commands answer the sender. ws / move / ds run here
-- right away (aa_addon_command in autoattack.lua) and the [AutoAttack] lines
-- they print go back to the sender; pull / assist say which mode we're in.
-- A /p line from this character isn't answered here (its own log shows it).
local function pass_through(ctx, c, w)
    local quiet = ctx.src == 'party' and ctx.self
    local args = {}
    for i = 2, #w do args[#args + 1] = w[i] end
    local function answer(lines)
        if quiet then return end
        local max, n = 5, 0
        for _, l in ipairs(lines) do
            n = n + 1
            if n > max then
                reply(ctx, my_name() .. ': (+' .. (#lines - max) .. ' more lines -- see my chat log)')
                break
            end
            if n > 1 and ctx.src == 'tell' then coroutine.sleep(1) end   -- party lines are spaced by party_say
            if #l > 110 then l = l:sub(1, 107) .. '...' end
            reply(ctx, my_name() .. ': ' .. l)
        end
    end
    if c == 'pull' or c == 'assist' then
        leave_fight_mode('aa ' .. c .. ' from ' .. tostring(ctx.sender))   -- v4.75
        local MODE = c:upper()
        if aa_running() then
            local was = tostring(aa_get_mode and aa_get_mode() or '?'):upper()
            aa_set_mode(c)
            -- v5.98: already running -- "aa pull [home]" sets the home spot here, "aa pull roam" leaves none
            if c == 'pull' and aa_set_anchor and not (aa_pop_on and aa_pop_on()) then
                local hw = (args[1] or ''):lower()
                if hw == 'home' or (hw ~= 'roam' and not (AA_CFG and AA_CFG.party and AA_CFG.party.pull_home == false)) then
                    aa_set_anchor()
                end
            end
            say('switched to ' .. MODE .. ' mode (from ' .. tostring(ctx.sender) .. ').')
            return answer({(was == MODE) and ('already in ' .. MODE .. ' mode.')
                                          or ('switched to ' .. MODE .. ' mode (was ' .. was .. ').')})
        end
        send('aa ' .. table.concat(w, ' '))
        coroutine.sleep(1.5)
        if aa_running() then
            return answer({'started ' .. tostring(aa_get_mode and aa_get_mode() or c):upper() .. ' mode' ..
                ((#args > 0) and (' (' .. table.concat(args, ' ') .. ')') or '') .. '.'})
        end
        return answer({"couldn't start " .. MODE .. ' mode -- see my chat log.'})
    end
    if type(aa_addon_command) ~= 'function' then   -- older autoattack.lua
        send('aa ' .. table.concat(w, ' '))
        return answer({'ran "aa ' .. table.concat(w, ' ') .. '".'})
    end
    -- ws / move / ds: run it now and catch what it prints
    local got, real = {}, windower.add_to_chat
    windower.add_to_chat = function(mode, text, ...)
        got[#got + 1] = tostring(text)
        return real(mode, text, ...)
    end
    local ok, err = pcall(aa_addon_command, c, unpack(args))
    windower.add_to_chat = real
    local lines = {}
    for _, t in ipairs(got) do
        if not (t:find('^%[DEBUG') or t:find('^%[CMD%]')) then
            t = t:gsub('^%[AutoAttack%]%s*', ''):gsub('^%[AA%]%s*', ''):gsub('//aa ', 'aa '):gsub('^%s+', '')
            if t ~= '' then lines[#lines + 1] = t end
        end
    end
    if not ok then
        dbg('pass-through "' .. c .. '" error: ' .. tostring(err))
        lines = {'"aa ' .. table.concat(w, ' ') .. '" failed -- see my chat log.'}
        windower.add_to_chat(167, '[AA] "aa ' .. table.concat(w, ' ') .. '" failed: ' .. tostring(err))
    elseif #lines == 0 then
        lines = {'done: aa ' .. table.concat(w, ' ') .. '.'}
    end
    answer(lines)
end

-- ---------------------------------------------------------------------------
-- v4.60: aa reload [all] -- reloads AutoAttack (//lua r autoattack).
--   /tell aa reload   -> that character      /p aa reload -> every AA in the party
--   aa reload all     -> says "/p aa reload" (whole party, this one too)
-- A reload wipes the Lua state, so who asked (and how) is saved to
-- data/reload_notify.txt first; the reloaded AA reads it and answers with
-- its version in the same channel. AutoAttack is stopped by the reload.
-- ---------------------------------------------------------------------------
local RELOAD_FILE = windower.addon_path .. 'data/reload_notify.txt'
local function addon_folder()
    return windower.addon_path:match('([^/\\]+)[/\\]*$') or 'autoattack'
end
-- Save who asked (and the version before an update) for the reloaded AA,
-- stop everything, then //lua r autoattack.
-- v4.82: what was running, so the reloaded AA carries on (aa update mid-fight)
local RESUME_FILE = windower.addon_path .. 'data/resume_state.txt'
local function save_resume()
    os.remove(RESUME_FILE)
    if not (aa_running and aa_running()) then return end
    local f = io.open(RESUME_FILE, 'w')
    if not f then return end
    local A = AA_ANCHOR
    f:write(table.concat({
        tostring(os.time()), tostring(aa_get_mode and aa_get_mode() or ''), tostring(zone_id()),
        (P.follow_fight and P.follow) or '',
        A and string.format('%.3f', A.x) or '', A and string.format('%.3f', A.y) or '',
    }, '\t'), '\n')
    f:close()
end
-- after the reload: same zone, within 2 minutes -> fight spot, aa fight
-- following and the mode (pull / assist) come back
RESUME_MAX_AGE = 120
local function resume_after_reload()
    local f = io.open(RESUME_FILE, 'r')
    if not f then return end
    local line = f:read('*l') or ''
    f:close()
    os.remove(RESUME_FILE)
    local t, mode, z, lead, ax, ay = line:match('^(%d+)\t(%a*)\t(%d+)\t([^\t]*)\t([^\t]*)\t([^\t]*)')
    t, z = tonumber(t), tonumber(z)
    if not t or os.time() - t > RESUME_MAX_AGE or (mode ~= 'pull' and mode ~= 'assist') then return end
    if z ~= zone_id() then say('RESUME: zoned since the reload -- not resuming.'); return end
    if tonumber(ax) and tonumber(ay) then AA_ANCHOR = {x = tonumber(ax), y = tonumber(ay), zone = z} end
    if lead ~= '' then P.follow, P.follow_fight = lead, true end
    P.fight_at = os.clock()   -- the "aa <mode>" below keeps fight mode (leave_fight_mode)
    say('RESUME: carrying on in ' .. mode:upper() .. ' mode after the reload' ..
        (AA_ANCHOR and ', fight spot kept' or '') .. (lead ~= '' and (', fight-following ' .. lead) or '') .. '.')
    send('aa ' .. mode)
end

local function reload_now(ctx, from_ver)
    save_resume()   -- v4.82
    local f = io.open(RELOAD_FILE, 'w')
    if f then
        f:write(ctx.src, '\t', ctx.sender or '', '\t', tostring(os.time()), '\t', from_ver or '', '\n')
        f:close()
    end
    P.gen = P.gen + 1
    P.busy, P.step, P.stack = nil, 'idle', nil
    P.follow, P.follow_fight = nil, false
    run_stop()
    coroutine.schedule(function() windower.send_command('lua r ' .. addon_folder()) end, 1.5)
end
local function cmd_reload(ctx, w)
    -- in party chat everyone already reloads: "all" there means the same thing
    if w[2] == 'all' and ctx.src ~= 'party' and has_players() then
        if ctx.src == 'tell' then reply(ctx, my_name() .. ': reloading the whole party.') end
        return party_command('aa reload')
    end
    if ctx.src ~= 'party' then reply(ctx, my_name() .. ': reloading AutoAttack v' .. tostring(_addon.version) .. '...') end
    say('reloading AutoAttack (from ' .. tostring(ctx.sender) .. ').')
    reload_now(ctx)
end

-- ---------------------------------------------------------------------------
-- v4.62: aa update [all|force] -- download the newest release from GitHub,
-- tell the sender it's downloaded, reload, then tell the sender the new
-- version (from the reloaded AA).
--   /tell aa update -> that character   /p aa update -> every AA in the party
--   aa update all   -> says "/p aa update" (whole party, this one too)
--   aa update force -> also re-installs the same version / allows a downgrade
-- The download address is fixed here (or party.update_url in aa_config.lua)
-- -- never taken from the chat message. Only the files below can be
-- replaced; aa_config.lua, data/ and logs are never touched. Every file is
-- checked (size from manifest.txt, .lua files must load, autoattack.lua must
-- carry the manifest's version) before anything is written; the old files go
-- to backups/ first and are put back if a write fails. Refused while fighting.
-- ---------------------------------------------------------------------------
local UPDATE_URL   = 'https://raw.githubusercontent.com/thrydwolfvalefor/autoattack/main/'
local UPDATE_FILES = {['autoattack.lua'] = true, ['aa_party.lua'] = true,
                      ['aa_config_defaults.lua'] = true, ['README.md'] = true,
                      ['aa_knowledge.lua'] = true,   -- v4.90
                      ['aa_routes.lua'] = true,   -- v6.19: recorded routes (aa nav <route>)
                      ['aa_navdata.lua'] = true,   -- v6.36: learned nav / trade data
                      ['nav.lua'] = true, ['nav_maps.lua'] = true, ['nav_zones.lua'] = true,   -- v5.06
                      ['nav_npcs.lua'] = true, ['nav_transports.lua'] = true,   -- v5.11
                      ['aa_shops.lua'] = true,   -- v5.87: aa buy shop list
                      ['nav_mesh.lua'] = true,   -- v7.03: PlayerNav mesh walker ("mesh=")
                      ['aa_nms.lua'] = true,   -- v7.05: NM list for aa nav ("nms=")
                      ['aa_mobs.lua'] = true,   -- v7.23: mob list ("mobs=")
                      ['aa_pops.lua'] = true,   -- v7.41: NM pops / drops ("pops=")
                      ['aa_trails.txt'] = true}   -- v10.07: every PC's walked trails ("trails=")
local function ver_cmp(a, b)
    local pa, pb = {}, {}
    for n in tostring(a):gmatch('%d+') do pa[#pa + 1] = tonumber(n) end
    for n in tostring(b):gmatch('%d+') do pb[#pb + 1] = tonumber(n) end
    for i = 1, math.max(#pa, #pb) do
        local x, y = pa[i] or 0, pb[i] or 0
        if x ~= y then return x < y and -1 or 1 end
    end
    return 0
end
local function http_get(url, extra)
    local ok_https, https = pcall(require, 'ssl.https')
    if not ok_https then return nil, 'Windower is missing ssl.https (LuaSec)' end
    local ltn12 = require('ltn12')
    https.TIMEOUT = 15
    local out = {}
    local hdr = {['User-Agent'] = 'AutoAttack/' .. tostring(_addon.version), ['Cache-Control'] = 'no-cache'}
    for k, v in pairs(extra or {}) do hdr[k] = v end
    local ok, r, code, rh = pcall(https.request, {url = url, sink = ltn12.sink.table(out), headers = hdr})
    if not ok then return nil, tostring(r) end
    if not r then return nil, tostring(code) end
    if code ~= 200 then return nil, 'HTTP ' .. tostring(code) end
    local body = table.concat(out)
    -- v9.31: GitHub says how long the file is: a download that was cut off is caught here
    local len = type(rh) == 'table' and not rh['content-encoding'] and tonumber(rh['content-length'])
    if len and len ~= #body then return nil, 'the download was cut off (' .. #body .. ' of ' .. len .. ' bytes)' end
    return body
end
-- v7.46: nav_mesh.lua downloads zone meshes / its reader from the same place
aa_http_get = http_get
aa_update_url = function()
    local b = opt('update_url') or UPDATE_URL
    if b:sub(-1) ~= '/' then b = b .. '/' end
    return b
end
-- v4.79: raw.githubusercontent.com keeps .../main/ files for 5 minutes
-- (cache-control max-age=300; a ?query doesn't get past it), so right after a
-- release "aa version" said the old version was newest (Mark, 11-18 21:46).
-- For the default address, ask the GitHub API for the newest commit on main
-- and read the files from that commit (never stale). Falls back to main/.
local function update_base()
    local base = opt('update_url') or UPDATE_URL
    if base:sub(-1) ~= '/' then base = base .. '/' end
    local owner, repo, branch = base:match('^https://raw%.githubusercontent%.com/([^/]+)/([^/]+)/([^/]+)/$')
    if not owner then return base end
    local sha = http_get('https://api.github.com/repos/' .. owner .. '/' .. repo .. '/commits/' .. branch,
                         {Accept = 'application/vnd.github.sha'})
    sha = sha and sha:match('^%s*(%x+)%s*$')
    if sha and #sha >= 7 then
        return 'https://raw.githubusercontent.com/' .. owner .. '/' .. repo .. '/' .. sha .. '/'
    end
    dbg('UPDATE: GitHub API gave no commit -- reading ' .. branch .. '/ (may be up to 5 min old).')
    return base
end

-- v4.93: older versions on GitHub. Every release is also published as a
-- branch named vX.YY (tags / GitHub releases named vX.YY count too), so
-- "aa update previous" or "aa update 4.88" can go back to one when the
-- newest has a problem (Mark, 2026-11-21). One API call each for branches
-- and tags; files are read from raw.githubusercontent.com/<owner>/<repo>/vX.YY/.
AA_UPD_MIN = '4.69'   -- oldest release kept on GitHub (v4.83 / v4.84 are left out: they crash)
function aa_upd_repo()
    local base = opt('update_url') or UPDATE_URL
    if base:sub(-1) ~= '/' then base = base .. '/' end
    return base:match('^https://raw%.githubusercontent%.com/([^/]+)/([^/]+)/')
end
-- list of versions, newest first, and version -> ref name
function aa_upd_versions()
    local o, r = aa_upd_repo()
    if not o then return nil, 'update_url is not a GitHub address -- no older versions to pick from.' end
    local list, refs = {}, {}
    for _, kind in ipairs({'branches', 'tags'}) do
        local body = http_get('https://api.github.com/repos/' .. o .. '/' .. r .. '/' .. kind .. '?per_page=100',
                              {Accept = 'application/vnd.github+json'})
        for ref in (body or ''):gmatch('"name"%s*:%s*"(v?%d+%.%d+[%.%d]*)"') do
            local v = ref:gsub('^v', '')
            if not refs[v] and ver_cmp(v, AA_UPD_MIN) >= 0 then refs[v] = ref; list[#list + 1] = v end
        end
    end
    if #list == 0 then return nil, 'found no versions on GitHub (or GitHub did not answer).' end
    table.sort(list, function(a, b) return ver_cmp(a, b) > 0 end)
    return list, refs
end
-- "previous" / "prev" / "back" / "4.88" / "v4.88" -> version, ref   (or nil, why)
function aa_upd_resolve(sel)
    local list, refs = aa_upd_versions()
    if not list then return nil, refs end
    local have = tostring(_addon.version)
    if sel == 'previous' or sel == 'prev' or sel == 'back' then
        for _, v in ipairs(list) do
            if ver_cmp(v, have) < 0 then return v, refs[v] end
        end
        return nil, 'no version older than v' .. have .. ' on GitHub.'
    end
    local want = tostring(sel):gsub('^v', '')
    if refs[want] then return want, refs[want] end
    local near = {}
    for i = 1, math.min(#list, 8) do near[#near + 1] = list[i] end
    return nil, 'v' .. want .. ' is not on GitHub. Newest: ' .. table.concat(near, ', ') .. ' ("aa update list").'
end

-- v9.31 (Mark, 12-30: "see the error when updating... FIX": "aa_knowledge.lua is
-- 161299 bytes, expected 161300"): manifest.txt had wrong sizes in v9.20-v9.28 and
-- v9.30, and every PC refused those releases. A release file and what went wrong:
-- the size still has to match on .../main/ (GitHub may serve an old copy there for
-- 5 minutes); then the file is read from the release's own branch. An address that
-- can't be stale (one commit, or a vX.YY branch) is right even when the manifest's
-- size isn't: http_get has checked that all of it arrived, and it must compile.
function aa_release_file(base, name, size, ver)
    local body, e = http_get(base .. name)
    if not body then return nil, name .. ': ' .. tostring(e) end
    if size and #body ~= size then
        local ref = base:match('^https://raw%.githubusercontent%.com/[^/]+/[^/]+/([^/]+)/$')
        local pinned = ref and (ref:match('^%x+$') and #ref >= 7 or ref:match('^v?%d+%.%d'))
        if not pinned then
            local o, r = aa_upd_repo()
            local b2 = o and ver and http_get('https://raw.githubusercontent.com/' .. o .. '/' .. r .. '/v' .. ver .. '/' .. name)
            if not b2 then
                return nil, name .. ' is ' .. #body .. ' bytes, expected ' .. size .. ' (GitHub may still be serving the old copy -- try again in a few minutes).'
            end
            body = b2
        end
        if #body ~= size then dbg('UPDATE: ' .. name .. ' is ' .. #body .. ' bytes, the manifest says ' .. size .. ' -- the manifest is wrong, the file is complete.') end
    end
    if name:match('%.lua$') then
        local chunk, perr = (loadstring or load)(body, '=' .. name)
        if not chunk then return nil, name .. ' does not load: ' .. tostring(perr) end
    end
    return body
end

local function do_update(ctx, force, ref)
    local me_n = my_name()
    local function bad(text) reply(ctx, me_n .. ': update failed -- ' .. text); say('UPDATE failed: ' .. text) end
    local base = update_base()   -- v4.79
    if ref then   -- v4.93: a chosen version (aa update previous / aa update 4.88)
        local o, r = aa_upd_repo()
        base = 'https://raw.githubusercontent.com/' .. o .. '/' .. r .. '/' .. ref .. '/'
    end
    local man, e = http_get(base .. 'manifest.txt')
    if not man then return bad('manifest.txt: ' .. tostring(e)) end
    local ver = man:match('version%s*=%s*([%d%.]+)')
    local files = {}
    for name, size in man:gmatch('file%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v4.90: "extra=" files (aa_knowledge.lua) -- v4.89 and older skip these lines
    for name, size in man:gmatch('extra%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v5.06: "nav=" files (nav.lua, nav_maps.lua, nav_zones.lua) -- v5.05 and older skip these lines
    for name, size in man:gmatch('nav%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v5.87: "shops=" (aa_shops.lua, the aa buy shop list) -- v5.86 and older
    -- skip these lines; v5.87 then fetches it on its own (aa_shops_fetch)
    for name, size in man:gmatch('shops%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v6.19: "routes=" (aa_routes.lua) -- v6.18 and older skip these lines;
    -- v6.19 then fetches it on its own (aa_routes_fetch)
    for name, size in man:gmatch('routes%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v10.07: "trails=" (aa_trails.txt, every PC's walked ground) -- older versions skip it
    for name, size in man:gmatch('trails%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v7.41: "pops=" (aa_pops.lua) -- older versions skip it
    for name, size in man:gmatch('pops%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v7.23: "mobs=" (aa_mobs.lua) -- older versions skip it
    for name, size in man:gmatch('mobs%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v7.05: "nms=" (aa_nms.lua, aa nav <NM name>) -- older versions skip it
    for name, size in man:gmatch('nms%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v7.03: "mesh=" (nav_mesh.lua) -- older versions refuse unknown "nav=" files,
    -- so it has its own key; they skip it and v7.03 fetches it on its own
    for name, size in man:gmatch('mesh%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    -- v6.36: "navdata=" (aa_navdata.lua: learned NPC menus / doors / paths /
    -- Shemo exchanges) -- v6.35 and older skip it; v6.36 fetches it on its own
    for name, size in man:gmatch('navdata%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if not UPDATE_FILES[name] then return bad('manifest lists "' .. name .. '" -- refused.') end
        files[#files + 1] = {name = name, size = tonumber(size)}
    end
    if not ver or #files == 0 then return bad('manifest.txt has no version / files.') end
    local have = tostring(_addon.version)
    local c = ver_cmp(ver, have)
    -- v6.70 (Mark, 12-22: "I need all navs, stores, inventories, buys, etc. to
    -- be shipped with each version"): same version -- the shipped data files
    -- (routes, shops, nav data, knowledge, nav files) are still checked
    -- against GitHub, and any that are missing or differ are downloaded.
    local repair = false
    if c == 0 and not force then
        local DATA = {['aa_routes.lua'] = true, ['aa_shops.lua'] = true, ['aa_navdata.lua'] = true,
                      ['aa_knowledge.lua'] = true, ['nav.lua'] = true, ['nav_maps.lua'] = true,
                      ['nav_zones.lua'] = true, ['nav_npcs.lua'] = true, ['nav_transports.lua'] = true,
                      ['aa_trails.txt'] = true}   -- v10.07
        local fix = {}
        for _, f in ipairs(files) do
            if DATA[f.name] then
                local fh = io.open(windower.addon_path .. f.name, 'rb')
                local sz = fh and fh:seek('end') or -1
                if fh then fh:close() end
                if sz ~= f.size then fix[#fix + 1] = f end
            end
        end
        if #fix == 0 then
            reply(ctx, me_n .. ': already on v' .. have .. ' (shipped routes / shops / nav data match GitHub) -- checking the walk meshes now.')
            -- v7.70: the meshes are checked too, right away (no reload here)
            if aa_mesh_validate then coroutine.schedule(function() aa_mesh_validate(function(t) reply(ctx, me_n .. ': ' .. t) end) end, 1) end
            return
        end
        local names = {}
        for _, f in ipairs(fix) do names[#names + 1] = f.name end
        reply(ctx, me_n .. ': on v' .. have .. ' -- getting the shipped ' .. table.concat(names, ', ') .. ' (missing or not the release copy).')
        files, repair = fix, true
    end
    if c < 0 and not force and not ref then   -- v4.93: a chosen version may be older
        return reply(ctx, me_n .. ': GitHub has v' .. ver .. ', older than v' .. have .. ' -- not downgrading ("aa update force" does it).')
    end
    if not repair then say('UPDATE: downloading v' .. ver .. ' (have v' .. have .. ', ' .. #files .. ' files).') end
    local got = {}
    for _, f in ipairs(files) do
        local body, e2 = aa_release_file(base, f.name, f.size, ver)   -- v9.31
        if not body then return bad(e2) end
        if f.name == 'autoattack.lua' and not body:find("_addon%.version%s*=%s*'" .. ver:gsub('%.', '%%.') .. "'") then
            return bad('autoattack.lua is not v' .. ver .. ' (GitHub may still be serving the old copy -- try again in a few minutes).')
        end
        local same = false
        if repair then   -- v9.31: the same file already (only the manifest's size is off): leave it
            local fh = io.open(windower.addon_path .. f.name, 'rb')
            if fh then same = fh:read('*a') == body; fh:close() end
        end
        if not same then got[#got + 1] = {name = f.name, data = body} end
        -- v4.64: no coroutine.sleep here -- do_update runs inside pcall, and
        -- Lua 5.1 can't yield inside pcall ('attempt to yield across
        -- metamethod/C-call boundary'). Nothing in do_update may yield.
    end
    if #got == 0 then   -- v9.31
        reply(ctx, me_n .. ': already on v' .. have .. ', every shipped file matches GitHub.')
        if aa_mesh_validate then coroutine.schedule(function() aa_mesh_validate(function(t) reply(ctx, me_n .. ': ' .. t) end) end, 1) end
        return
    end
    -- v4.85: no "a fight started" refusal -- the reload resumes the fight (v4.82)
    -- back up the current files, then write the new ones
    local dir = windower.addon_path
    local old = {}
    for _, g in ipairs(got) do
        local fh = io.open(dir .. g.name, 'rb')
        if fh then old[g.name] = fh:read('*a'); fh:close() end
    end
    if windower.dir_exists and windower.create_dir and not windower.dir_exists(dir .. 'backups') then
        windower.create_dir(dir .. 'backups')
    end
    local stamp = os.date('%Y-%m-%d_%H%M')
    for n, data in pairs(old) do
        local stem, ext = n:match('^(.-)(%.[^.]+)$')
        local fh = io.open(dir .. 'backups/' .. stem .. '_v' .. have .. '_pre-update_' .. stamp .. ext, 'wb')
        if fh then fh:write(data); fh:close() end
    end
    for i, g in ipairs(got) do
        local fh = io.open(dir .. g.name, 'wb')
        local okw = fh and fh:write(g.data)
        if fh then fh:close() end
        if not okw then
            for k = 1, i do
                local o = old[got[k].name]
                local r = o and io.open(dir .. got[k].name, 'wb')
                if r then r:write(o); r:close() end
            end
            return bad('could not write ' .. g.name .. ' -- old files put back.')
        end
    end
    -- v7.70: after the reload AA checks every walk mesh file against GitHub and says what it found
    do local fh = io.open(dir .. 'data/mesh_check.flag', 'w'); if fh then fh:write(tostring(os.time())); fh:close() end end
    reply(ctx, me_n .. ': downloaded v' .. ver .. ' -- reloading... (then every walk mesh is checked against GitHub and the missing ones downloaded)')   -- v7.69
    say('UPDATE: v' .. have .. ' -> v' .. ver .. ' installed, reloading.')
    reload_now(ctx, have)
end
-- v5.06: nav.lua / nav_maps.lua / nav_zones.lua missing (an update from v5.05
-- or older only fetches "file=" lines): download the "nav=" files of the
-- release on GitHub, check each (size, loads), write them. true when all are there.
function aa_nav_fetch()
    local base = update_base()
    local man, e = http_get(base .. 'manifest.txt')
    if not man then say('NAV: could not read GitHub (' .. tostring(e) .. ').'); return false end
    local dir, n = windower.addon_path, 0
    for name, size in man:gmatch('nav%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if UPDATE_FILES[name] then
            local body, e2 = aa_release_file(base, name, tonumber(size), man:match('version%s*=%s*([%d%.]+)'))   -- v9.31
            if not body then say('NAV: ' .. tostring(e2)); return false end
            local fh = io.open(dir .. name, 'wb')
            if not fh then say('NAV: could not write ' .. name .. '.'); return false end
            fh:write(body); fh:close()
            n = n + 1
        end
    end
    if n == 0 then say('NAV: the release on GitHub has no nav files.'); return false end
    say('NAV: downloaded ' .. n .. ' nav files.')
    return true
end

-- v5.87: aa_shops.lua missing (updated from v5.86 or older, which skips the
-- "shops=" line): get it from the release on GitHub. true when written.
-- v6.19: the same for aa_routes.lua ("routes=" lines)
function aa_routes_fetch() return aa_shops_fetch('routes', 'ROUTES', 'recorded routes') end
function aa_shops_fetch(key, tag, what)
    key, tag, what = key or 'shops', tag or 'SHOPS', what or 'aa buy shop list'
    local base = update_base()
    local man, e = http_get(base .. 'manifest.txt')
    if not man then say(tag .. ': could not read GitHub (' .. tostring(e) .. ').'); return false end
    for name, size in man:gmatch(key .. '%s*=%s*([%w_%.%-]+)%s+(%d+)') do
        if UPDATE_FILES[name] then
            local body, e2 = aa_release_file(base, name, tonumber(size), man:match('version%s*=%s*([%d%.]+)'))   -- v9.31
            if not body then say(tag .. ': ' .. tostring(e2)); return false end
            local fh = io.open(windower.addon_path .. name, 'wb')
            if not fh then say(tag .. ': could not write ' .. name .. '.'); return false end
            fh:write(body); fh:close()
            say(tag .. ': downloaded ' .. name .. ' (' .. what .. ').')
            return true
        end
    end
    return false   -- that release has no shop list yet
end

-- v4.65: aa update check / aa version -- compare with GitHub, install nothing
local function cmd_update_check(ctx)
    local me_n, have = my_name(), tostring(_addon.version)
    local base = update_base()   -- v4.79
    local man, e = http_get(base .. 'manifest.txt')
    if not man then return reply(ctx, me_n .. ': v' .. have .. ' -- could not read GitHub (' .. tostring(e) .. ').') end
    local ver = man:match('version%s*=%s*([%d%.]+)')
    if not ver then return reply(ctx, me_n .. ': v' .. have .. ' -- GitHub manifest has no version.') end
    local c = ver_cmp(ver, have)
    local st = (c == 0) and 'up to date' or (c > 0) and '"aa update" to install' or 'newer than GitHub'
    reply(ctx, string.format('%s: v%s (GitHub: v%s) -- %s', me_n, have, ver, st))
end

-- v4.65: aa rollback [all] -- back to the newest version an aa update backed up
local function cmd_rollback(ctx, w)
    if w[2] == 'all' and ctx.src ~= 'party' and has_players() then
        if ctx.src == 'tell' then reply(ctx, my_name() .. ': rolling back the whole party.') end
        return party_command('aa rollback')
    end
    local me_n, cur = my_name(), tostring(_addon.version)
    if engaged() or party_fighting() then
        return reply(ctx, me_n .. ': fighting -- send "aa rollback" again after the fight.')
    end
    if not (aa_rollback_find and aa_rollback_restore) then
        return reply(ctx, me_n .. ': rollback needs autoattack.lua v4.65 or later.')
    end
    local set = aa_rollback_find(cur)
    if not set then
        return reply(ctx, me_n .. ': no earlier version backed up by "aa update" -- nothing to roll back to.')
    end
    local ok, why = aa_rollback_restore(set)
    if not ok then return reply(ctx, me_n .. ': rollback failed -- ' .. tostring(why)) end
    reply(ctx, me_n .. ': rolled back to v' .. set.ver .. ' -- reloading...')
    say('ROLLBACK: v' .. cur .. ' -> v' .. set.ver .. ' (from ' .. tostring(ctx.sender) .. ').')
    reload_now(ctx, cur)
end

local function cmd_update(ctx, w)
    -- v4.79: typed //aa update (and update check) goes to the whole party, in
    -- any zone -- party chat reaches every member. "aa update me" = only you.
    local mine = w[2] == 'me' or w[3] == 'me'
    if w[2] == 'check' then
        if ctx.src == 'local' and not mine and has_players() then return party_command('aa version') end
        return cmd_update_check(ctx)
    end
    local force = w[2] == 'force' or w[3] == 'force' or w[4] == 'force'
    -- v4.93: aa update list | previous | <version>
    local sel = w[2]
    if sel == 'list' then
        local list, why = aa_upd_versions()
        if not list then return reply(ctx, my_name() .. ': ' .. tostring(why)) end
        local top = {}
        for i = 1, math.min(#list, 15) do top[#top + 1] = list[i] end
        return reply(ctx, my_name() .. ': v' .. tostring(_addon.version) .. ' -- on GitHub: ' .. table.concat(top, ', '))
    end
    local ref
    if sel == 'previous' or sel == 'prev' or sel == 'back' or (sel and sel:match('^v?%d+%.%d+[%.%d]*$')) then
        local ver, r = aa_upd_resolve(sel)
        if not ver then return reply(ctx, my_name() .. ': ' .. tostring(r)) end
        -- typed: the whole party goes to that exact version (not each one's own "previous")
        if not mine and ctx.src == 'local' and has_players() then
            return party_command('aa update ' .. ver .. (force and ' force' or ''))
        end
        ref = r
    elseif not mine and (w[2] == 'all' or ctx.src == 'local') and ctx.src ~= 'party' and has_players() then
        if ctx.src == 'tell' then reply(ctx, my_name() .. ': updating the whole party.') end
        return party_command('aa update' .. (force and ' force' or ''))
    end
    -- v4.82: no "fighting" refusal -- the reloaded AA resumes the fight (save_resume)
    if P.busy then return reply(ctx, my_name() .. ' is busy: ' .. P.busy .. ' -- "aa cancel" first, then "aa update".') end
    if P.updating then return end
    P.updating = true
    local ok, err = pcall(do_update, ctx, force, ref)
    P.updating = false
    if not ok then reply(ctx, my_name() .. ': update failed -- ' .. tostring(err)) end
end

handle_command = function(ctx, text)
    if opt('enabled') == false then return end
    local w, raw = {}, {}
    for word in text:gmatch('%S+') do raw[#raw + 1] = word; w[#w + 1] = word:lower() end
    if w[1] == 'aa' then table.remove(w, 1); table.remove(raw, 1) end
    local c = w[1]
    if not c then return end
    dbg('command from ' .. tostring(ctx.sender) .. ' (' .. ctx.src .. '): ' .. text)

    if c == 'invite' then cmd_invite(ctx, w)
    elseif c == 'raise' then P.cmd_raise(ctx, w)   -- v6.27
    elseif c == 'ko' then   -- v10.10: nav.lua (KO'd: the raise / the home point)
        local what = tostring(w[2] or ''):lower()
        if (what == 'raise' or what == 'home') and aa_ko_command then aa_ko_command(what, function(t) reply(ctx, t) end)
        else reply(ctx, "Use, while KO'd: aa ko raise (take the raise) | aa ko home (back to the home point)") end
    elseif c == 'fight' then do_fight(ctx)
    elseif c == 'stop' then do_stop(ctx)
    elseif c == 'stack' then cmd_stack(ctx, w)
    elseif c == 'where' and w[2] then   -- v7.33: aa where <friend>
        local who = aa_friend_resolve(w[2])
        if not who then return reply(ctx, my_name() .. ': ' .. w[2] .. ' is not on the friend list.') end
        local a = aa_friend_pos(who)
        if not a then return reply(ctx, my_name() .. ': no answer from ' .. who .. '.') end
        local zn = aa_zone_name and aa_zone_name(a.z) or ('zone ' .. a.z)
        return reply(ctx, string.format('%s is in %s at X %.1f  Y %.1f  Z %.1f%s.', who, zn, a.x, a.y, a.h or 0, a.v == 1 and ' (moving)' or ''))
    elseif c == 'follow' then cmd_follow(ctx, w)
    elseif c == 'unfollow' then
        P.follow, P.follow_fight = nil, false; run_stop()
        say('stopped following.')
    elseif c == 'cancel' then
        if P.busy then
            local what = P.busy
            P.gen = P.gen + 1; P.busy, P.step = nil, 'idle'
            P.stack = nil; run_stop()
            reply(ctx, my_name() .. ': cancelled ' .. what .. '.')
        elseif ctx.src ~= 'party' then
            reply(ctx, my_name() .. ': nothing to cancel.')
        end
    elseif c == 'disband' then cmd_disband(ctx, false)
    elseif c == 'leave' then cmd_disband(ctx, true)
    elseif c == 'leader' or c == 'lead' or c == 'sync' then
        -- v5.56: "aa leader <name> sync <name>" / "aa sync <name> leader <name>"
        -- (Mark, 11-24: "aa leader shadow sync shadow" only moved the leader --
        -- the sync words were ignored). Only the leader can set Level Sync, so
        -- the sync goes first, then the leader is passed.
        local use = 'Use: aa leader <name> [sync <name>] / aa sync <name> [leader <name>]'
        if not need_lead(ctx) then return end   -- only the leader parses / answers
        local lead, sync
        local i = 1
        while w[i] do
            local k = w[i]
            if k == 'leader' or k == 'lead' or k == 'sync' then
                local who = resolve(w[i + 1], ctx.sender)
                if not who then return reply(ctx, w[i + 1] and ('"' .. w[i + 1] .. '" after ' .. k .. ' is not on my friend list.') or use) end
                if k == 'sync' then sync = who else lead = who end
                i = i + 2
            else
                return reply(ctx, 'Unknown word "' .. k .. '". ' .. use)
            end
        end
        for _, who in ipairs({lead or false, sync or false}) do
            if who and not member(who) then return reply(ctx, who .. ' is not in the party.') end
        end
        local pass = lead and lead:lower() ~= my_name():lower()
        if lead and not pass and not sync then return reply(ctx, my_name() .. ' is already the party leader.') end
        if sync then
            coroutine.schedule(function()   -- v5.26
                local ok = set_level_sync(ctx, sync)
                if pass then
                    if not ok then reply(ctx, 'Level Sync not set -- still passing leader to ' .. lead .. '.') end
                    coroutine.sleep(1)
                    send('input /pcmd leader ' .. lead)
                end
            end, 0)
        elseif pass then
            send('input /pcmd leader ' .. lead)
        end
    elseif c == 'unsync' then
        if not need_lead(ctx) then return end
        coroutine.schedule(function()   -- v5.27: designee's name, see sync_off_request
            local r = sync_off_request(function(t) coroutine.sleep(t); return true end)
            if r then reply(ctx, 'Level Sync off -- the game ends it in 30s.')
            else reply(ctx, 'The game ignored "Level Sync off" -- remove it from the party menu.') end
        end, 0)
    elseif c == 'trusts' then cmd_trusts(ctx, w)
    elseif c == 'retr' then
        if has_players() and not need_lead(ctx) then return end
        send('input ' .. opt('retr_command'))
    elseif c == 'rest' then cmd_rest(ctx)
    elseif c == 'mount' then
        if engaged() then return reply(ctx, my_name() .. " is fighting -- can't mount.") end
        P.follow_fight = false
        if aa_running() then stop_fight_only(); coroutine.sleep(1) end
        local name = raw[2] and table.concat(raw, ' ', 2) or opt('mount')
        if not name or name == '' then name = 'Raptor' end
        send('input /mount "' .. name .. '"')
    elseif c == 'dismount' then send('input /dismount')
    elseif c == 'sneak' or c == 'invis' or c == 'invisible' then cmd_sneak(ctx, w)
    elseif c == 'warp' or c == '299' then cmd_warp(ctx)
    elseif c == 'nav' then   -- v5.06: nav.lua
        local words = {}
        for i = 2, #raw do words[#words + 1] = raw[i] end
        if aa_nav_command then
            -- v5.15: nav progress from a party line goes to each player's own
            -- chat window, not to party chat (a /tell still answers by tell)
            aa_nav_command(ctx, words, function(t)
                if ctx.src == 'party' then windower.add_to_chat(207, '[AA] ' .. t) else reply(ctx, t) end
            end)
        else
            reply(ctx, my_name() .. ': aa nav is not loaded (nav.lua missing -- "aa update force").')
        end
    elseif c == 'buy' or c == 'stockup' or c == 'topoff' then   -- v5.45: nav.lua (Curio Vendor / Green Thumb Moogles); v9.84: aa stockup
        local words = {}
        for i = (c == 'buy' and 2 or 1), #raw do words[#words + 1] = raw[i] end
        if aa_buy_command then
            aa_buy_command(ctx, words, function(t)
                if ctx.src == 'party' then windower.add_to_chat(207, '[AA] ' .. t) else reply(ctx, t) end
            end)
        else
            reply(ctx, my_name() .. ': aa buy is not loaded (nav.lua missing -- "aa update force").')
        end
    elseif c == 'trade' then   -- v5.49: nav.lua (seals / crests to Shami, Rem's Tales to Monisette)
        local words = {}
        for i = 2, #raw do words[#words + 1] = raw[i] end
        if aa_trade_command then
            aa_trade_command(ctx, words, function(t)
                if ctx.src == 'party' then windower.add_to_chat(207, '[AA] ' .. t) else reply(ctx, t) end
            end)
        else
            reply(ctx, my_name() .. ': aa trade is not loaded (nav.lua missing -- "aa update force").')
        end
    elseif c == 'con' or c == '/con' or c == '//con' then
        -- v6.79 (Mark, 12-23: "/t mythrandiir /con xxxxx, where it will give
        -- the /con command to run on mythrandiirs client. '/p aa con xxxx xxx
        -- xxx' will then run the command 'xxxx xxx xxx' on all the party
        -- players Clients. Notice that the command can be /con or just con"):
        -- runs the rest as a Windower console command on this client. "//lua r
        -- x" = the console command "lua r x"; "/p hi" (one slash) = a game
        -- command ("input /p hi"); anything else as typed. Friends only (the
        -- tell / party filter); in party chat every member runs it, you too.
        local cmd = text:gsub('^%s+', ''):gsub('^[Aa][Aa]%s+', ''):gsub('^/*[Cc][Oo][Nn]', ''):gsub('^%s+', ''):gsub('%s+$', '')
        if cmd:find('^//') then cmd = cmd:sub(3)
        elseif cmd:find('^/') then cmd = 'input ' .. cmd end
        if cmd == '' then
            if ctx.src ~= 'party' then reply(ctx, 'aa con <console command> -- /t <name> aa con <cmd> (or /t <name> /con <cmd>) runs it on their client; /p aa con <cmd> on every party member\'s.') end
            return
        end
        if cmd:lower():find('^%s*aa%s+/?con') then return reply(ctx, my_name() .. ': aa con inside aa con -- refused.') end
        say(string.format('con from %s (%s): %s', tostring(ctx.sender), ctx.src, cmd))
        windower.send_command(cmd)
        if ctx.src == 'tell' then reply(ctx, my_name() .. ': ran "' .. cmd .. '".') end
    elseif c == 'find' then   -- v6.73: nav.lua (aa find <item>: this PC's characters; /t or /p asks another PC)
        local words = {}
        for i = 2, #raw do words[#words + 1] = raw[i] end
        if aa_find_command then
            aa_find_command(ctx, words, function(t) reply(ctx, t) end)
        else
            reply(ctx, my_name() .. ': aa find is not loaded (nav.lua missing -- "aa update force").')
        end
    elseif c == 'drops' then   -- v7.47: aa drops [crawl | stop | raw | <mob>] (nav.lua)
        local words = {}
        for i = 2, #raw do words[#words + 1] = raw[i] end
        if aa_drops_command then
            aa_drops_command(ctx, words, function(t)
                if ctx.src == 'party' then windower.add_to_chat(207, '[AA] ' .. t) else reply(ctx, t) end
            end)
        else reply(ctx, my_name() .. ': aa drops is not loaded (nav.lua missing -- "aa update force").') end
    elseif c == 'getempring' or c == 'empring' then   -- v8.23: a new Emporox's Ring (nav.lua)
        if aa_getempring_command then
            aa_getempring_command(ctx, {}, function(t)
                if ctx.src == 'party' then windower.add_to_chat(207, '[AA] ' .. t) else reply(ctx, t) end
            end)
        else reply(ctx, my_name() .. ': aa getempring is not loaded (nav.lua missing -- "aa update force").') end
    elseif c == 'redproc' or c == 'rp' then   -- v7.42: aa redproc [on | off | now] (nav.lua)
        local words = {}
        for i = 2, #raw do words[#words + 1] = raw[i] end
        if aa_redproc_command then
            aa_redproc_command(ctx, words, function(t)
                if ctx.src == 'party' then windower.add_to_chat(207, '[AA] ' .. t) else reply(ctx, t) end
            end)
        else reply(ctx, my_name() .. ': aa redproc is not loaded (nav.lua missing -- "aa update force").') end
    elseif c == 'pops' then   -- v7.41: aa pops <item | key item | NM> (nav.lua)
        local words = {}
        for i = 2, #raw do words[#words + 1] = raw[i] end
        if aa_pops_command then
            aa_pops_command(ctx, words, function(t)
                if ctx.src == 'party' then windower.add_to_chat(207, '[AA] ' .. t) else reply(ctx, t) end
            end)
        else reply(ctx, my_name() .. ': aa pops is not loaded (nav.lua missing -- "aa update force").') end
    elseif c == 'farm' then   -- v6.44: nav.lua (aa farm beads: Domain Invasion dragons)
        local words = {}
        for i = 2, #raw do words[#words + 1] = raw[i] end
        -- v10.08 (Mark, 01-01 15:19: "auto raising is always preferred unless we're manually playing ... I don't
        -- have to specify in the command to use raise"): a farm always takes a raise. A last word "noraise"
        -- turns that off for that farm; "raise" (v9.85) still works and changes nothing. AA_FARM_RAISE: false = off
        do
            local w1, last = (words[1] or ''):lower(), (words[#words] or ''):lower()
            if last == 'raise' or last == 'noraise' then
                table.remove(words, #words)
                AA_FARM_RAISE = last == 'raise'
            elseif w1 ~= 'spot' and w1 ~= 'status' and w1 ~= 'list' and w1 ~= 'hist' and w1 ~= 'help' and w1 ~= '' then
                AA_FARM_RAISE = true
            end
        end
        if aa_farm_command then
            aa_farm_command(ctx, words, function(t)
                if ctx.src == 'party' then windower.add_to_chat(207, '[AA] ' .. t) else reply(ctx, t) end
            end)
        else
            reply(ctx, my_name() .. ': aa farm is not loaded (nav.lua missing -- "aa update force").')
        end
    elseif c == 'pop' then cmd_pop(ctx, w, raw)   -- v5.66: pop-item NM farm
    elseif c == 'pass' then cmd_pool(ctx, false)
    elseif c == 'lot' then cmd_pool(ctx, true)
    elseif c == 'retrust' then cmd_retrust(ctx)
    elseif c == 'status' then reply(ctx, status_line())
    elseif c == 'ping' then   -- v4.65: name, version, job, mode, memory
        local pl = me()
        local job = pl and ((pl.main_job or '?') .. tostring(pl.main_job_level or '') .. '/' .. (pl.sub_job or '-')) or '?'
        local mode = aa_running() and tostring(aa_get_mode and aa_get_mode() or 'on'):upper() or 'idle'
        reply(ctx, string.format('%s v%s | %s | %s | %.1f MB', my_name(), tostring(_addon.version), job, mode,
            collectgarbage('count') / 1024))
    elseif c == 'mem' or c == 'memory' then   -- v7.05: what AA holds right now
        local before = collectgarbage('count')
        collectgarbage('collect')
        local live = collectgarbage('count')
        local loaded = {}
        for _, k in ipairs({'items', 'spells', 'job_abilities', 'weapon_skills', 'monster_abilities', 'buffs', 'key_items', 'item_descriptions'}) do
            if rawget(res, k) ~= nil then loaded[#loaded + 1] = k end
        end
        reply(ctx, string.format('%s: AA lua %.1f MB in use (%.1f MB before collecting garbage) | game data loaded: %s', my_name(),
            live / 1024, before / 1024, #loaded > 0 and table.concat(loaded, ', ') or 'none'))
    elseif c == 'reload' or c == 'rl' then cmd_reload(ctx, w)   -- v4.60
    elseif c == 'update' then cmd_update(ctx, w)                 -- v4.62
    elseif c == 'version' then                                   -- v4.65
        -- v4.79: typed //aa version asks the whole party ("aa version me" = only you)
        if ctx.src == 'local' and w[2] ~= 'me' and has_players() then party_command('aa version')
        else cmd_update_check(ctx) end
    elseif c == 'rollback' then cmd_rollback(ctx, w)             -- v4.65
    elseif c == 'help' then
        if ctx.src ~= 'party' or not ctx.self then
            for _, line in ipairs(HELP) do reply(ctx, line); coroutine.sleep(1) end
        end
    elseif PASS_THROUGH[c] then
        pass_through(ctx, c, w)   -- v4.69: answers the sender
    elseif ctx.src ~= 'party' then
        reply(ctx, 'Unknown command "' .. c .. '". Send "aa help".')
    end
end

-- ---------------------------------------------------------------------------
-- //aa <party command> typed on this character (called from autoattack.lua)
-- ---------------------------------------------------------------------------
-- ---------------------------------------------------------------------------
-- v5.66: aa pop <farm> -- pop-item NM farming (Mark, 2026-11-28: "farm mobs
-- till I get a drop, and then trade the POP drop to the ??? to spawn the NM,
-- kill the NM, and then start over again"). Farms: aa_config.lua pop_farm.
-- v5.68: farm spots. v5.69: ONLY the NM while it is up.
-- v5.70 (Mark, 2026-11-28): "when the pop item(s) are found, we need to NOT
-- pull any more mobs ... focus on getting to the QM and then waiting or
-- popping the NM"; "when about to pop ... the target goes to a normal mob";
-- spots as the route "from QM go to spot #1, then #2 ... and then back track
-- 3 > 2 > 1 > QM"; several pop items from several mobs (Koios).
--   Pop item sets: pop_item / farm_mobs / farm_spots, or numbered
--   pop_item1 / farm_mobs1 / farm_spots1, pop_item2 / ... -- every item is
--   traded together. AA farms set 1 until it has its item, then set 2, ...
--   Each set's spots are its own route out from the ??? (spot 0):
--   0 -> 1 -> 2 -> ... and back n -> ... -> 1 -> 0.
--   farm: PULL (whitelist = this set's mobs) from the spot you are at; no
--         farm mob near it for spot_wait s -> next spot (1..n and back).
--   qm:   every pop item in hand -> finish the fight on hand, walk back to the
--         ??? and wait there with AA's loop OFF (no pulls, no targeting);
--         only mobs that attack are fought (AA_POP_GUARD: nothing else can be
--         targeted). ??? up -> trade every item at once.
--   nm:   the NM and nothing else (whitelist + AA_POP_GUARD) until it dies.
-- ---------------------------------------------------------------------------
local POP = {on = false, gen = 0, key = nil, f = nil, phase = 'idle', items = {},
             spot = nil, spots = {}, at = 0, dir = 1, cur = nil, kills = 0, pops = 0, drops = 0, t0 = 0,
             last_kill = nil, nm_at = 0, tries = 0, quiet = 0, lotted = {},
             info_at = 0, fight_times = {}, empty_since = nil, traded_at = nil, last_key = nil}
AA_POP = POP
AA_POP_HOLD = false   -- autoattack.lua full_party_hold(): no NEW pulls while true
function aa_fight_member() return P.follow_fight == true end   -- v5.68: QUIET gate for aa fight members

local POP_TRADE_RANGE = 5.0    -- yalms: close enough to trade to the ???
local POP_SPOT_OFF    = 2.0    -- yalms from the ??? that spot 0 is
local POP_WAIT_NM     = 30     -- s after the trade for the NM to show up (v5.70: Granite Borer takes 12s+)
local POP_MIN_GAP     = 20     -- s after an NM kill before the ??? counts as up again
local POP_NM_MAX      = 1200   -- s an NM fight may last before AA gives up on it

local function pmsg(msg) if info_msg then info_msg('POP: ' .. msg) else windower.add_to_chat(207, '[AA] POP: ' .. msg) end end
local function pdbg(msg) if aa_dbg then aa_dbg('POP: ' .. msg) end end

-- v5.70: AA_POP_GUARD(id) = true -> autoattack.lua's scans and set_target skip
-- this mob (is_cant_target_blocked). NM phase: everything but the NM. Hold /
-- waiting at the ??? / on the way: everything that is not fighting the party.
local pg = {t = 0, ids = nil, idx = nil}
function AA_POP_GUARD(id)
    if not POP.on or not id then return false end
    if POP.phase == 'nm' then return id ~= (POP.nm_live_id or tonumber(POP.f.nm_id)) end
    if not AA_POP_HOLD then return false end
    local m = windower.ffxi.get_mob_by_id(id)
    if not m or not hs_is_hot or not hs_party_sets then return false end
    local now = os.clock()
    if not pg.ids or now - pg.t > 0.5 then
        local p = me()
        if not p or not p.id then return false end
        pg.ids, pg.idx = hs_party_sets(p)
        pg.t = now
    end
    return not hs_is_hot(m, pg.ids, pg.idx)
end

local function pop_farms()
    local t = AA_CFG and AA_CFG.pop_farm
    return type(t) == 'table' and t or {}
end
local function pop_find(word)
    local farms = pop_farms()
    word = (word or ''):lower()
    if word == '' then
        local only, n = nil, 0
        for k in pairs(farms) do only = k; n = n + 1 end
        if n == 1 then return only, farms[only] end
        return nil
    end
    for k, f in pairs(farms) do if tostring(k):lower() == word then return k, f end end
    for k, f in pairs(farms) do
        if type(f) == 'table' and (tostring(k):lower():find(word, 1, true)
           or tostring(f.nm_name or ''):lower():find(word, 1, true)) then return k, f end
    end
    return nil
end

-- the farm's pop item sets: {name, mobs, cfg_spots} -- pop_item / farm_mobs /
-- farm_spots, or pop_item1 / farm_mobs1 / farm_spots1, pop_item2 / ...
local function pop_sets(f)
    local t = {}
    if type(f) ~= 'table' then return t end
    if f.pop_item1 then
        local i = 1
        while f['pop_item' .. i] do
            t[#t + 1] = {name = f['pop_item' .. i], mobs = f['farm_mobs' .. i], cfg_spots = f['farm_spots' .. i]}
            i = i + 1
        end
    elseif f.pop_item then
        t[1] = {name = f.pop_item, mobs = f.farm_mobs, cfg_spots = f.farm_spots}
    end
    return t
end

-- data/popfarm_<name>.lua: where each ??? is, the spots you added, the totals
local function pop_file() return windower.addon_path .. 'data/popfarm_' .. my_name() .. '.lua' end
local function pop_data()
    if POP.data and POP.data_char == my_name() then return POP.data end
    local d = {}
    local f = pop_file()
    if windower.file_exists(f) then
        local chunk = loadfile(f)
        if chunk then
            local ok, t = pcall(chunk)
            if ok and type(t) == 'table' then d = t end
        end
    end
    POP.data, POP.data_char = d, my_name()
    return d
end
local function pop_save()
    local d = pop_data()
    local out = {'-- AutoAttack aa pop: ??? spots, farm spots (//aa pop spot add) and totals (written by AA)',
                 '-- spots = item set 1\'s route out from the ???, spots2 = set 2\'s, ...', 'return {'}
    for k, e in pairs(d) do
        if type(e) == 'table' then
            out[#out + 1] = string.format('    [%q] = {x = %s, y = %s, z = %.3f, zone = %d, pops = %d, kills = %d, drops = %d,',
                tostring(k), e.x and string.format('%.3f', e.x) or 'nil', e.y and string.format('%.3f', e.y) or 'nil',
                e.z or 0, e.zone or 0, e.pops or 0, e.kills or 0, e.drops or 0)
            local keys = {}
            for kk in pairs(e) do if type(kk) == 'string' and kk:match('^spots%d*$') then keys[#keys + 1] = kk end end
            table.sort(keys)
            for _, kk in ipairs(keys) do
                local sp = {}
                for _, s in ipairs(e[kk] or {}) do sp[#sp + 1] = string.format('{x = %.2f, y = %.2f}', s.x, s.y) end
                out[#out + 1] = '        ' .. kk .. ' = {' .. table.concat(sp, ', ') .. '},'
            end
            out[#out + 1] = '    },'
        end
    end
    out[#out + 1] = '}'
    local fh = io.open(pop_file(), 'w')
    if fh then fh:write(table.concat(out, '\n') .. '\n'); fh:close() end
end
local function pop_rec(key)
    local d = pop_data()
    key = key or POP.key
    d[key] = d[key] or {}
    return d[key]
end
local function spots_key(i) return (i or 1) == 1 and 'spots' or ('spots' .. i) end

-- items: how many of item id you carry (inventory + satchel / sack / case)
local POP_BAGS = {0, 5, 6, 7}
local function pop_count(id)
    local n, inv_slot, other = 0, nil, nil
    for _, bag in ipairs(POP_BAGS) do
        local b = windower.ffxi.get_items(bag)
        if type(b) == 'table' and b.enabled ~= false then
            for slot, it in ipairs(b) do
                if type(it) == 'table' and it.id == id and (it.count or 0) > 0 then
                    n = n + it.count
                    if bag == 0 and (it.status or 0) == 0 and not inv_slot then inv_slot = slot end
                    if bag ~= 0 and not other then other = {bag = bag, slot = slot} end
                end
            end
        end
    end
    return n, inv_slot, other
end
local function pop_free_slots()
    local b = windower.ffxi.get_items(0)
    if type(b) ~= 'table' or not b.max then return 99 end
    return (b.max or 0) - (b.count or 0)
end
-- first item set you don't have the item for (nil = you have them all)
local function pop_need()
    for i, s in ipairs(POP.items) do
        if pop_count(s.it.id) < 1 then return i end
    end
    return nil
end
local function pop_have_str()
    local t = {}
    for _, s in ipairs(POP.items) do t[#t + 1] = string.format('%s %d', s.it.en or s.name, pop_count(s.it.id)) end
    return table.concat(t, ', ')
end

local function pop_mob(id)
    local m = id and windower.ffxi.get_mob_by_id(id)
    if type(m) ~= 'table' or not m.x then return nil end
    return m
end
local function qm_up()
    local m = pop_mob(POP.f.qm_id)
    if not m or not m.valid_target then return nil end
    if POP.last_kill and os.clock() - POP.last_kill < POP_MIN_GAP then return nil end
    return m
end
-- v5.81 (Mark, 2026-11-30: "make sure that AA can pull mobs and NMs by name,
-- instead of ID in case the NM ID is not filled out, or wrong"): the NM is
-- found by nm_id when that mob is up; otherwise by nm_name -- the closest
-- live mob of that name to the ??? (within 50y of it when its spot is known).
-- The ID found by name is remembered (POP.nm_live_id, data file nm_id) and
-- AA says once what to put in aa_config.lua.
local function nm_alive()
    -- (helpers inside: aa_party.lua's main chunk is at Lua's 200-local limit)
    local function nm_up(m)
        return m and m.valid_target and (m.hpp or 0) > 0 and m.status ~= 2 and m.status ~= 3
    end
    local function nm_by_name()
        local want = type(POP.f.nm_name) == 'string' and POP.f.nm_name:lower() or nil
        if not want or want == '' then return nil end
        local qx, qy = (POP.spot and POP.spot.x), (POP.spot and POP.spot.y)
        local best, bd = nil, nil
        for _, m in pairs(windower.ffxi.get_mob_array() or {}) do
            if type(m) == 'table' and m.spawn_type == 16 and type(m.name) == 'string' and m.name:lower() == want
               and m.x and nm_up(m) then
                local d = qx and math.sqrt((m.x - qx) ^ 2 + (m.y - qy) ^ 2) or math.sqrt(m.distance or 0)
                if (not qx or d <= 50) and (not bd or d < bd) then best, bd = m, d end
            end
        end
        return best
    end
    local f = POP.f
    -- 1. the one found before (by ID or by name)
    if POP.nm_live_id then
        local m = pop_mob(POP.nm_live_id)
        if nm_up(m) then return m end
        return nil   -- it is the NM and it is down / gone
    end
    -- 2. by nm_id -- unless that mob has another name and one with nm_name is
    -- up at the ??? (a wrong ID that points at some other mob)
    local cid = tonumber(f.nm_id)
    local m = cid and pop_mob(cid)
    if nm_up(m) then
        local want = type(f.nm_name) == 'string' and f.nm_name:lower() or nil
        if not (want and want ~= '' and type(m.name) == 'string' and m.name:lower() ~= want and nm_by_name()) then
            POP.nm_live_id = m.id
            return m
        end
    end
    -- 3. by nm_name
    m = nm_by_name()
    if m then
        POP.nm_live_id = m.id
        local r = pop_rec()
        if r.nm_id ~= m.id then r.nm_id = m.id; pop_save() end
        if cid ~= m.id and not POP.id_said then
            POP.id_said = true
            pmsg(string.format('found %s by name (ID %d)%s -- put nm_id = %d in aa_config.lua.', m.name, m.id,
                cid and (' -- nm_id ' .. cid .. ' in aa_config.lua is not it') or ' -- no nm_id in aa_config.lua', m.id))
        end
        return m
    end
    return nil
end
local function pop_dist(a, x, y)
    if not a or not a.x or not x then return 999 end
    return math.sqrt((a.x - x) ^ 2 + (a.y - y) ^ 2)
end
local function mmss(s)
    s = math.max(0, math.floor(s + 0.5))
    return string.format('%d:%02d', math.floor(s / 60), s % 60)
end

-- the ??? spot: the ??? itself when it is loaded (saved), config qm_pos, the saved spot
local function pop_qm_pos()
    local f = POP.f
    local m = pop_mob(f.qm_id)
    if m then
        local r = pop_rec()
        local info = windower.ffxi.get_info()
        if pop_dist(m, r.x, r.y) > 0.5 then
            r.x, r.y, r.z, r.zone = m.x, m.y, m.z or 0, info and info.zone or 0
            pop_save()
            pmsg(string.format('??? spot saved: %.2f, %.2f (%s).', m.x, m.y, pop_file():match('[^/\\]+$')))
        end
        return m.x, m.y
    end
    if type(f.qm_pos) == 'table' and tonumber(f.qm_pos.x) and tonumber(f.qm_pos.y) then
        return tonumber(f.qm_pos.x), tonumber(f.qm_pos.y)
    end
    local r = pop_data()[POP.key]
    if r and r.x then return r.x, r.y end
    return nil
end
-- a set's route: config farm_spots<i>, else the ones added with //aa pop spot add
local function pop_load_spots(key, f, i)
    local sets = pop_sets(f)
    local cfg = sets[i or 1] and sets[i or 1].cfg_spots
    local t = {}
    local use_cfg = type(cfg) == 'table' and #cfg > 0
    local src = use_cfg and cfg or (pop_data()[key] or {})[spots_key(i)] or {}
    for _, s in ipairs(src) do
        local x, y = tonumber(s.x or s[1]), tonumber(s.y or s[2])
        if x and y then t[#t + 1] = {x = x, y = y} end
    end
    return t, use_cfg and 'aa_config.lua' or 'saved'
end
-- spot 0: POP_SPOT_OFF yalms from the ??? toward set 1's spot 1 (or toward you)
local function pop_make_spot()
    local qx, qy = pop_qm_pos()
    if not qx then return nil end
    local info = windower.ffxi.get_info()
    local fx, fy
    local s1 = pop_load_spots(POP.key, POP.f, 1)[1]
    if s1 then fx, fy = s1.x, s1.y
    else
        local a = my_mob()
        if a and a.x then fx, fy = a.x, a.y end
    end
    local sx, sy = qx, qy
    if fx then
        local d = math.sqrt((fx - qx) ^ 2 + (fy - qy) ^ 2)
        if d > 0.5 then
            local off = math.min(POP_SPOT_OFF, d)
            sx, sy = qx + (fx - qx) / d * off, qy + (fy - qy) / d * off
        end
    end
    return {x = sx, y = sy, zone = info and info.zone}
end
local function spot_xy(i)
    if i == 0 then return POP.spot and POP.spot.x, POP.spot and POP.spot.y end
    local s = POP.spots[i]
    return s and s.x, s and s.y
end
local function spot_name(i) return i == 0 and 'the ??? (spot 0)' or ('spot ' .. i) end

local function pop_farm_list()
    local t = {}
    local s = POP.items[POP.cur or 1]
    for _, n in ipairs(s and s.mobs or {}) do t[#t + 1] = n end
    return t
end
-- v5.69: ONLY the NM while it is up, by its game name read from nm_id
local function pop_nm_name()
    local m = pop_mob(POP.nm_live_id or tonumber(POP.f.nm_id))
    return (m and type(m.name) == 'string' and m.name ~= '') and m.name or POP.f.nm_name
end
local function pop_nm_list() return {pop_nm_name()} end

-- PULL with this whitelist; the fight spot = the spot we are at (nil = none)
local function pop_pull(names, g, no_anchor)
    if aa_whitelist_set then aa_whitelist_set(names) end
    AA_POP_HOLD = false
    if not (aa_running and aa_running()) then
        AA_ANCHOR = nil   -- no "FIGHT mode off" line from //aa pull; the spot is set again below
        send('aa pull')
        coroutine.sleep(1.5)
    elseif aa_get_mode and aa_get_mode() ~= 'pull' then
        aa_set_mode('pull')
    end
    if g ~= POP.gen then return end
    local x, y = spot_xy(POP.at)
    -- v5.72: a farm AREA (5y), never pulled back mid-fight (anchor_check)
    if no_anchor or not x then AA_ANCHOR = nil
    else AA_ANCHOR = {x = x, y = y, zone = POP.spot and POP.spot.zone, tol = 5.0, free_engaged = true} end
end
local function pop_aa_off()
    if aa_running and aa_running() then
        stop_fight_only()
        coroutine.sleep(1.2)
    end
    AA_ANCHOR = nil
end

-- v5.73: a real fight -- a mob on the party (hs_is_hot). Engaged on a mob
-- that isn't on anyone (a fresh hot-switch target when the pop item dropped)
-- doesn't count: aa pop lets go of it.
local function pop_fighting()
    local p = me()
    if not p then return false end
    local mobs = windower.ffxi.get_mob_array()
    if not mobs or not hs_party_sets or not hs_is_hot then return party_fighting() end
    local ids, idx = hs_party_sets(p)
    for _, m in pairs(mobs) do
        if type(m) == 'table' and m.spawn_type == 16 and m.hpp and m.hpp > 0 and m.valid_target
           and hs_is_hot(m, ids, idx) then
            return true, m
        end
    end
    return false
end

-- no NEW pulls, no new targets (AA_POP_GUARD); wait until nothing is on the
-- party (2s), then AA's loop off
local function pop_finish_fight(g, max_s)
    AA_POP_HOLD = true
    local t0, idle = os.clock(), nil
    while g == POP.gen and os.clock() - t0 < (max_s or 600) do
        if pop_fighting() then idle = nil
        else
            idle = idle or os.clock()
            if os.clock() - idle >= 2 then break end
        end
        coroutine.sleep(0.5)
    end
    if g ~= POP.gen then return false end
    pop_aa_off()
    return true
end

-- something is on us (walking / waiting at the ???): fight it where we stand
-- (anything on us, no new pulls, nothing else targeted), then AA off again
local function pop_fight_here(g, why)
    windower.ffxi.run(false)
    pmsg((why or 'attacked') .. ' -- fighting what is on you.')
    if aa_whitelist_set then aa_whitelist_set({}) end   -- empty = any mob, AA_POP_GUARD keeps it to the ones on us
    AA_POP_HOLD = true
    AA_ANCHOR = nil
    if not (aa_running and aa_running()) then send('aa pull'); coroutine.sleep(1.5) end
    AA_POP_HOLD = true
    AA_ANCHOR = nil
    return pop_finish_fight(g, 300)
end

-- run to x, y; steps around something in the way (sideways, left then right);
-- a mob on the party -> fight it, then on. true = got there
local function pop_go(x, y, within, g)
    local a = my_mob()
    if not a or not a.x then return false end
    local fought = false   -- v5.80: a fight on the way may have moved us off the route
    local limit = os.clock() + pop_dist(a, x, y) / 3 + 15
    local lx, ly, chk, side = a.x, a.y, os.clock() + 1.0, 0
    while g == POP.gen and os.clock() < limit do
        a = my_mob()
        if not a or not a.x then break end
        local dx, dy = x - a.x, y - a.y
        local d = math.sqrt(dx * dx + dy * dy)
        if d <= within then windower.ffxi.run(false); return true end
        if pop_fighting() then
            if not pop_fight_here(g, 'attacked on the way') then break end
            fought = true
            -- v5.80: back to the walk (pop_walk takes us back onto the route first)
            windower.ffxi.run(false)
            return false, true
        elseif os.clock() >= chk then
            if math.sqrt((a.x - lx) ^ 2 + (a.y - ly) ^ 2) < 0.3 then
                side = side + 1
                if side > 6 then break end
                local sgn = (side % 2 == 1) and 1 or -1
                pdbg(string.format('blocked %.1fy from the spot -- stepping %s.', d, sgn > 0 and 'left' or 'right'))
                local t1 = os.clock() + 0.6 + 0.2 * side
                while os.clock() < t1 and g == POP.gen do
                    windower.ffxi.run(-dy * sgn, dx * sgn)
                    coroutine.sleep(0.05)
                end
            end
            a = my_mob()
            if a and a.x then lx, ly = a.x, a.y end
            chk = os.clock() + 0.8
        else
            windower.ffxi.run(dx, dy)
            coroutine.sleep(0.05)
        end
    end
    windower.ffxi.run(false)
    a = my_mob()
    return a and pop_dist(a, x, y) <= within + 0.5 or false, fought
end

-- v5.80: (Mark, 2026-11-30: "always traveling forward to each farm point added
-- in order (??? > 1 > 2), and then when traveling back, in order as well
-- (3 > 2 > 1 > ???), so player does not get stuck on geometry")
-- Never straight across: AA first gets back onto the route (the spot it is at,
-- when a fight / chase carried it more than POP_ROUTE_OFF yalms away), then
-- walks spot by spot. A fight on the way -> back to the last spot reached,
-- then on to the next one again.
local POP_ROUTE_OFF  = 4.0    -- yalms off a spot that count as "off the route"
local POP_LEG_TRIES  = 3      -- fights / restarts on one leg before giving up
local function pop_back_on_route(g)
    local x, y = spot_xy(POP.at)
    local a = my_mob()
    if not x or not a or pop_dist(a, x, y) <= POP_ROUTE_OFF then return true end
    pmsg(string.format('%.0fy off the route -- back to %s first.', pop_dist(a, x, y), spot_name(POP.at)))
    for _ = 1, POP_LEG_TRIES do
        local ok, fought = pop_go(x, y, 1.5, g)
        if ok then return true end
        if g ~= POP.gen or not fought then return false end
        if not pop_finish_fight(g) then return false end
    end
    return false
end

-- walk along the route from POP.at to spot `to` through every spot in between
-- (0 -> 1 -> 2 ... and back). pull = start farming there when it gets there.
local function pop_walk(to, g, why, pull)
    if to == POP.at then return true end
    if not pop_finish_fight(g) then return false end
    if not pop_back_on_route(g) then
        if g ~= POP.gen then return false end
        pmsg(string.format('could not get back to %s (stuck?) -- add a spot around what is in the way (//aa pop spot add); trying again.', spot_name(POP.at)))
        return false
    end
    local path = {}
    local step = (to > POP.at) and 1 or -1
    for k = POP.at + step, to, step do path[#path + 1] = (k == 0) and '???' or tostring(k) end
    pmsg(string.format('%s -- walking %s.', why or 'moving', table.concat(path, ' > ')))
    local k = POP.at
    while k ~= to do
        local nk = k + step
        local x, y = spot_xy(nk)
        if not x then break end
        local ok, tries = false, 0
        while not ok and g == POP.gen and tries < POP_LEG_TRIES do
            tries = tries + 1
            local fought
            ok, fought = pop_go(x, y, (nk == to) and 0.8 or 2.0, g)
            if not ok and fought and g == POP.gen then
                -- a fight on the way: back to the last spot reached, then this leg again
                if not pop_finish_fight(g) then return false end
                if not pop_back_on_route(g) then break end
                pmsg(string.format('back on the route at %s -- on to %s.', spot_name(POP.at), spot_name(nk)))
            elseif not ok then
                break
            end
        end
        if not ok then
            if g ~= POP.gen then return false end
            pmsg(string.format('could not get to %s (stuck?) -- add a spot around what is in the way (//aa pop spot add); trying again.', spot_name(nk)))
            return false
        end
        k = nk
        POP.at = k
    end
    POP.empty_since = nil
    if pull then pop_pull(pop_farm_list(), g) end
    return true
end

-- a farm mob AA could pull near this spot?
local function farm_mob_near(i)
    local x, y = spot_xy(i)
    if not x then return true end
    local range = tonumber(POP.f.spot_range) or 25
    local names = {}
    for _, n in ipairs(pop_farm_list()) do names[n:lower()] = true end
    local p = me()
    local ids, idx
    if hs_party_sets and p then ids, idx = hs_party_sets(p) end
    for _, m in pairs(windower.ffxi.get_mob_array() or {}) do
        if type(m) == 'table' and m.spawn_type == 16 and m.valid_target and (m.hpp or 0) > 0 and m.name
           and names[m.name:lower()] and m.x then
            local free = (m.claim_id or 0) == 0 or (ids and hs_is_hot and hs_is_hot(m, ids, idx))
            -- v5.85: and within pull range of you -- a mob AA can't pull doesn't keep you at a spot
            local reach = (math.sqrt(m.distance or 0) <= (tonumber(aa_pull_reach) or tonumber(aa_pull_dist) or 24.9))   -- v5.86: pull tools' reach
            if free and reach and math.sqrt((m.x - x) ^ 2 + (m.y - y) ^ 2) <= range then return true end
        end
    end
    return false
end

-- one trade: every pop item (1 each) at once
local function pop_trade(mob, slots)
    local q, ix = {}, {}
    for i = 1, 9 do q[i], ix[i] = 0, 0 end
    for i, sl in ipairs(slots) do q[i], ix[i] = 1, sl end
    local pk = ('C4I11C10HI'):pack(0x36, 0x20, 0, 0, mob.id,
        q[1], q[2], q[3], q[4], q[5], q[6], q[7], q[8], q[9], 0,
        ix[1], ix[2], ix[3], ix[4], ix[5], ix[6], ix[7], ix[8], ix[9], 0,
        mob.index, #slots)
    windower.packets.inject_outgoing(0x36, pk)
end

local function pop_end(why, quiet)
    if not POP.on then return false end
    POP.on = false
    POP.gen = POP.gen + 1
    POP.phase = 'idle'
    AA_POP_HOLD = false
    windower.ffxi.run(false)
    if aa_whitelist_set then aa_whitelist_set(nil) end   -- back to aa_config.lua's whitelist
    if not quiet then
        pmsg(string.format('%s stopped (%s) -- %d pop%s, %d kill%s, %d drop%s in %s.', tostring(POP.key), why,
            POP.pops, POP.pops == 1 and '' or 's', POP.kills, POP.kills == 1 and '' or 's',
            POP.drops, POP.drops == 1 and '' or 's', mmss(os.clock() - POP.t0)))
    end
    return true
end
function aa_pop_stop(why) return pop_end(why or 'stopped') end
function aa_pop_on() return POP.on end

local function pop_status()
    if not POP.on then return 'aa pop is off.' end
    local f = POP.f
    local qm = pop_mob(f.qm_id)
    local qs = (qm and qm.valid_target) and 'up' or (POP.last_kill and ('NM killed ' .. mmss(os.clock() - POP.last_kill) .. ' ago') or (qm and 'down' or 'not in view'))
    local avg = ''
    if #POP.fight_times > 0 then
        local s = 0
        for _, v in ipairs(POP.fight_times) do s = s + v end
        avg = ', NM fight avg ' .. mmss(s / #POP.fight_times)
    end
    local cur = POP.items[POP.cur or 1]
    return string.format('%s: %s at %s (set %d: %s, %d spot%s) | have %s | ??? %s | %d pop%s, %d kill%s, %d drop%s in %s%s', tostring(POP.key),
        POP.phase:upper(), spot_name(POP.at), POP.cur or 1, cur and table.concat(cur.mobs or {}, '/') or '?', #POP.spots, #POP.spots == 1 and '' or 's',
        pop_have_str(), qs, POP.pops, POP.pops == 1 and '' or 's', POP.kills, POP.kills == 1 and '' or 's',
        POP.drops, POP.drops == 1 and '' or 's', mmss(os.clock() - POP.t0), avg)
end

-- treasure pool: lot the pop items (a party with other players)
local function pop_lot()
    if POP.f.lot == false then return end
    local items = windower.ffxi.get_items()
    local pool = items and items.treasure
    if type(pool) ~= 'table' then return end
    local want = {}
    for _, s in ipairs(POP.items) do want[s.it.id] = true end
    for slot, it in pairs(pool) do
        if type(it) == 'table' and want[it.item_id] then
            local k = slot .. ':' .. tostring(it.timestamp or it.dropper_id or 0)
            if not POP.lotted[k] then
                POP.lotted[k] = true
                windower.ffxi.lot_item(slot)
                pdbg('lotted item ' .. tostring(it.item_id) .. ' (pool slot ' .. tostring(slot) .. ').')
            end
        end
    end
end

-- one trade try (AA's loop is off). true = the NM is up.
local function pop_do_trade(g)
    local f = POP.f
    local slots, before = {}, {}
    for _, s in ipairs(POP.items) do
        local n, slot, other = pop_count(s.it.id)
        if n == 0 then return false, 'no ' .. (s.it.en or s.name) .. ' any more' end
        if not slot and other then
            windower.ffxi.get_item(other.bag, other.slot, 1)
            coroutine.sleep(1.5)
            n, slot = pop_count(s.it.id)
        end
        if not slot then return false, (s.it.en or s.name) .. ' is not in your inventory (and could not be moved there)' end
        slots[#slots + 1] = slot
        before[s.it.id] = n
    end
    local qm = qm_up()
    if not qm then return false, 'the ??? is not up' end
    local a = my_mob()
    if pop_dist(a, qm.x, qm.y) > POP_TRADE_RANGE then
        if not pop_go(qm.x, qm.y, POP_TRADE_RANGE - 1.0, g) then
            return false, 'could not get within ' .. POP_TRADE_RANGE .. 'y of the ???'
        end
    end
    if g ~= POP.gen then return false, 'stopped' end
    qm = pop_mob(f.qm_id) or qm
    windower.ffxi.run(false)
    pmsg('trading ' .. pop_have_str() .. ' to the ???.')
    pop_trade(qm, slots)
    POP.traded_at = os.clock()
    local t0 = os.clock()
    while os.clock() - t0 < POP_WAIT_NM do
        coroutine.sleep(0.5)
        if g ~= POP.gen then return false, 'stopped' end
        if nm_alive() then return true end
    end
    local s1 = POP.items[1]
    if pop_count(s1.it.id) >= (before[s1.it.id] or 0) then return false, 'the trade did not go through (items still here)' end
    return false, 'items taken but no ' .. pop_nm_name() .. ' in ' .. POP_WAIT_NM .. 's'
end

-- the NM is up: ONLY it until it dies
local function pop_nm_start(g)
    POP.nm_at = os.clock()
    POP.phase = 'nm'
    POP.tries = 0
    local nm = nm_alive()
    local real = pop_nm_name()
    pmsg(real .. ' is up -- fighting ONLY it until it dies (pop ' .. POP.pops .. ').')
    if real ~= POP.f.nm_name and not POP.name_warned then
        POP.name_warned = true
        pmsg('note: the game calls it "' .. real .. '", aa_config.lua says nm_name = "' .. tostring(POP.f.nm_name) .. '" -- found by nm_id, so it works either way.')
    end
    if aa_whitelist_set then aa_whitelist_set(pop_nm_list()) end
    if nm and set_target then set_target(nm.id) end
    coroutine.sleep(0.3)
    pop_pull(pop_nm_list(), g, true)
    POP.nm_check = 0
end

local function pop_loop(g)
    local f = POP.f
    local have_last = {}
    for _, s in ipairs(POP.items) do have_last[s.it.id] = pop_count(s.it.id) end
    local idle_since = nil
    while POP.on and g == POP.gen do
        local p = me()
        local now = os.clock()
        if p and p.vitals and p.vitals.hp == 0 then pop_end('you died'); break end
        local info = windower.ffxi.get_info()
        if POP.spot and POP.spot.zone and info and info.zone ~= POP.spot.zone then pop_end('left the zone'); break end
        -- drops
        for _, s in ipairs(POP.items) do
            local have = pop_count(s.it.id)
            if have > (have_last[s.it.id] or 0) then
                POP.drops = POP.drops + (have - (have_last[s.it.id] or 0))
                local r = pop_rec(); r.drops = (r.drops or 0) + (have - (have_last[s.it.id] or 0)); pop_save()
                pmsg(string.format('%s dropped! (have %s)', s.it.en or s.name, pop_have_str()))
            end
            have_last[s.it.id] = have
        end
        pop_lot()
        if not POP.spot then
            POP.spot = pop_make_spot()
            if POP.spot then pmsg('the ??? is in view -- its spot is known now.') end
        end
        if pop_free_slots() == 0 and now - POP.quiet >= 60 then
            POP.quiet = now
            pmsg('inventory is FULL -- a pop item drop would be lost.')
        end
        -- an NM that shows up late after our trade
        if POP.phase ~= 'nm' and POP.traded_at and now - POP.traded_at < 120 and nm_alive() then
            pmsg(pop_nm_name() .. ' showed up after the trade.')
            pop_nm_start(g)
        end

        if POP.phase == 'farm' then
            local need = pop_need()
            if not need then
                -- every pop item in hand: no more pulls, back to the ???
                if POP.at ~= 0 and POP.spot then
                    if not pop_walk(0, g, 'have every pop item (' .. pop_have_str() .. ')', false) then coroutine.sleep(2) end
                else
                    pmsg('have every pop item (' .. pop_have_str() .. ') -- no more pulls, waiting at the ???.')
                    pop_finish_fight(g)
                end
                if POP.at == 0 or not POP.spot then
                    POP.phase = 'qm'
                    POP.info_at = 0
                    idle_since = nil
                end
            elseif need ~= POP.cur then
                -- next item set: back along this route to the ???, out along that set's route
                if POP.at ~= 0 and POP.spot then
                    if not pop_walk(0, g, 'set ' .. tostring(POP.cur) .. ' done', false) then coroutine.sleep(2) end
                end
                if POP.at == 0 or not POP.spot then
                    POP.cur = need
                    POP.spots = pop_load_spots(POP.key, f, need)
                    POP.dir = 1
                    local s = POP.items[need]
                    pmsg(string.format('farming %s for %s (%d spot%s).', table.concat(s.mobs, ', '), s.it.en or s.name,
                        #POP.spots, #POP.spots == 1 and '' or 's'))
                    if aa_whitelist_set then aa_whitelist_set(pop_farm_list()) end
                    if #POP.spots > 0 and POP.spot then pop_walk(1, g, 'farming', true)
                    else pop_pull(pop_farm_list(), g) end
                end
            elseif POP.at == 0 and #POP.spots > 0 and POP.spot then
                pop_walk(1, g, 'farming', true)
            else
                if not (aa_running and aa_running()) then pop_pull(pop_farm_list(), g) end
                if POP.at > 0 then
                    if pop_fighting() or farm_mob_near(POP.at) then
                        POP.empty_since = nil
                    else
                        POP.empty_since = POP.empty_since or now
                        if now - POP.empty_since >= (tonumber(f.spot_wait) or 20) and #POP.spots > 1 then
                            local nxt = POP.at + POP.dir
                            if nxt < 1 or nxt > #POP.spots then POP.dir = -POP.dir; nxt = POP.at + POP.dir end
                            if not pop_walk(nxt, g, 'no ' .. table.concat(pop_farm_list(), ' / ') .. ' near ' .. spot_name(POP.at), true) then
                                pop_pull(pop_farm_list(), g, true)
                            end
                        end
                    end
                end
            end
        elseif POP.phase == 'qm' then
            -- at the ??? with every pop item: AA's loop OFF unless something is on us
            AA_POP_HOLD = true
            if pop_need() then
                pmsg('a pop item is gone -- farming again.')
                POP.phase = 'farm'
            elseif pop_fighting() then
                idle_since = nil
                if not (aa_running and aa_running()) then pop_fight_here(g, 'attacked at the ???') end
            elseif aa_running and aa_running() then
                idle_since = idle_since or now
                if now - idle_since >= 2 then pop_aa_off() end
            elseif qm_up() then
                local ok, why = pop_do_trade(g)
                if g ~= POP.gen then break end
                if ok then
                    POP.pops = POP.pops + 1
                    local r = pop_rec(); r.pops = (r.pops or 0) + 1; pop_save()
                    pop_nm_start(g)
                else
                    POP.tries = POP.tries + 1
                    pmsg('pop failed: ' .. tostring(why) .. ' (try ' .. POP.tries .. ' of 3).')
                    if POP.tries >= 3 then pop_end('3 pops in a row failed'); break end
                    coroutine.sleep(3)
                end
            elseif now - POP.info_at >= 60 then
                POP.info_at = now
                local left = POP.last_kill and ((tonumber(f.respawn) or 300) - (now - POP.last_kill)) or nil
                pmsg(string.format('have %s -- waiting at the ???%s (no pulls).', pop_have_str(),
                    (left and left > 0) and (' (about ' .. mmss(left) .. ' left)') or ''))
            end
        elseif POP.phase == 'nm' then
            if not nm_alive() then
                local secs = os.clock() - POP.nm_at
                POP.kills = POP.kills + 1
                POP.last_kill = os.clock()
                POP.traded_at = nil
                POP.nm_live_id = nil   -- v5.81: found again (ID / name) on the next pop
                POP.fight_times[#POP.fight_times + 1] = secs
                local r = pop_rec(); r.kills = (r.kills or 0) + 1; pop_save()
                POP.phase = 'farm'
                POP.cur = nil   -- start again from set 1 (walks out its route)
                POP.info_at = 0
                pmsg(string.format('%s down in %s (kill %d, %d total) -- farming again.', pop_nm_name(), mmss(secs), POP.kills, r.kills))
            elseif os.clock() - POP.nm_at > POP_NM_MAX then
                pop_end(pop_nm_name() .. ' fight went past ' .. mmss(POP_NM_MAX)); break
            elseif not (aa_running and aa_running()) then
                pop_pull(pop_nm_list(), g, true)
            else
                local nm = nm_alive()
                local t = windower.ffxi.get_mob_by_target('t')
                if nm and set_target and (not t or t.id ~= nm.id) and now - (POP.nm_check or 0) >= 3 then
                    POP.nm_check = now
                    pdbg('cursor on ' .. tostring(t and t.name) .. ' -- back to ' .. nm.name .. '.')
                    if aa_whitelist_set then aa_whitelist_set(pop_nm_list()) end
                    set_target(nm.id)
                end
            end
        end
        coroutine.sleep(1)
    end
end

local function pop_start(ctx, word)
    local key, f = pop_find(word)
    if not key then
        local names = {}
        for k in pairs(pop_farms()) do names[#names + 1] = tostring(k) end
        table.sort(names)
        return reply(ctx, my_name() .. ': no pop farm "' .. tostring(word or '') .. '" -- set them in aa_config.lua pop_farm = {...}' ..
            (#names > 0 and (' (have: ' .. table.concat(names, ', ') .. ')') or ''))
    end
    local sets = pop_sets(f)
    local has_name = type(f.nm_name) == 'string' and f.nm_name ~= '' and f.nm_name ~= 'xxx'
    if #sets == 0 or not tonumber(f.qm_id) or not (tonumber(f.nm_id) or has_name) then
        return reply(ctx, my_name() .. ': pop farm "' .. key .. '" needs qm_id, nm_name (or nm_id) and pop_item + farm_mobs (or pop_item1 + farm_mobs1, ...).')
    end
    for i, s in ipairs(sets) do
        if type(s.mobs) ~= 'table' or #s.mobs == 0 then
            return reply(ctx, my_name() .. ': pop farm "' .. key .. '": no farm_mobs' .. (#sets > 1 and i or '') .. ' for ' .. tostring(s.name) .. '.')
        end
        s.it = aa_item_named and aa_item_named(tostring(s.name))
        if not s.it then return reply(ctx, my_name() .. ': no item called "' .. tostring(s.name) .. '" (short or long name -- check the spelling).') end
    end
    if POP.on then pop_end('restarted', true) end
    POP.gen = POP.gen + 1
    local g = POP.gen
    POP.on, POP.key, POP.f, POP.items, POP.last_key = true, key, f, sets, key
    POP.kills, POP.pops, POP.drops, POP.tries = 0, 0, 0, 0
    POP.t0, POP.last_kill, POP.info_at, POP.quiet, POP.traded_at = os.clock(), nil, 0, 0, nil
    POP.lotted, POP.fight_times, POP.empty_since, POP.dir, POP.name_warned = {}, {}, nil, 1, false
    POP.nm_live_id, POP.id_said = nil, false   -- v5.81
    POP.spot = pop_make_spot()
    local need = pop_need()
    POP.cur = need or 1
    POP.spots = pop_load_spots(key, f, POP.cur)
    if #POP.spots > 0 and not POP.spot then
        POP.on = false
        return reply(ctx, my_name() .. ': aa pop ' .. key .. ' -- AA does not know where the ??? is yet. Go within ~50y of it once and start again (or set qm_pos).')
    end
    -- where you are: the closest spot on ANY set's route (0 = the ???). v5.71:
    -- on another set's route (Koios: set 1's item already in your bags), AA
    -- walks that route back to the ??? first, then out along the one it needs.
    local a = my_mob()
    local best, bd, bset = 0, POP.spot and pop_dist(a, POP.spot.x, POP.spot.y) or 999, POP.cur
    for si = 1, #sets do
        for i, sp in ipairs(pop_load_spots(key, f, si)) do
            local d = pop_dist(a, sp.x, sp.y)
            if d < bd then best, bd, bset = i, d, si end
        end
    end
    if best > 0 and bset ~= POP.cur then
        POP.cur = bset
        POP.spots = pop_load_spots(key, f, bset)
    end
    POP.at = best
    local nm = nm_alive()
    POP.phase = nm and 'nm' or 'farm'
    local parts = {}
    for i, s in ipairs(sets) do
        local n = #pop_load_spots(key, f, i)
        parts[#parts + 1] = string.format('%s%s from %s (%d spot%s)', #sets > 1 and (i .. ': ') or '', s.it.en or s.name,
            table.concat(s.mobs, ', '), n, n == 1 and '' or 's')
    end
    -- v5.71 (Mark: "aa pop needs to check inventory before fighting, when
    -- loaded, because player may already have the pop item"): the bags are
    -- read first -- items you already have are not farmed again
    local plan
    if nm then plan = pop_nm_name() .. ' is already up -- fighting it.'
    elseif not need then plan = 'You already have every pop item -- no pulls, going to the ??? to pop.'
    elseif need > 1 then
        local got = {}
        for i = 1, need - 1 do got[#got + 1] = sets[i].it.en or sets[i].name end
        plan = string.format('Already have %s -- farming set %d (%s) first.', table.concat(got, ', '), need, sets[need].it.en or sets[need].name)
    else plan = 'Farming ' .. (sets[1].it.en or sets[1].name) .. ' first.' end
    reply(ctx, string.format('%s: aa pop %s -- %s -> ??? %d -> %s. Have %s. %s Starting at %s.', my_name(), key,
        table.concat(parts, ' + '), f.qm_id, tostring(f.nm_name), pop_have_str(), plan,
        POP.spot and (spot_name(best) .. (#sets > 1 and best > 0 and (' of set ' .. POP.cur) or '')) or 'where you stand (??? spot not known yet)'))
    local x, y = spot_xy(best)
    -- v5.80: only a short straight walk onto the route (no running across the map)
    if x and bd > 1.0 and bd <= 20 then pop_go(x, y, 0.8, g)
    elseif x and bd > 20 then
        POP.on = false
        POP.gen = POP.gen + 1
        if aa_whitelist_set then aa_whitelist_set(nil) end
        return reply(ctx, string.format('%s: aa pop %s -- you are %.0fy from %s, the closest point of the route. Walk there (or to the ???) and start again -- AA only walks the route itself.',
            my_name(), key, bd, spot_name(best)))
    end
    if g ~= POP.gen then return end
    if nm then pop_nm_start(g)
    elseif need and need == POP.cur then pop_pull(pop_farm_list(), g, not x) end
    -- (every item in hand, or on another set's route: the loop walks back to the ??? -- no pull here)
    pop_loop(g)
end

-- which farm the spot commands are for: the running one, the last one, the
-- one whose ??? is in this zone (closest), or the only one
local function pop_spot_farm()
    if POP.on then return POP.key, POP.f end
    local farms = pop_farms()
    if POP.last_key and farms[POP.last_key] then return POP.last_key, farms[POP.last_key] end
    local info = windower.ffxi.get_info()
    local a = my_mob()
    local best, bd = nil, nil
    for k, f in pairs(farms) do
        local r = pop_data()[k]
        if type(f) == 'table' and r and r.x and info and r.zone == info.zone then
            local d = pop_dist(a, r.x, r.y)
            if not bd or d < bd then best, bd = k, d end
        end
    end
    if best then return best, farms[best] end
    return pop_find('')
end

-- //aa pop spot add [set] | list | del <n> [set] | clear [set]
local function pop_spot_cmd(ctx, w)
    local sub = w[3] or 'list'
    local key, f = pop_spot_farm()
    if not key then return reply(ctx, my_name() .. ': which farm? Start it once (//aa pop <farm>) or stand in its zone.') end
    local nsets = #pop_sets(f)
    local function set_arg(x)
        local i = tonumber(x) or (POP.on and POP.cur) or 1
        return math.max(1, math.min(i, math.max(nsets, 1)))
    end
    local r = pop_rec(key)
    if sub == 'add' then
        -- v5.85: recording while aa pop runs -> pause it first (no pulls, no walking back)
        if POP.on and POP.phase ~= 'record' and POP.pause then POP.pause(ctx) end
        local i = set_arg(w[4])
        local a = my_mob()
        if not a or not a.x then return end
        local sk = spots_key(i)
        r[sk] = r[sk] or {}
        r[sk][#r[sk] + 1] = {x = a.x, y = a.y}
        pop_save()
        local sets = pop_sets(f)
        local cfg = sets[i] and type(sets[i].cfg_spots) == 'table' and #sets[i].cfg_spots > 0
        reply(ctx, string.format('%s: %s%s spot %d saved (%.2f, %.2f). Route: ??? > 1 > 2 ... in the order you add them.%s',
            my_name(), key, nsets > 1 and (' set ' .. i) or '', #r[sk], a.x, a.y,
            cfg and ' (farm_spots in aa_config.lua is used while it has spots.)' or ''))
    elseif sub == 'clear' then
        local i = set_arg(w[4])
        r[spots_key(i)] = {}
        pop_save()
        reply(ctx, my_name() .. ': ' .. key .. (nsets > 1 and (' set ' .. i) or '') .. ' saved spots cleared.')
    elseif sub == 'del' or sub == 'delete' then
        local n = tonumber(w[4])
        local i = set_arg(w[5])
        local sk = spots_key(i)
        if not n or not (r[sk] and r[sk][n]) then return reply(ctx, my_name() .. ': //aa pop spot del <number> [set] (//aa pop spot list)') end
        table.remove(r[sk], n)
        pop_save()
        reply(ctx, my_name() .. ': ' .. key .. (nsets > 1 and (' set ' .. i) or '') .. ' spot ' .. n .. ' removed.')
    else
        local a = my_mob()
        for i = 1, math.max(nsets, 1) do
            local sp, src = pop_load_spots(key, f, i)
            local parts = {}
            for j, s in ipairs(sp) do parts[#parts + 1] = string.format('%d: %.1f, %.1f (%.0fy)', j, s.x, s.y, pop_dist(a, s.x, s.y)) end
            reply(ctx, string.format('%s: %s%s spots (%s): %s', my_name(), key, nsets > 1 and (' set ' .. i) or '', src,
                #parts > 0 and table.concat(parts, ' | ') or 'none -- fighting from the ???'))
        end
        return
    end
    if POP.on and POP.key == key then POP.spots = pop_load_spots(key, f, POP.cur or 1) end
end

-- v5.85: pause for recording spots / go on from the closest point of the route
POP.pause = function(ctx)
    if POP.phase == 'nm' then return reply(ctx, my_name() .. ': ' .. pop_nm_name() .. ' is up -- finish it first.') end
    POP.gen = POP.gen + 1            -- ends the loop and any walk in progress
    POP.phase = 'record'
    AA_POP_HOLD = false
    windower.ffxi.run(false)
    pop_aa_off()                     -- AA's loop off, fight spot cleared
    reply(ctx, my_name() .. ': aa pop ' .. tostring(POP.key) .. ' PAUSED for recording -- walk the route and //aa pop spot add [set] at each point (??? > 1 > 2 ...). //aa pop resume when done.')
end
POP.resume = function(ctx)
    local key, f = POP.key, POP.f
    if not POP.spot then POP.spot = pop_make_spot() end
    local need = pop_need()
    POP.cur = need or POP.cur or 1
    POP.spots = pop_load_spots(key, f, POP.cur)
    local a = my_mob()
    local best, bd, bset = 0, POP.spot and pop_dist(a, POP.spot.x, POP.spot.y) or 999, POP.cur
    for si = 1, #POP.items do
        for i, sp in ipairs(pop_load_spots(key, f, si)) do
            local d = pop_dist(a, sp.x, sp.y)
            if d < bd then best, bd, bset = i, d, si end
        end
    end
    if bd > 20 then
        return reply(ctx, string.format('%s: you are %.0fy from the closest point of the route -- walk within 20y of the ??? or a spot, then //aa pop resume.', my_name(), bd))
    end
    if best > 0 and bset ~= POP.cur then POP.cur = bset; POP.spots = pop_load_spots(key, f, bset) end
    POP.at, POP.dir, POP.empty_since = best, 1, nil
    POP.gen = POP.gen + 1
    local g = POP.gen
    POP.phase = 'farm'
    reply(ctx, string.format('%s: aa pop %s resumed at %s (%d spot%s on this route).', my_name(), tostring(key),
        spot_name(best), #POP.spots, #POP.spots == 1 and '' or 's'))
    local x, y = spot_xy(best)
    if x and bd > 1.0 then pop_go(x, y, 0.8, g) end
    if g ~= POP.gen then return end
    if need and need == POP.cur then pop_pull(pop_farm_list(), g, not x) end
    pop_loop(g)
end

cmd_pop = function(ctx, w, raw)   -- v5.67: was a local function defined after handle_command (nil there)
    -- one player's farm: a party line only runs on the one who said it
    if ctx.src == 'party' and not ctx.self then return end
    local a = w[2]
    if not a or a == 'status' or a == 'info' then
        if POP.on then return reply(ctx, my_name() .. ': ' .. pop_status()) end
        local names = {}
        for k, f in pairs(pop_farms()) do
            local sets = pop_sets(f)
            if #sets > 0 and tonumber(f.qm_id) then
                local its = {}
                for _, s in ipairs(sets) do its[#its + 1] = tostring(s.name) end
                names[#names + 1] = tostring(k) .. ' (' .. table.concat(its, ' + ') .. ' -> ' .. tostring(f.nm_name) .. ')'
            end
        end
        table.sort(names)
        return reply(ctx, my_name() .. ': aa pop <farm> | stop | status | pos | record | resume | spot add [set]|list|del <n> [set]|clear [set] -- farms: ' ..
            (#names > 0 and table.concat(names, ', ') or 'none (aa_config.lua pop_farm = {...})'))
    end
    if a == 'record' or a == 'pause' then
        if not POP.on then return reply(ctx, my_name() .. ': aa pop is not running -- //aa pop spot add works without it.') end
        return POP.pause(ctx)
    end
    if a == 'resume' or a == 'go' then
        if not POP.on then return reply(ctx, my_name() .. ': aa pop is not running -- //aa pop <farm> starts it.') end
        if POP.phase ~= 'record' then return reply(ctx, my_name() .. ': aa pop is not paused.') end
        return POP.resume(ctx)
    end
    if a == 'stop' or a == 'off' then
        if not pop_end('aa pop stop') then return reply(ctx, my_name() .. ': aa pop is not running.') end
        send('aa stop')
        return
    end
    if a == 'pos' or a == 'where' then
        local t = windower.ffxi.get_mob_by_target('t') or windower.ffxi.get_mob_by_target('me')
        if not t then return reply(ctx, my_name() .. ': no target.') end
        return reply(ctx, string.format('%s: %s  ID %d  X %.2f  Y %.2f  Z %.2f  -- config: qm_id = %d, qm_pos = {x = %.2f, y = %.2f},',
            my_name(), tostring(t.name), t.id or 0, t.x or 0, t.y or 0, t.z or 0, t.id or 0, t.x or 0, t.y or 0))
    end
    if a == 'spot' or a == 'spots' then return pop_spot_cmd(ctx, w) end
    local word = table.concat(raw, ' ', 2)
    pop_start(ctx, word)
end

windower.register_event('zone change', function()
    if POP.on then pop_end('zoned') end
end)

local LOCAL = {invite = true, fight = true, stack = true, follow = true, unfollow = true,
               cancel = true, disband = true, leave = true, leader = true, lead = true,
               sync = true, unsync = true, trusts = true, retr = true, rest = true,
               mount = true, dismount = true, pass = true, status = true, ping = true,
               lot = true, retrust = true, sneak = true, invis = true, invisible = true,
               warp = true, ['299'] = true, reload = true, rl = true, update = true, rollback = true, version = true,
               nav = true, buy = true, trade = true, pop = true, farm = true,   -- v5.06, v5.45, v5.49, v5.66, v6.44
               -- v7.49 (Mark, 12-27: "//aa drops raw 51 ameretat.... this is not working"):
               -- typed //aa drops / pops / redproc / find / where / con / mem were "Unknown
               -- command" (they only worked by /p or /tell) -- they run here too now
               drops = true, pops = true, redproc = true, rp = true, find = true, where = true,
               con = true, mem = true, memory = true}

function aa_party_command(command, args)
    -- v4.75: //aa assist / //aa pull typed (not started by aa fight): stay put
    if command == 'assist' or command == 'pull' or command == 'start' then
        leave_fight_mode('//aa ' .. command)
        return false
    end
    if command == 'stop' then
        -- v5.59: AA's own stop (stop_fight_only) ends only the fight
        if P.own_stop and os.clock() - P.own_stop < 3 then
            P.own_stop = nil
            return false
        end
        -- typed //aa stop: autoattack.lua stops the fight; v5.31: everything
        -- else stops too. Not when aa nav sent it to stop the loop before a
        -- warp (aa_nav_guarded) -- then only the fight stops.
        if not (aa_nav_guarded and aa_nav_guarded()) then
            local what = stop_everything('//aa stop')
            if #what > 0 then say('STOP: ' .. table.concat(what, ', ') .. ' stopped.') end
        end
        return false
    end
    if command == 'party' then
        local names = {}
        for _, f in ipairs(opt('friends') or {}) do
            names[#names + 1] = type(f) == 'table' and (tostring(f.name) .. (f.nick and (' (' .. f.nick .. ')') or '')) or tostring(f)
        end
        windower.add_to_chat(207, '[AA] Party commands ' .. (opt('enabled') == false and 'OFF' or 'ON') ..
            ' | friends: ' .. (#names > 0 and table.concat(names, ', ') or 'none (set party.friends in aa_config.lua)'))
        windower.add_to_chat(207, string.format('[AA] party_range %sy | follow_range %sy | stack_wait %ss | trust_wait %ss | finish_timeout %ss | auto_accept %s | mount %s',
            tostring(opt('party_range')), tostring(opt('follow_range')), tostring(opt('stack_wait')), tostring(opt('trust_wait')),
            tostring(opt('finish_timeout')), tostring(opt('auto_accept')), tostring(opt('mount'))))
        windower.add_to_chat(207, '[AA] ' .. status_line())
        return true
    end
    if not LOCAL[command] then return false end
    local text = command .. ((args and #args > 0) and (' ' .. table.concat(args, ' ')) or '')
    local me_name = my_name()
    coroutine.schedule(function() handle_command({src = 'local', sender = me_name}, text) end, 0)
    return true
end

-- ---------------------------------------------------------------------------
-- events
-- ---------------------------------------------------------------------------
local function clean(s)
    return (s or ''):gsub('[%z\1-\31\127-\255]', ' '):gsub('^%s+', ''):gsub('%s+$', '')
end

windower.register_event('chat message', function(message, sender, mode, gm)
    if mode ~= 3 and mode ~= 4 then return end          -- 3 = tell, 4 = party
    if not sender or sender == '' or sender == my_name() then return end
    local text = clean(message)
    local low = text:lower()
    -- v4.52: "[AA] <name>: I can Warp II." from a friend in the party during aa warp
    if mode == 4 and P.warping and low:find('^%[aa%] %S+: i can warp ii') then
        if is_friend(sender) and member(sender) then P.warp_mages[sender] = true end
        return
    end
    -- v6.79: a tell "/con <cmd>" or "con <cmd>" (no "aa") = aa con
    local is_con = (mode == 3) and low:find('^/?con%s') ~= nil
    if not (is_con or low == 'aa' or low:find('^aa%s') or low:find('^aa~')) then return end
    if not is_friend(sender) then
        dbg('ignored "' .. text .. '" from ' .. sender .. ' (not on the friend list).')
        return
    end
    if low:find('^aa~') then
        -- v4.90: group skillchain profiles / learned damage from a party member
        if mode == 4 and low:find('^aa~g%s') then
            local _k = sender .. '|' .. text                  -- v4.91: taken from the packet already?
            if P.gsc_took and P.gsc_took[_k] and os.clock() - P.gsc_took[_k] < 5 then return end
            if member(sender) and gsc_proto then
                local ok, err = pcall(gsc_proto, sender, text)
                if not ok then dbg('aa~g from ' .. sender .. ' failed: ' .. tostring(err)) end
            end
            return
        end
        if mode == 3 then handle_proto(sender, text) end
        return
    end
    if mode == 4 and not member(sender) then return end
    local ctx = {src = (mode == 3) and 'tell' or 'party', sender = sender}
    coroutine.schedule(function() handle_command(ctx, text) end, 0)
end)

-- your own party "aa ..." lines: run them here too, so a party command acts
-- on every AutoAttack in the party, the sender included (v4.67).
-- v4.67: before, only an outgoing line starting with "/p" or "/party" was
-- caught; a line typed with the chat box already in party mode (no /p), or
-- sent by a macro, never ran on the sender. Now the party echo of your own
-- line (incoming text mode 5 = party, outgoing -- res/chat.lua) runs it too,
-- and the /p hook stays as a fallback. P.self_ran stops a double run.
-- "aa follow <your own name>" still does nothing on you (cmd_follow).
P.self_ran = P.self_ran or {}
local function run_own_party_line(body)
    local orig = (body or ''):gsub('%s+', ' '):gsub('^%s+', ''):gsub('%s+$', '')   -- v6.79: case kept for aa con
    body = orig:lower()
    if not (body == 'aa' or body:find('^aa%s')) then return end
    local now = os.clock()
    local t = P.said[body]
    if t and now - t < 5 then return end                 -- AA said it (and ran it) already
    local r = P.self_ran[body]
    if r and now - r < 3 then return end                 -- echo + /p hook: run once
    P.self_ran[body] = now
    local me_name = my_name()
    dbg('own party line: ' .. body)
    coroutine.schedule(function()
        handle_command({src = 'party', sender = me_name, self = true}, orig)
    end, 0.5)
end

windower.register_event('outgoing text', function(original, modified)
    local s = clean(modified or original):lower()
    if s:find('^/p%s') or s:find('^/party%s') then party_sent_now() end   -- v4.68
    local at = s:match('^/p%s+()aa') or s:match('^/party%s+()aa')   -- v6.79: original case
    if at then run_own_party_line(clean(modified or original):sub(at)) end
end)

-- v4.67: the party echo of your own line, e.g. "(Shadowhammer) aa version"
windower.register_event('incoming text', function(original, modified, mode)
    if mode ~= 5 then return end
    local s = clean(original)
    local who, body = s:match('^%(([%a]+)%)%s*(.*)$')
    if not who or who ~= my_name() or not body then return end
    party_sent_now()   -- v4.68: any own party line (typed in party mode / macro)
    if body:lower():find('^aa') then run_own_party_line(body) end
end)

windower.register_event('party invite', function(sender)
    if not opt('auto_accept') or not sender or not is_friend(sender) then return end
    if has_players() then return end
    say('invite from ' .. sender .. ' -- joining.')
    coroutine.schedule(function()
        if trust_count() > 0 then drop_trusts(P.gen); coroutine.sleep(1) end
        send('input /join')
    end, 1.5)
end)

windower.register_event('zone change', function()
    if P.busy then say('zoned -- cancelled ' .. P.busy .. '.') end
    P.gen = P.gen + 1
    P.busy, P.step, P.stack = nil, 'idle', nil
    P.follow_fight = false
    P.fast_last, P.engaging = {}, false  -- v4.50
    P.lead_mob = nil   -- v5.00
    -- v4.52: warped (or zoned) -- stop any warp in progress, free the ring slot
    P.warp_gen = (P.warp_gen or 0) + 1
    P.warping = false
    aa_warp_restore(true)   -- v4.53: old right ring back on after loading
    run_stop()
    P.zone_quiet = os.clock() + 15   -- v4.80: the party list reloads after a zone
    P.fl_last, P.fl_chase = nil, nil   -- v6.30
    if gsc_on_zone then pcall(gsc_on_zone) end   -- v4.90
end)

-- v5.05: LEADER CHANGES (Mark, 2026-11-22: "Shadow change leader to myth, then
-- left the party, and all the players are still following shadow"). aa fight
-- members stack on whoever leads now; the new leader stops stacking on anyone;
-- with no leader / no party, fight mode ends. aa follow stops when the
-- followed player leaves. Acts after the change holds LEADER_CHANGE_SECS (the
-- party list reloads while zoning).
LEADER_CHANGE_SECS = 2
function leader_watch(L, now)
    if now < (P.zone_quiet or 0) then P.lc_since = nil; return end
    if P.follow_fight and P.follow then
        local lead = has_players() and L or nil
        local gone = not member(P.follow)
        if lead == P.follow and not gone then P.lc_since = nil; return end
        P.lc_since = P.lc_since or now
        if now - P.lc_since < LEADER_CHANGE_SECS then return end
        P.lc_since = nil
        local old = P.follow
        if lead and lead == my_name() then
            P.follow, P.follow_fight, P.stack, P.lead_mob = nil, false, nil, nil
            run_stop()
            say('FIGHT: ' .. old .. ' is no longer leading -- you lead now. Not stacking on anyone; send "aa fight" to start pulling.')
        elseif lead and member(lead) then
            P.follow, P.stack, P.lead_mob = lead, nil, nil
            run_stop()
            say('FIGHT: party leader is now ' .. lead .. ' (was ' .. old .. ') -- assisting and stacking on ' .. lead .. '.')
        else
            P.follow, P.follow_fight, P.stack, P.lead_mob = nil, false, nil, nil
            run_stop()
            say('FIGHT: ' .. old .. (gone and ' left the party' or ' is no longer leading') .. ' -- fight mode off, staying here.')
        end
        return
    end
    if P.follow and not P.follow_fight and not member(P.follow) then
        P.lc_since = P.lc_since or now
        if now - P.lc_since < LEADER_CHANGE_SECS then return end
        P.lc_since = nil
        say('FOLLOW: ' .. P.follow .. ' left the party -- not following.')
        P.follow, P.stack = nil, nil
        run_stop()
    end
end

-- v4.46: a player joining the party (any invite, typed or AA's) starts the
-- 120s Trust window; becoming leader by a hand-off clears it.
local function watch_party()
    local now = os.clock()
    if now < P.watch_next then return end
    P.watch_next = now + 1
    local n, lead = players(), i_lead()
    -- v4.80: a join is a player NAME not in the party in the last 2 minutes,
    -- and not within 15s of zoning. While you zone, the party list reloads
    -- (Trusts briefly look like players, members drop out and come back), and
    -- the old head count said "a player joined" on every zone (Mark, 11-18).
    P.seen = P.seen or {}
    local joined
    local list = members()
    if P.watch_players and n > P.watch_players and now >= (P.zone_quiet or 0) then
        local mine = my_name()
        for _, m in ipairs(list) do
            local t = P.seen[m.name]
            if not m.trust and m.name ~= mine and not (t and now - t < 120) then joined = m.name end
        end
    end
    for _, m in ipairs(list) do P.seen[m.name] = now end
    if joined then
        P.last_join = now
        dbg(joined .. ' joined the party -- no Trusts for ' .. opt('trust_wait') .. 's.')
        if gsc_on_join then pcall(gsc_on_join, joined) end   -- v4.90
    end
    if P.watch_lead == false and lead and has_players() then
        P.last_join = nil
        dbg('became party leader -- Trust window cleared.')
    end
    P.watch_players, P.watch_lead = n, lead
    -- v4.50: forget fast-assist mobs older than a minute
    for id, t in pairs(P.fast_last) do if now - t > 60 then P.fast_last[id] = nil end end
    -- v4.50: leader's entity ID for fast assist
    local L = leader_name()
    local lm = L and member(L)
    P.leader_id = lm and lm.id or nil
    pcall(leader_watch, L, now)   -- v5.05
end

-- ---------------------------------------------------------------------------
-- v4.50: FAST ASSIST. An aa fight member used to wait for ASSIST mode to see
-- the mob as the party's <bt>, then /target <bt>, wait 1s, face, wait, attack
-- -- once per loop pass. Now the moment the leader acts on a mob (Provoke,
-- /ra, melee, WS, spell) or a mob acts on anyone in the party, the member
-- targets that mob and attacks.
-- ---------------------------------------------------------------------------
-- v5.48: ENGAGE TRACE per leader's mob (what fast assist tried, and what the
-- game said). 11-23 21:35-21:47 (v5.47 both sides): Myth stood idle 18.5-19.9s
-- next to 5 of 11 bats with 0 target give-ups, so the v5.47 cause was not it;
-- Myth's own log isn't reachable, so the member now reports it (ENGAGE-STUCK).
local function fe_trace(mob_id)
    local f = P.fe
    if not f or f.id ~= mob_id then
        f = {id = mob_id, t0 = os.clock(), calls = 0, skips = 0, atk = 0, asst = 0, pk = 0, tpk = 0, why = '-', msg = nil}
        P.fe = f
    end
    return f
end
local function fe_cursor_wait(mob_id, n)
    local t
    for _ = 1, n do
        coroutine.sleep(0.1)
        t = windower.ffxi.get_mob_by_target('t')
        if t and t.id == mob_id then return t end
    end
    return t
end
-- v5.52: engage by packet (outgoing 0x01A category 0x02 'Engage'), the packet the
-- client itself sends for /attack on. Used when /attack on with the cursor on
-- the leader's mob didn't take (11-23 ENGAGE-STUCK: "f4/2/2/2" -- cursor on the
-- bat, /attack on x2, still idle; the /assist fallback then put the cursor on
-- the wrong bat).
local function engage_packet(m)
    if not m or not m.id or not m.index or opt('engage_packet') == false then return false end
    if aa_stale_loop and aa_stale_loop() then return false end
    local ok = pcall(function()
        local packets = require('packets')
        packets.inject(packets.new('outgoing', 0x01A, {
            ['Target']       = m.id,
            ['Target Index'] = m.index,
            ['Category']     = 0x02,   -- Engage
            ['Param']        = 0,
        }))
    end)
    return ok
end
-- v5.52: wait up to secs for us to be engaged on mob_id (true) or not
local function wait_engaged(mob_id, secs)
    local t0 = os.clock()
    while os.clock() - t0 < secs do
        coroutine.sleep(0.1)
        local p, t = me(), windower.ffxi.get_mob_by_target('t')
        if p and p.status == 1 and t and t.id == mob_id then return true end
        if p and p.status ~= 0 and p.status ~= 1 then return false end
    end
    return false
end
local function fast_engage(mob_id, why, live)   -- v5.02: live = the leader's live mob
    -- v5.02: a fast engage that never finished doesn't block the next one
    if P.engaging and os.clock() - (P.engaging_at or 0) > 3 then P.engaging = false end
    if P.engaging or engaged() then return end
    local last = P.fast_last[mob_id]
    if last and os.clock() - last < (live and 1.5 or 3) then return end
    P.fast_last[mob_id] = os.clock()
    P.engaging, P.engaging_at = true, os.clock()
    coroutine.schedule(function()
        local f = fe_trace(mob_id)
        f.calls = f.calls + 1
        local m = windower.ffxi.get_mob_by_id(mob_id)
        if m and m.spawn_type == 16 and m.hpp and m.hpp > 0 and m.valid_target and not engaged() then
            local t = windower.ffxi.get_mob_by_target('t')
            if not t or t.id ~= mob_id then
                -- v5.48: the target packet already missed this mob, or /attack on
                -- went out twice and we're still idle: the game's own /assist
                -- <leader> (puts the cursor on the leader's target natively)
                local lead = P.follow
                -- v5.78: DIRECT ENGAGE. 11-30 09:14-09:50 ENGAGE-STUCK from Myth
                -- (v5.77): "f4/3/1/3/0 assist:on Locus Dire Bat" / "assist:no
                -- cursor" -- after one target-packet miss every try was /assist,
                -- and /assist put the cursor on another bat of the pack or on
                -- nothing. The engage packet names the mob by ID, so it needs no
                -- cursor: after a miss it goes first (twice per mob), then
                -- /assist and the target packet take turns.
                if f.skips >= 1 and f.pk < 2 and opt('engage_packet') ~= false and opt('engage_direct') ~= false
                   and engage_packet(m) then
                    f.pk = f.pk + 1
                    if wait_engaged(mob_id, 1.5) then
                        f.atk_at = os.clock()
                        say(string.format('FAST-ASSIST >>>> %s (%s, engage packet -- the target packet missed).',
                            tostring(m.name), why))
                        P.engaging = false
                        return
                    end
                    f.why = 'engage packet: still idle'
                    t = windower.ffxi.get_mob_by_target('t')
                elseif lead and opt('assist_fallback') ~= false and (f.skips >= 1 or f.atk >= 2) and f.asst < f.tpk then
                    f.asst = f.asst + 1
                    send('input /assist ' .. lead)
                    t = fe_cursor_wait(mob_id, 12)
                    if not (t and t.id == mob_id) then
                        f.why = 'assist:' .. (t and t.id and ('on ' .. tostring(t.name)) or 'no cursor')
                    end
                elseif set_target then
                    -- v5.02: the leader's live mob skips the post-kill quiet window
                    f.tpk = f.tpk + 1
                    if set_target(mob_id, live and true or nil) == false then f.why = 'set_target refused' end
                    t = fe_cursor_wait(mob_id, 8)
                end
            end
            m = windower.ffxi.get_mob_by_id(mob_id)
            if t and t.id == mob_id and m and m.hpp and m.hpp > 0 and not engaged() then
                if face then face('f') end
                coroutine.sleep(0.15)
                send('input /attack on')
                f.atk, f.atk_at = f.atk + 1, os.clock()
                say(string.format('FAST-ASSIST >>>> %s (%s%s).', tostring(m.name), why,
                    f.asst > 0 and ', via /assist' or ''))
                -- v5.52: still idle 1.2s after /attack on with the cursor on it ->
                -- engage packet once (before the /assist fallback moves the cursor)
                if not wait_engaged(mob_id, 1.2) then
                    local p2, t2 = me(), windower.ffxi.get_mob_by_target('t')
                    m = windower.ffxi.get_mob_by_id(mob_id)
                    if p2 and p2.status == 0 and t2 and t2.id == mob_id and m and (m.hpp or 0) > 0
                       and f.pk < 2 and engage_packet(m) then
                        f.pk = f.pk + 1
                        local took = wait_engaged(mob_id, 1.0)
                        say(string.format('FAST-ASSIST: /attack on didn\'t take in 1.2s -- engage packet sent (%s).',
                            took and 'engaged' or 'still idle'))
                    end
                end
            else
                f.skips = f.skips + 1
                if f.why == '-' then
                    f.why = (t and t.id) and ('cursor on ' .. tostring(t.name)) or 'no cursor'
                end
                dbg('FAST-ASSIST skipped ' .. tostring(mob_id) .. ' (' .. f.why .. ').')
            end
        elseif m and m.hpp and m.hpp > 0 and not m.valid_target then
            f.why = 'not valid_target'
        end
        P.engaging = false
    end, 0)
end

-- v5.00: FAST SWITCH. Still engaged on the mob that just died (the game takes a
-- moment to drop you) when the leader hits the next one: switch to it while
-- engaged, the way the leader's hot switch does, instead of waiting to go idle.
-- Never switches away from a live mob.
local function corpse_switch(mob_id, why)
    if P.engaging then return end
    local t = windower.ffxi.get_mob_by_target('t')
    if t and t.id == mob_id then return end
    if t and t.spawn_type == 16 and (t.hpp or 0) > 0 then return end   -- still fighting a live mob
    local now = os.clock()
    local last = P.fast_last[mob_id]
    if last and now - last < 2 then return end
    P.fast_last[mob_id] = now
    local m = windower.ffxi.get_mob_by_id(mob_id)
    if not m or m.spawn_type ~= 16 or not m.valid_target or not m.hpp or m.hpp <= 0 then return end
    if not (engaged_switch and engaged_switch(m)) then return end
    say(string.format('FAST-SWITCH >>>> %s (%s, off the last kill).', tostring(m.name), why))
    if opt('switch_verify') == false then return end
    -- v5.52: watch the switch go through, like the leader's hot switch (v5.00:
    -- most switches "missed" because the game dropped us out of attack with the
    -- cursor already on the new mob). 11-23 22:33-22:49: Myth engaged on the
    -- corpse at the kill, idle 4s later, on the next bat 5-7s after Shadow.
    -- Dropped out with the cursor on it -> /attack on at once; still engaged on
    -- the corpse after 0.35s -> switch once more; idle with the cursor
    -- elsewhere -> hand over to fast assist right away.
    P.engaging, P.engaging_at = true, os.clock()
    coroutine.schedule(function()
        local st = {t0 = os.clock()}
        -- one look, never yields (pcall in Lua 5.1 can't hold a sleep); true = finished
        local function step()
            local p, t = me(), windower.ffxi.get_mob_by_target('t')
            local mm = windower.ffxi.get_mob_by_id(mob_id)
            if not mm or (mm.hpp or 0) <= 0 then st.why = 'mob gone'; return true end
            if not p then st.why = 'no player'; return true end
            local el = os.clock() - st.t0
            -- on it: keep watching ~1.2s, the game's drop-out comes 0.5-1s after the switch
            if p.status == 1 and t and t.id == mob_id then st.seen = st.seen or el; return el >= 1.2 end
            if p.status == 0 and t and t.id == mob_id and not st.attacked then
                st.attacked = el
                send('input /attack on')
            elseif p.status == 0 and (not t or t.id ~= mob_id) and el >= 0.3 then
                st.why = 'idle, cursor ' .. (t and t.id and ('on ' .. tostring(t.name)) or 'off'); return true
            elseif p.status == 1 and (not t or t.id ~= mob_id) and not st.resent and el >= 0.35 then
                st.resent = true
                engaged_switch(mm)
            end
            return false
        end
        while true do
            coroutine.sleep(0.1)
            local okc, done = pcall(step)
            if not okc then st.why = 'error: ' .. tostring(done); break end
            if done then break end
            if os.clock() - st.t0 >= 1.6 + (st.attacked and 1.2 or 0) then st.why = st.why or 'timed out'; break end
        end
        do
            local p, t = me(), windower.ffxi.get_mob_by_target('t')
            st.ok = (p and p.status == 1 and t and t.id == mob_id) and true or false
        end
        local extra = (st.attacked and string.format(' (dropped out of attack -- /attack on after %.1fs)', st.attacked) or '') ..
                      (st.resent and ' (switch sent twice)' or '')
        if st.ok then
            dbg(string.format('FAST-SWITCH-OK: on %s (watched %.1fs)%s.', tostring(m.name), os.clock() - st.t0, extra))
        else
            dbg(string.format('FAST-SWITCH-MISS: %s%s -- fast assist takes over.', tostring(st.why or '?'), extra))
            P.fast_last[mob_id] = nil   -- fast assist may go at once
        end
        P.engaging = false
    end, 0)
end
-- v5.00: the leader's mob is ours to join for LEAD_MOB_KEEP s after the leader acts on it
LEAD_MOB_KEEP = 20
local function lead_mob_ok(m)
    if not m or m.spawn_type ~= 16 or not m.valid_target or not m.hpp or m.hpp <= 0 then return false end
    if not m.distance or m.distance > 625 then return false end   -- 25y
    if m.claim_id and m.claim_id ~= 0 then
        for _, x in ipairs(members()) do if x.id == m.claim_id then return true end end
        return false
    end
    return true
end
-- v5.88: the leader's MAIN target (its <t>, from the party list), never a mob
-- it only acted on through <st> (Mark, 2026-11-30: "make sure that players in a
-- group ALWAYS target the mob the leader is targetting, and don't take into
-- account the ST target when provoking another mob, but just the main
-- target"). engaged = only while the leader is engaged.
-- v5.94: SUB-TARGET FILTER. Mark, 12-05: "when leader does an ST (blue arrow)
-- target, the other players should not switch target to that mob." While the
-- leader picks / uses <st>, its target in the party list moves to that mob,
-- so members followed it. Now a new mob at the leader's target only becomes
-- its main target when (1) the old one is dead / gone / out of reach, or
-- (2) the leader's melee round or weapon skill lands on it (those only go to
-- the real <t>), or (3) it stays the leader's target LEAD_ST_CONFIRM s. Until
-- then members stay on the old main target. P.lm = {id, at, pend, pend_at,
-- hit_id, hit_at}.
LEAD_ST_CONFIRM = 5
P.lm = P.lm or {}
function P.lm_pick(lmob, engaged)
    if not lmob or (lmob.target_index or 0) == 0 then return nil end
    if engaged and lmob.status ~= 1 then return nil end
    local raw = windower.ffxi.get_mob_by_index(lmob.target_index)
    if not (raw and raw.id and raw.spawn_type == 16 and (raw.hpp or 0) > 0) then raw = nil end
    local L, now = P.lm, os.clock()
    local conf = L.id and windower.ffxi.get_mob_by_id(L.id)
    local conf_live = conf and conf.spawn_type == 16 and (conf.hpp or 0) > 0 and conf.valid_target ~= false
        and (conf.distance or 0) <= 625 and now - (L.at or 0) <= LEAD_MOB_KEEP
    if not raw then return conf_live and conf or nil end   -- <st> on a player / NPC
    if raw.id == L.id then L.at, L.pend = now, nil; return raw end
    if not conf_live or (L.hit_id == raw.id and now - (L.hit_at or 0) < 10)
       or (L.pend == raw.id and now - (L.pend_at or now) >= LEAD_ST_CONFIRM) then
        L.id, L.at, L.pend = raw.id, now, nil
        return raw
    end
    if L.pend ~= raw.id then
        L.pend, L.pend_at = raw.id, now
        dbg(string.format('leader target moved to %s (%s) -- sub-target? staying on %s until its melee / WS lands there or %ds.',
            tostring(raw.name), tostring(raw.id), tostring(conf.name), LEAD_ST_CONFIRM))
    end
    L.at = now
    return conf
end
function P.leader_main(engaged)   -- a P field: the chunk is at Lua's 200-local limit
    local lmem = P.follow and member(P.follow)
    return P.lm_pick(lmem and lmem.mob, engaged)
end
-- v5.94: the party leader's main target for autoattack.lua (ASSIST priority)
function aa_leader_main(engaged)
    local pt = windower.ffxi.get_party()
    local lid = pt and pt.party1_leader
    local pl = windower.ffxi.get_player()
    if not lid or (pl and pl.id == lid) then return nil end
    return P.lm_pick(windower.ffxi.get_mob_by_id(lid), engaged)
end
-- v5.94: the leader's melee rounds and weapon skills mark its real main target
windower.register_event('action', function(act)
    if not act or (act.category ~= 1 and act.category ~= 3) then return end
    local now = os.clock()
    if now >= (P.lm_lid_at or 0) then
        P.lm_lid_at = now + 2
        local pt = windower.ffxi.get_party()
        P.lm_lid = pt and pt.party1_leader
    end
    if act.actor_id ~= P.lm_lid and act.actor_id ~= P.leader_id then return end
    local t1 = act.targets and act.targets[1]
    if t1 and t1.id then P.lm.hit_id, P.lm.hit_at = t1.id, now end
end)
local function lead_mob_watch()
    local now = os.clock()
    if now < (P.lead_watch_at or 0) then return end
    P.lead_watch_at = now + 0.25
    if not P.follow_fight or not aa_running() or aa_get_mode() ~= 'assist' then
        P.lw_why = not P.follow_fight and 'not aa fight' or (not aa_running() and 'AA off' or 'mode ' .. tostring(aa_get_mode()))
        return
    end
    -- v5.02: the leader's own target (engaged), the moment it changes
    local lmem = P.follow and member(P.follow)
    local lmob = lmem and lmem.mob
    if lmob and lmob.status == 1 and (lmob.target_index or 0) > 0 then
        local tm = P.lm_pick(lmob, true)   -- v5.94: never the leader's <st> mob
        if tm and tm.id and tm.id ~= P.lead_mob and lead_mob_ok(tm) then
            P.lead_mob, P.lead_mob_at = tm.id, now
        elseif tm and tm.id == P.lead_mob then
            P.lead_mob_at = now
        end
    end
    if not P.lead_mob or now - (P.lead_mob_at or 0) > LEAD_MOB_KEEP then
        P.lw_why = P.lead_mob and 'lead mob stale' or 'no lead mob'
        return
    end
    local p = me()
    if not p then return end
    local m = windower.ffxi.get_mob_by_id(P.lead_mob)
    if not lead_mob_ok(m) then
        P.lw_why = 'lead mob not ok (' .. (not m and 'gone' or (m.claim_id and m.claim_id ~= 0 and 'claim ' .. tostring(m.claim_id) or 'dist/hp')) .. ')'
        P.lead_mob = nil
        return
    end
    P.lw_why = 'ok'

    if p.status == 0 then fast_engage(P.lead_mob, "leader's mob", true)
    elseif p.status == 1 then
        -- v5.88: on a LIVE mob that isn't the leader's main target -> switch to the
        -- leader's (corpse_switch only leaves a dead one)
        local t = windower.ffxi.get_mob_by_target('t')
        local main = P.leader_main(true)
        if t and t.id and t.id ~= P.lead_mob and t.spawn_type == 16 and (t.hpp or 0) > 0
           and main and main.id == P.lead_mob then
            if now - (P.main_sw_at or 0) >= 2 and not P.engaging and engaged_switch and engaged_switch(m) then
                P.main_sw_at = now
                say(string.format("LEADER-TARGET >>>> %s (the leader's main target; was on %s).",
                    tostring(m.name), tostring(t.name)))
            end
        else
            corpse_switch(P.lead_mob, "leader's mob")
        end
    end
end

-- v5.48: ENGAGE-STUCK. aa fight member, idle while the leader has been
-- engaged on its mob for STUCK_SECS: say what fast assist saw (local log +
-- one "aa~g e stuck ..." line to the leader, max one per mob / 15s) and
-- try the game's /assist <leader> right away.
STUCK_SECS = 6
local function stuck_watch()
    local now = os.clock()
    if now < (P.stuck_at or 0) then return end
    P.stuck_at = now + 0.5
    if not P.follow_fight or not P.follow or i_lead() then P.W = nil; return end
    if not aa_running() or aa_get_mode() ~= 'assist' then P.W = nil; return end
    local lm = member(P.follow)
    local lmob = lm and lm.mob
    if not lmob or lmob.status ~= 1 or (lmob.target_index or 0) == 0 then P.W = nil; return end
    local W = P.W
    -- v5.78: keyed by the mob's ID (the bats respawn on the same index) and
    -- timed from when we were last engaged: 11-30 09:36 / 09:39 reported "48s" /
    -- "52s" idle for Myth, who had been swinging the whole time
    local _tm = windower.ffxi.get_mob_by_index(lmob.target_index)
    local _tid = _tm and _tm.id
    if not W or W.idx ~= lmob.target_index or W.id ~= _tid then
        W = {idx = lmob.target_index, id = _tid, t0 = now, rep = false}
        P.W = W
    end
    local p = me()
    if not p then return end
    if p.status == 1 then W.idle = nil; return end
    W.idle = W.idle or now
    local idle_for = now - math.max(W.t0, W.idle)
    if W.rep or idle_for < STUCK_SECS then return end
    if p.vitals and p.vitals.hp == 0 then return end
    W.rep = true
    local mob = windower.ffxi.get_mob_by_index(W.idx)
    if not mob or not mob.id or (mob.hpp or 0) <= 0 then return end
    local f = (P.fe and P.fe.id == mob.id) and P.fe or nil
    local t = windower.ffxi.get_mob_by_target('t')
    local bt = windower.ffxi.get_mob_by_target('bt')
    local d = mob.distance and math.sqrt(mob.distance) or -1
    local blk = aa_mob_blocked and aa_mob_blocked(mob.id) or 0
    local q = math.max(0, (target_quiet_until or 0) - now)
    local beat = now - (aa_loop_beat or now)
    -- short form for the party line (110 chars max for the whole line)
    local short = string.format('%.0fs %.1fy s%d f%d/%d/%d/%d/%d %s|%s|t%s bt%s q%.0f b%.0f L%.0f %s',
        idle_for, d, p.status or -1, f and f.calls or 0, f and f.skips or 0, f and f.atk or 0, f and f.asst or 0, f and f.pk or 0,
        f and f.why or '-', tostring(P.lw_why or '-'),
        (t and t.id == mob.id) and '=' or (t and t.id and 'x' or '0'),
        (bt and bt.id == mob.id) and '=' or (bt and bt.id and 'x' or '0'),
        q, blk, beat, (f and f.msg) and f.msg:sub(1, 24) or '')
    say(string.format('ENGAGE-STUCK: idle %.0fs (status ' .. tostring(p.status) .. ') while %s fights %s (%.1fy, id %s) -- fast assist calls %d, skipped %d, ' ..
        '/attack on %d, /assist %d, engage packet %d, last: %s; lead watch: %s; cursor %s; <bt> %s; quiet %.1fs; blocked %.0fs; main loop %.1fs ago%s. Trying again (leader %s).',
        idle_for, P.follow, tostring(mob.name), d, tostring(mob.id), f and f.calls or 0, f and f.skips or 0,
        f and f.atk or 0, f and f.asst or 0, f and f.pk or 0, f and f.why or '-', tostring(P.lw_why or '-'),
        t and (tostring(t.name) .. ' ' .. tostring(t.id)) or 'none', bt and (tostring(bt.name) .. ' ' .. tostring(bt.id)) or 'none',
        q, blk, beat, (f and f.msg) and ('; game said "' .. f.msg .. '"') or '', P.follow))
    if pstat_event then pcall(pstat_event, 'stuck', short) end
    -- force the native path now
    local ff = fe_trace(mob.id)
    if ff.skips < 1 then ff.skips = 1 end
    P.fast_last[mob.id] = nil
    P.engaging = false
    fast_engage(mob.id, 'stuck ' .. math.floor(idle_for) .. 's', true)
end
-- v5.48: what the game answered to our /attack on (3s after it)
windower.register_event('incoming text', function(original)
    local f = P.fe
    if not f or not f.atk_at or os.clock() - f.atk_at > 3 or type(original) ~= 'string' then return end
    local low = original:lower()
    if low:find('cannot attack', 1, true) or low:find('unable to', 1, true) or low:find('out of range', 1, true)
       or low:find('too far', 1, true) or low:find('cannot see', 1, true) or low:find('you cannot', 1, true) then
        f.msg = original:gsub('%c', ''):gsub('^%s+', ''):sub(1, 60)
    end
end)

-- v5.47: true when mob_id is the leader's mob this aa fight member is joining
-- (seen within LEAD_MOB_KEEP s). autoattack.lua never blocks it (aa_block_mob /
-- set_target): 11-23 a 20s target give-up on it kept Myth idle ~20s a bat.
function aa_lead_mob_is(mob_id)
    if not mob_id or not P.follow_fight or not P.lead_mob or P.lead_mob ~= mob_id then return false end
    if os.clock() - (P.lead_mob_at or 0) > LEAD_MOB_KEEP then return false end
    return (aa_running and aa_running() and aa_get_mode and aa_get_mode() == 'assist') and true or false
end

windower.register_event('action', function(act)
    if not P.follow_fight or not act or not act.actor_id or not act.targets then return end
    if not aa_running() or aa_get_mode() ~= 'assist' then return end
    local p = me()
    if not p or (p.status ~= 0 and p.status ~= 1) then return end
    local cat = act.category
    if cat == 7 or cat == 8 or cat == 9 or cat == 12 then return end  -- "begins" (no hit yet)
    local t1 = act.targets[1]
    local tid = t1 and t1.id
    if not tid then return end
    if P.leader_id and act.actor_id == P.leader_id then
        -- v5.88: the leader Provoking / pulling another mob through <st> is not a
        -- new target -- only its main target counts
        local main = P.leader_main(false)
        if main and main.id ~= tid then
            if P.st_said ~= tid then
                P.st_said = tid
                dbg('leader acted on ' .. tostring(tid) .. ' (not its main target ' .. tostring(main.name) .. ' ' ..
                    tostring(main.id) .. ') -- staying on the main target.')
            end
            return
        end
        local m = windower.ffxi.get_mob_by_id(tid)
        if m and m.spawn_type == 16 and (m.hpp or 0) > 0 then
            P.lead_mob, P.lead_mob_at = tid, os.clock()   -- v5.00
            if p.status == 0 then fast_engage(tid, 'leader on it') else corpse_switch(tid, 'leader on it') end
        end
        return
    end
    -- a mob acting on someone in the party (you, a player or a Trust)
    local am = windower.ffxi.get_mob_by_id(act.actor_id)
    -- v5.88: while the leader is engaged on its main target, that one comes first
    local main = am and am.spawn_type == 16 and P.leader_main(true)
    if main and main.id ~= act.actor_id then
        if p.status == 0 and lead_mob_ok(main) then fast_engage(main.id, "leader's main target", true) end
        return
    end
    if am and am.spawn_type == 16 then
        for _, mb in ipairs(members()) do
            if mb.id == tid then
                if am.claim_id == 0 or (function()
                        for _, x in ipairs(members()) do if x.id == am.claim_id then return true end end
                        return false end)() then
                    if p.status == 0 then fast_engage(act.actor_id, 'on ' .. mb.name)
                    else corpse_switch(act.actor_id, 'on ' .. mb.name) end   -- v5.00
                end
                return
            end
        end
    end
end)

-- v5.76: ALLIANCE WATCH (every 2s). In an alliance: say so once; while AA is
-- running or busy (invite etc.), the alliance leader breaks it up / a party
-- leader leaves it (max 3 tries, then a warning every 5 min). When it is gone,
-- friends who were in the other party are told how to join properly.
local function alliance_watch()
    local now = os.clock()
    if now < (P.al_watch_at or 0) then return end
    P.al_watch_at = now + 2
    if opt('no_alliance') == false then return end
    local st = alliance_state()
    if not st.on then
        if P.al_seen then
            say('ALLIANCE: gone -- party only again.')
            for _, n in ipairs(P.al_friends or {}) do
                if not member(n) and is_friend(n) then
                    tell(n, '[AA] ' .. my_name() .. ': alliance broken up (no Trusts in an alliance). Drop your Trusts, then send "aa invite me" to join the party.')
                end
            end
            P.al_seen, P.al_friends, P.al_tries, P.al_warn = nil, nil, 0, nil
        end
        return
    end
    if not P.al_seen then
        P.al_seen, P.al_tries = now, 0
        P.al_friends = st.players
        local late = P.inv_stale and now - P.inv_stale.t < 900 and P.inv_stale.name or nil
        say('ALLIANCE: my party is in an alliance' .. (#st.others > 0 and (' with ' .. table.concat(st.others, ', ')) or '') ..
            (st.al_lead and ' (I am the alliance leader)' or '') ..
            (late and (' -- probably ' .. late .. ' accepting the timed-out invite') or '') .. '. No Trusts can be called in an alliance.')
    end
    if not (st.al_lead or i_lead()) then return end   -- a member can't fix it: the leaders' AAs do
    if not (aa_running() or P.busy) then return end
    if (P.al_tries or 0) >= 3 then
        if now - (P.al_warn or -1e9) > 300 then
            P.al_warn = now
            say('ALLIANCE: still in an alliance after 3 tries -- /acmd breakup (alliance leader) or /acmd leave (party leader) by hand.')
        end
        return
    end
    alliance_break(st, 'no alliances while farming')
end
-- v5.76: autoattack.lua calls this on "You cannot use Trust magic unless you
-- are solo or the party leader."
function aa_party_trust_refused()
    local now = os.clock()
    if now - (P.tr_at or -100) < 15 then return end
    P.tr_at = now
    if opt('no_alliance') == false then return end
    local st = alliance_state()
    if st.on or st.weak then
        P.al_next, P.al_tries = 0, 0
        if not alliance_break(st, 'the game refused Trust magic -- my party is in an alliance') then
            say('TRUSTS: the game refused Trust magic -- my party is in an alliance and ' .. tostring(leader_name()) ..
                ' (party leader) or the alliance leader has to /acmd breakup.')
        end
        if aa_trust_reset then pcall(aa_trust_reset) end
    elseif not i_lead() then
        say('TRUSTS: the game refused Trust magic -- ' .. tostring(leader_name()) .. ' is the party leader, not me.')
    else
        say('TRUSTS: the game refused Trust magic ("solo or the party leader"), but the party list shows me as leader and no alliance -- check the party window.')
    end
end

windower.register_event('prerender', function()
    watch_party()
    alliance_watch()   -- v5.76
    stack_watch()   -- v4.75
    lead_mob_watch()   -- v5.00
    stuck_watch()      -- v5.48
    if P.stack or P.follow or P.running then move_tick() end
    if gsc_watch then pcall(gsc_watch) end   -- v4.90: job / weapon change -> profile
end)

-- v5.02: STACK AFTER EVERY KILL (Mark, 2026-11-21: "when in 'aa fight', do a
-- stack after every kill, because players are sometimes getting seperated").
-- aa fight members only; the leader keeps its fight spot (anchor).
local function fight_stack(why, maxd)
    if not P.follow_fight or not P.follow or P.stack or not aa_running() then return false end
    if mv and mv.active then return false end
    if i_lead() then return false end
    local p = me()
    if not p or p.status == 2 or p.status == 3 or p.status == 33 then return false end
    local d = dist_to_name(P.follow)
    if not d or d <= opt('stack_kill_min') or d > (maxd or opt('stack_kill_max')) then return false end
    P.restacks = (P.restacks or 0) + 1
    say(string.format('STACK: %s -- %.1fy from %s, stacking (%d this session).', why, d, P.follow, P.restacks))
    P.stack = {name = P.follow, deadline = os.clock() + opt('stack_timeout'), engaged_ok = true}
    return true
end
function aa_party_on_kill(dead_id)
    if opt('stack_after_kill') == false or not P.follow_fight then return end
    local t = windower.ffxi.get_mob_by_target('t')
    if not ((t and t.id == dead_id) or P.lead_mob == dead_id) then return end   -- not our fight
    local g = P.gen
    coroutine.schedule(function()   -- after the fast switch / hot switch has gone out
        if P.gen == g then fight_stack('after the kill') end
    end, 0.6)
end
function aa_party_on_oor(mob_id)
    if opt('stack_on_oor') == false or not P.follow_fight or not engaged() then return end
    local now = os.clock()
    if now - (P.oor_stack_at or -100) < 5 then return end
    if fight_stack('melee out of range', opt('restack_max')) then P.oor_stack_at = now end
end
-- v5.02: Level Sync wore off (11-21: EP per kill fell ~27% when the designee left)
windower.register_event('incoming text', function(original)
    if not original or not original:find('Level Sync effect wears off', 1, true) then return end
    if not has_players() then return end
    info_msg('LEVEL SYNC is off -- EP per kill is lower without it (11-21: about 470 -> 340). ' ..
             'Party leader: "aa sync <name>" syncs to that member (pick the lowest master level).')
end)

-- v9.73 (Mark, 12-31 04:39: "when a reload or update is done on Autoattack, the previous action / mode
-- should be kept. I as in 'aa fight' mode and when the update came it kicked me into my early mode"):
-- every unload (a plain //lua r autoattack too, not only aa reload / aa update) saves the mode, the
-- fight spot and aa fight following; the reloaded AA carries on (same zone, within 2 minutes)
windower.register_event('unload', function()
    local fresh = false
    local f = io.open(RESUME_FILE, 'r')
    if f then
        local t = tonumber((f:read('*l') or ''):match('^(%d+)'))
        f:close()
        fresh = t ~= nil and os.time() - t < 10   -- aa reload / aa update saved it a moment ago
    end
    if not fresh then pcall(save_resume) end
    run_stop()
end)

-- v4.60: just reloaded by "aa reload"? Answer whoever asked (within 2 minutes).
do
    local f = io.open(RELOAD_FILE, 'r')
    if f then
        local line = f:read('*l') or ''
        f:close()
        os.remove(RELOAD_FILE)
        local src, sender, t, from = line:match('^(%a+)\t([^\t]*)\t(%d+)\t?([^\t]*)')
        t = tonumber(t)
        -- v4.65: keep it for autoattack.lua's safe start (rollback if the rest fails to load)
        if src then AA_RELOAD_NOTE = {src = src, sender = sender, t = t, from = from} end
        if src and t and os.time() - t <= 120 then
            coroutine.schedule(function()
                for _ = 1, 30 do
                    if my_name() ~= '' then break end
                    coroutine.sleep(1)
                end
                if my_name() == '' then return end
                resume_after_reload()   -- v4.82
                local ctx = {src = src, sender = (sender ~= '' and sender) or nil}
                local now_v = tostring(_addon.version)
                if from and from ~= '' and from ~= now_v then   -- v4.62: after aa update
                    reply(ctx, my_name() .. ': updated and reloaded -- AutoAttack v' .. now_v .. ' (was v' .. from .. ')')
                else
                    reply(ctx, my_name() .. ': reloaded -- AutoAttack v' .. now_v)
                end
            end, 2)
        end
    else   -- v9.73: a plain reload (no aa reload note): carry on all the same
        coroutine.schedule(function()
            for _ = 1, 30 do
                if my_name() ~= '' then break end
                coroutine.sleep(1)
            end
            if my_name() ~= '' then resume_after_reload() end
        end, 2)
    end
end

-- v4.91: a teammate's "aa~g" party line is dropped as a packet (0x017), so the
-- game never prints it. v4.90 hid them with 'incoming text', which worked for
-- your own lines but not for teammates' (Mark, 11-20 23:52: Myth's and
-- Scrach's "aa~g p ..." showed in Shadow's chat). The line is handled here.
P.gsc_took = P.gsc_took or {}
windower.register_event('incoming chunk', function(id, data)
    if id ~= 0x017 or not data or #data < 0x18 or data:byte(5) ~= 4 then return end   -- 4 = party
    local msg = data:sub(0x18):match('^[^%z]*') or ''
    if msg:lower():find('^aa~f%s') then   -- v6.30: follow mirror lines
        local fname = data:sub(9, 0x17):match('^[%w]+')
        if fname and P.follow == fname and is_friend(fname) and member(fname) then
            local text = clean(msg)
            coroutine.schedule(function() P.fm_line(fname, text) end, 0)
        end
        return true   -- never shown
    end
    if not msg:lower():find('^aa~g%s') then return end
    local name = data:sub(9, 0x17):match('^[%w]+')
    if name and is_friend(name) and member(name) and gsc_proto then
        local text = clean(msg)
        local now = os.clock()
        for k, t in pairs(P.gsc_took) do if now - t > 10 then P.gsc_took[k] = nil end end
        P.gsc_took[name .. '|' .. text] = now
        coroutine.schedule(function()
            local ok, err = pcall(gsc_proto, name, text)
            if not ok then dbg('aa~g from ' .. name .. ' failed: ' .. tostring(err)) end
        end, 0)
    end
    return true   -- never shown
end)

-- v4.90: keep the group skillchain's party lines ("aa~g ...") out of the chat
-- window -- 13 = a party member's line, 5 = your own (res/chat.lua)
windower.register_event('incoming text', function(original, modified, mode)
    if mode ~= 13 and mode ~= 5 then return end
    local s = clean(original)
    if s:find('^%([%a]+%)%s*[Aa][Aa]~[GgFf]%s') then return true end
end)

-- v6.30: FOLLOW MIRROR, follower side (lines from the player I follow).
-- "aa~f u/p" = a click + menu (nav.lua aa_follow_mirror); "aa~f b <what>" =
-- sneak / invis / mount / dismount (Mark, 12-18: "same with sneak / invis, if
-- the leader puts that one, summons a mount, or releases a mount").
function P.fm_line(sender, text)
    local what = text:match('^aa~f b (.+)$')
    if what then
        local cmd = ({sneak = 'aa sneak', invis = 'aa invis', ['sneak invis'] = 'aa sneak invis',
                      mount = 'aa mount', dismount = 'aa dismount'})[what]
        if not cmd then return end
        say('FOLLOW: ' .. sender .. ' -- ' .. what .. ' too.')
        handle_command({src = 'local', sender = my_name(), self = true}, cmd)
        return
    end
    if aa_follow_mirror then aa_follow_mirror(sender, text) end
end
-- leader side: my own sneak / invisible / mount, told to whoever follows me
P.fm_buf = {}
function P.fm_buff(what)
    if P.follow or not has_players() then return end
    local cfg = AA_CFG and AA_CFG.nav
    if type(cfg) == 'table' and cfg.follow_mirror == false then return end
    if what == 'sneak' or what == 'invis' then
        P.fm_buf[what] = true
        if P.fm_buf.pending then return end
        P.fm_buf.pending = true
        coroutine.schedule(function()
            local w = (P.fm_buf.sneak and P.fm_buf.invis) and 'sneak invis' or (P.fm_buf.sneak and 'sneak' or 'invis')
            P.fm_buf = {}
            party_say('aa~f b ' .. w)
        end, 2.5)
    else
        party_say('aa~f b ' .. what)
    end
end
windower.register_event('gain buff', function(id)
    if id == 71 then P.fm_buff('sneak') elseif id == 69 then P.fm_buff('invis')
    elseif id == 252 then P.fm_buff('mount') end
end)
windower.register_event('lose buff', function(id)
    if id == 252 then P.fm_buff('dismount') end
end)

-- v6.33: nav.lua aa trade to a player: the receiver accepts trades from friends
function aa_is_friend(name) return is_friend(name) end

return P
