# AutoAttack for Windower 4 (Final Fantasy XI)

AutoAttack is a Windower 4 Lua addon that runs your character's fight loop for you: it can assist your party's target or pull mobs on its own, then keeps your weapon skills, job abilities, spells, healing, food and EXP/CP rings going while you fight.

Current version: **10.34** (see the changelog block at the bottom of `autoattack.lua`).

> **Read this first.** Automating gameplay may be against the game's Terms of Service. You use this addon at your own risk. The authors are not responsible for warnings, suspensions or lost items.

---

## Contents

1. [Requirements](#requirements)
2. [Installation & updates](#installation--updates)
3. [Quick start](#quick-start)
4. [Commands](#commands)
5. [Party commands](#party-commands) (v4.44)
   - [Storing: aa trade](#storing-aa-trade-v549) (v5.49)
   - [Travel: aa nav](#travel-aa-nav) (v5.06)
6. [Modes: ASSIST and PULL](#modes-assist-and-pull)
7. [What the loop does each tick](#what-the-loop-does-each-tick)
8. [Configuration](#configuration)
9. [Job configuration reference](#job-configuration-reference)
10. [Safety systems](#safety-systems)
11. [Debugging](#debugging)
12. [Settings file](#settings-file)
13. [Known limitations](#known-limitations)
14. [Troubleshooting](#troubleshooting)

---

## Requirements

| Requirement | Notes |
|---|---|
| Windower 4 | The addon uses the standard `resources`, `extdata` and `config` libraries that ship with Windower. |
| GearSwap (optional) | Not required. The ring logic assumes GearSwap, if you use it, restores your normal left ring afterwards. |

No other addons are needed. Targeting (since v3.95) and facing (since v3.84) are built in, so SetTarget and Facing are no longer required; leaving them loaded does no harm. To load AutoAttack automatically, add it to your `init.txt` or `scripts/init.txt`, for example:

```
lua load autoattack
alias aa lua c autoattack
```

---

## Installation & updates

### First install

1. Copy the `autoattack` folder into `Windower4\addons\`. The addon file must be `Windower4\addons\autoattack\autoattack.lua`. (The newest release is at https://github.com/thrydwolfvalefor/autoattack: **Code -> Download ZIP**.)
2. In game, run `//lua load autoattack`. The first time, it creates `aa_config.lua` from `aa_config_defaults.lua` and says so in chat.
3. Add the `alias aa lua c autoattack` line above to your Windower `init.txt` if you want to type `//aa`. Otherwise use the long form, `//lua c autoattack <command>`.
4. Open `aa_config.lua` in a text editor and review your settings (see [Configuration](#configuration)). Reload with `//lua r autoattack` after any change. The shipped job tables contain example trusts, spells, ability lists and ring names; change them to match your character before your first run.

### Updating (v4.64 or later)

| Command | What it does |
|---|---|
| `aa update check` / `aa version` | Replies with your version and the newest on GitHub, e.g. `v4.65 (GitHub: v4.66) -- "aa update" to install`. Installs nothing. |
| `aa update` | Downloads the newest release, checks it, backs up your current files to `backups\`, installs it and reloads. Replies `downloaded v<new> -- reloading...`, then `updated and reloaded -- AutoAttack v<new> (was v<old>)`. |
| `aa reload` | Only reloads the files already on the PC (after you edit `aa_config.lua`, for example). Downloads nothing. |
| `aa rollback` | Goes back to the version before the last `aa update` (v4.65+). |

* By `/tell` a command acts on that character; in party chat (`/p aa update`) on every AutoAttack in the party; add `all` (`aa update all`) to do the whole party from a `/tell` or your own `//aa`.
* **Your settings are safe.** `aa update` only replaces `autoattack.lua`, `aa_party.lua`, `aa_config_defaults.lua` and `README.md`. Your `aa_config.lua`, `data\` folder and logs are never touched. New settings use their defaults until you add them yourself: `//aa config new` lists them.
* **Just published?** GitHub can serve the old files for about 5 minutes after a new release. The update checks every file and stops with `try again in a few minutes` if it gets an old one -- nothing is changed.
* **If an update fails** (`update failed -- ...`), nothing was changed. If the new version installs but fails to start, AutoAttack puts the previous version back by itself (v4.65+) and says `v<new> failed to start (...) -- rolled back to v<old>`. Send the error to whoever maintains the release.
* Updates are refused while you're fighting.

---

## Quick start

**Follow a party leader and fight what they fight**

```
//aa assist
```

**Hunt on your own**

```
//aa pull
```

**Stop**

```
//aa stop
```

Only one loop may run at a time. Sending `assist` or `pull` while it is already running prints "Already running ... ignoring start command". Send `stop` first if you want to change modes.

---

## Commands

Commands are entered as `//aa <command>` (with the alias) or `//lua c autoattack <command>`.

| Command | What it does |
|---|---|
| `assist` (alias: `start`) | Starts ASSIST mode. Fights the party leader's mob first, otherwise the closest mob hitting you, otherwise your party's battle target (`<bt>`); faces it and attacks. Never pulls and never uses Provoke. |
| `pull [roam\|home]` | Starts PULL mode. Scans for mobs, pulls them with your configured pull method, and fights. Also joins fights that trusts or party members start. Plain `pull` and `pull home` save where you stand as the home spot and run back to it after every kill (v5.97/5.98); `pull roam` has no home spot, so you can roam while pulling. |
| `stop` | Stops everything at once (v5.31): the fight loop (`/attack off`), aa nav, following / aa fight stacking, a running sequence (invite, retrust ...; not an update) and a warp ring waiting to go off (your ring goes back). |
| `home [clear]` | v5.97: saves where you stand as the fight spot (PULL comes back here after every kill); `clear` = roam until the next `aa pull`. |
| `quiet` | v5.95: like `stop`, but you keep auto-attacking the mob you're engaged on: no job abilities, weapon skills, skillchains, spells, pulling or target changes. Teammates' AAs stop planning weapon skills for you. `assist`, `pull` or `stop` end it. |
| `move [off\|pull\|provoke\|melee\|target\|<yalms>]` | Sets `move_to_target` for this session (no argument = show it). See **move_to_target** below (v4.28). |
| `debug [0\|1\|2]` | Sets the debug level for this session: `0`/`off`, `1`/`release` (minimal), `2`/`dev` (everything, with timing). `debug file [on\|off]` turns the level-2 log file on or off. No argument shows the current setting. See [Debugging](#debugging) (v4.25). |
| `chat [quiet\|full]` | v5.92: `quiet` (default) keeps routine per-fight lines out of the chat window (they still go to the level-2 log file); `full` shows everything as before. No argument toggles. |
| `logdetail [normal\|full]` | v5.92: `normal` (default) leaves the noisiest repeat lines out of the level-2 log; `full` writes everything. |
| `polmem` | v5.92: checks this game's pol.exe memory now and shows it (it is also logged every 30 minutes). |
| `target [packet\|native]` | Shows or sets how the script puts the cursor on a mob (saved per character). `packet` (default) injects the 0x058 target-lock packet. `native` injects nothing: it turns toward the mob and sends the game's own `/targetbnpc` until the cursor is on that mob (`TARGET-NATIVE-OK` / `TARGET-NATIVE-MISS` in the log). Added in v4.07 to test the FFXiMain.dll crashes. In `packet` mode, if 3 packets in a row miss the same mob, the next try uses `/targetbnpc` for that mob once (`TARGET-FALLBACK` in the log), then goes back to packets (v4.30, `PACKET_MISS_LIMIT`, 0 = off). |
| `rings [reset]` | Shows how long each EXP/CP/Emporox ring waits before its next try. `reset` clears every ring wait so they are tried on the next combat tick (v4.08). Rings are no longer locked 2h after a use: the buff check holds them until Dedication/Commitment wears off, and a game refusal waits 10m, 20m, 40m, 80m, then 2h. Rings in `RING_REUSE_SECS` (Emperor Band = 15m, v4.09) wait exactly their reuse time and retry a refusal after 2m. |
| `ds [clear]` | Lists the mobs Dread Spikes tracking knows about (up or down, when it was last seen, clean hits, last news). `clear` turns Dread Spikes mode off and empties the list (v4.32). See [Dread Spikes mode](#dread-spikes-mode). |
| `ws [off\|on]` | Turns weapon skills off or back on for this session (no argument = show it). Not saved: reloading the addon turns them back on. While off, no WS fires on any job and abilities aren't held for a skillchain. `ws_mode` in aa_config.lua is untouched (v4.33). |
| `fullparty [on\|off\|fix]` | Full party rule (v4.54). No argument shows it and the Trust count. `off` lets PULL pull with a short party for this session, `on` turns it back on, `fix` forces the ghost-slot fix (`/retr all`, then call Trusts) on the next idle tick. See **Full party rule** under [Safety systems](#safety-systems). |
| `dumpinv` | Prints every item in your main inventory to the chat log. Use it when an item name in your config is not being recognised. |
| `pet` | Shows your pet's name, HP%, TP, status and target, and whether the job has a `pet` block. |

### Optional argument for `assist` and `pull`

Anything typed after the command is stored as the fight sub-command. Today it only has an effect in **PULL** mode:

| Argument | Effect |
|---|---|
| `n`, `s`, `e`, `w`, `ne`, `nw`, `se`, `sw`, `north`, `south`, `east`, `west`, `left`, `right`, `f` | Turns to that direction each time the pull scan finds no aggro, so the character stays pointed in that direction. |

Example: `//aa pull ne`

`spin` was removed in v3.96; `//aa pull spin` now just starts a normal pull.

Unknown commands are ignored silently.

### Things that stop the loop automatically

* Zoning (`zone change`; fixed in v4.18 -- before that the handler never fired). Start it again after you arrive.
* Logging out.
* Being defeated (v4.34). The log shows `YOU WERE DEFEATED by <mob>` and a red line is printed in chat.
* Player data unavailable for about 30 seconds in a row.

Changing job while the loop is idle is fine. The job table is re-read every time you send `assist` or `pull`.

---

## Party commands

*(v4.44, in `aa_party.lua` next to `autoattack.lua`.)* Your friends can control your AutoAttack with a `/tell` or in party chat. Every command starts with `aa`:

```
/tell Shadowhammer aa invite me sync shadow leader myth fight
/p aa fight
```

* Only characters in `party.friends` (aa_config.lua) are obeyed. Each friend has a `name` and a short `nick` that can be used in commands (`aa invite scrach`).
* Party-chat commands are only obeyed from friends who are in your party. `/tell` commands work from any friend.
* A party-chat command runs on **every** AutoAttack in the party, the sender included (`/p aa version` gets a reply from each of you), however you typed it: `/p aa ...`, the chat box in party mode, or a macro (v4.67). The one exception is `aa follow <your name>`: everyone else follows you and you stay put.
* Every friend runs AutoAttack too: the invite asks the other character's AutoAttack which zone they are in.
* Replies start with `[AA]`; AutoAttack-to-AutoAttack messages start with `aa~`. Neither is ever taken as a command.
* Every command can also be typed on your own character as `//aa <command>`. `//aa party` shows your friends, the party settings and what the party code is doing.

| Command | What it does |
|---|---|
| `invite me\|<name> [sync <name>] [leader <name>] [fight]` | Invites the sender (`me`) or a named friend. The sender and the invitee must be in your zone (any distance). If you're not the party leader you reply "send this to <leader>". If the invitee is in a Trust-only party, their AutoAttack drops it (unless they are fighting: then they tell the requester they can't). Then: finish the mobs fighting the party (no new pulls; mobs that aren't fighting you don't count), drop Trusts (`/retr all`), invite, Level Sync to `sync`, hand the leader to `leader`. A new leader calls Trusts right away and, with `fight` (or if you were fighting), starts the fight. If you stay leader: wait `trust_wait` (120s) from the Trust drop, call Trusts, then `/p aa fight` if you were fighting or `fight` was sent. In party chat only the leader acts on it. |
| `fight` | The party leader (or a solo character) waits up to `stack_wait` (5s) for party members to stack on it, then pulls. A party member runs onto the leader's exact X/Y (within `stack_precision`, 0.3y, v4.47), then assists the leader's pulls. Members don't follow the leader between fights (v5.05): they stack on it once after each kill. If the leader changes, members switch to the new leader; if the leader leaves the party, fight mode ends. `/p aa fight` starts everyone. |
| `stop` | Stops everything at once, like typed `//aa stop` (v5.31; before, it finished the current fight first): fighting, aa nav, follow / aa fight, a running sequence, a warp ring. Answers with what it stopped. |
| `stack` | Every party member runs onto the **party leader's** exact X/Y and stops directly on top, within `stack_precision` (0.3y), whoever sends it (v4.48; a name after it is ignored). The leader stays put. |
| `follow [name]` / `unfollow` | Follows the named friend (default: the party leader, or the sender) at `follow_range`, or stops following. Paused while you're engaged. |
| `cancel` | Stops an invite (or Trust call) that is running. |
| `disband` | The leader drops its Trusts first, then breaks the party up (checks it emptied, retries up to 3 times); a member leaves; a Trust-only party drops its Trusts; a leftover party of just yourself is broken up so you can take an invite. Refused while fighting. |
| `leave` | Leaves the party. Refused while fighting. |
| `leader <name>` | Passes the party leader (leader only). |
| `sync <name>` / `unsync` | Level Sync to a party member, or off (leader only). |
| `trusts [group]` | Calls Trusts until the party is full; `group` picks the job's trust group for this session (leader only). |
| `retr` | Drops all Trusts (leader only). |
| `retrust` | Drops the Trusts and calls them again (leader only, v4.45). Like an invite: finishes the mobs fighting the party first (no new pulls), stops, `/retr all`, waits `trust_wait` from the drop, calls Trusts until the party is full, then goes back to PULL / ASSIST if it was running. Cancelled if still fighting after `finish_timeout`. |
| `rest` | Stops AutoAttack and following, `/heal`s until HP and MP are full, then stands up. |
| `mount [name]` / `dismount` | Stops AutoAttack and mounts (`party.mount`, default Raptor) / dismounts. |
| `sneak` / `invis` / `sneak invis` | Every character that doesn't already have the buff puts it up: its own Sneak / Invisible spell (main or sub job, MP and recast checked), else Spectral Jig (DNC main or sub, level 25+, gives both), else Silent Oil / Prism Powder. Sneak always goes first. Then it answers in the same channel it was asked in (`/p` or `/t`) with the time left, e.g. `[AA] Shadowhammer: Sneak 4:05, Invisible 4:50`, or what it couldn't do. Refused while fighting, mounted or resting (v4.51). |
| `warp` (or `299`) | **In party chat:** everyone stops AutoAttack and following. If anyone in the party can cast Warp II (they say `[AA] <name>: I can Warp II.`), that mage casts Warp II on every other player in the zone, then warps itself; the others wait up to `warp_wait` (90s), then use their ring. With no Warp II mage, every character equips its Warp Ring on the **right ring** (ring2), waits `warp_ring_delay` (11s) and uses it; the ring that was there goes back on after the warp, or right away if the Warp Ring doesn't go off (v4.53). **By /tell or typed:** just that character (its own Warp spell, else the ring). Refused while fighting (v4.52). |
| `buy <item> [qty]` | Each AA buys it from the Curio Vendor / Green Thumb Moogle, Asrahd, a gate guard or the Greeter Moogle next to it (v5.45, v5.61 Asrahd, v6.29 Greeter Moogle, see [Shopping: aa buy](#shopping-aa-buy-v545)). |
| `trade seals` / `crests` / `rems` | Each AA stores its own seals / crests with Shami, or Rem's Tales with Monisette (v5.49, see [Storing: aa trade](#storing-aa-trade-v549)). |
| `nav <zone or place>` | Every AA that gets it goes there its own fastest way (warp NPC, ring or spell) and answers in party chat; `nav cancel` stops it. See [Travel: aa nav](#travel-aa-nav) (v5.06). |
| `pass` | Passes every item in the treasure pool. |
| `lot` | Lots on every item in the treasure pool (v4.45). |
| `status` | Replies with job, AutoAttack mode, HP/MP/TP, leader, and what the party code is doing. |
| `ping` | Replies with name, version, job, mode and memory, e.g. `Scracheebrat v4.65 \| WAR99/SAM \| PULL \| 4.1 MB` (v4.65). |
| `version` (or `update check`) | Replies with this version and the newest on GitHub; installs nothing (v4.65). |
| `rollback [all]` | Goes back to the version before the last `aa update` (v4.65). Refused while fighting. |
| `help` | Replies with the command list. |
| `reload [all]` (or `rl`) | Reloads AutoAttack (`//lua r autoattack`) (v4.60). By `/tell`: just that character. In party chat: every AutoAttack in the party. `reload all` (typed or by `/tell`): says `/p aa reload`, so the whole party reloads, including the sender. After the reload each one answers in the same channel with `[AA] <name>: reloaded -- AutoAttack v<version>`. The reload stops AutoAttack, so send `fight` / `pull` / `assist` again afterwards. |
| `update [all\|force]` | Downloads the newest release from GitHub (`thrydwolfvalefor/autoattack`, or `party.update_url` in aa_config.lua), checks every file, backs the current files up to `backups\`, installs the new ones, replies `downloaded v<new> -- reloading...`, reloads, then replies `updated and reloaded -- AutoAttack v<new> (was v<old>)` (v4.62). Only `autoattack.lua`, `aa_party.lua`, `aa_config_defaults.lua` and `README.md` are replaced; your `aa_config.lua`, `data\` and logs are never touched. By `/tell`: that character; in party chat: every AutoAttack in the party; `update all`: the whole party. Already current: `already on v...`. `force` re-installs or allows an older version. Refused while fighting. `reload` only reloads the files already on the PC. Needs v4.64 or later (the v4.62 / v4.63 updater was broken). |
| `pull [dir]`, `assist`, `ws on\|off`, `move <mode>`, `ds [clear]`, `gsc on\|off\|auto\|?` | Same as the `//aa` command. `pull` / `assist` switch the running mode if AutoAttack is already on. Each one answers the sender (v4.69): `ws` / `move` / `ds` send back what the command printed (e.g. `[AA] Scracheebrat: Weapon skills OFF (until aa ws on or the addon is reloaded).`, at most 5 lines); `pull` / `assist` say `switched to PULL mode (was ASSIST)`, `already in PULL mode`, `started PULL mode` or `couldn't start PULL mode`. A `/tell` is answered by tell; a party-chat command is answered in party by everyone except the character that sent it. `ws off` / `move` last until `ws on` / another `move` or a reload. |

**Settings** (`party = {...}` in aa_config.lua): `enabled`, `friends`, `party_range` (1), `stack_precision` (0.3), `follow_range` (1), `stack_timeout` (30s), `stack_wait` (5s), `trust_wait` (120s), `finish_timeout` (180s: an invite or retrust is cancelled if the party is still fighting after this), `invite_wait` (180s: how long an invitee has to accept), `invite_check` (60s), `reply_timeout` (8s), `auto_accept` (true: invites from friends are accepted), `mount` ('Raptor'), `warp_ring` ('Warp Ring'), `warp_ring_delay` (11s), `warp_claim_wait` (3s), `warp_wait` (90s), `retr_command` ('/retr all').

**Fast assist (v4.50):** a member in `aa fight` doesn't wait for ASSIST mode to find the party's battle target. The moment the leader acts on a mob (Provoke, ranged pull, melee, WS, spell, JA), or a mob acts on anyone in the party (players or Trusts), the idle member targets it and attacks at once (`FAST-ASSIST >>>> <mob>` in the log).

**Level Sync** has no text command in FFXI (it's in the party menu), so AutoAttack sends the party menu's own Level Sync request (packet 0x077).

**Trusts with other players:** `max_trusts` counts Trusts only, and AutoAttack never fills the party past 6 (2 players = at most 4 Trusts).

**No Trusts for 120s after a player joins** (game rule). From v4.46 AutoAttack counts `trust_wait` from the moment a player joins the party (its own invite or one you typed), doesn't call Trusts until then (`TRUSTS: a player joined the party -- no Trusts for Ns more.` in the log), and `aa fight` waits it out and calls Trusts before the first pull. A character that is handed the leader isn't held by the window.

### Shopping: aa buy (v5.45)

`aa buy <item or part of its name> [qty]` buys from the **Curio Vendor Moogle** (Port San d'Oria / Port Bastok / Port Windurst) or the **Green Thumb Moogle** (Mog Garden) without you hunting through their sub-menus: AA knows which menu each item is in, talks to the moogle, opens that menu with packets (nothing pops up), buys a stack at a time and closes it.

| Command | Does |
|---|---|
| `aa buy scan` | at a Curio Vendor Moogle: AA opens each of its menus once and remembers what it sells to this character (Rhapsodies unlock different items) |
| (open a menu by hand) | any menu you open at either moogle is remembered the same way -- the Green Thumb Moogle is learned only like this (its menu also takes you out of the garden) |
| `aa buy list [text]` | what AA knows, with prices |
| Asrahd (v5.61) | Aht Urhgan Whitegate (I-8), Imperial Standing (Instant Reraise III, Instant Warp, Lambent cells, Glyph, ...). Buy each item from him **by hand once**: AA keeps the menu answers you sent and which item arrived, then `aa buy instant reraise iii 3` talks to him with the menu hidden once per item. The IS price shows after it has seen your IS go down ("20 IS"); then AA also stops when your IS runs short |
| Greeter Moogle (v6.29) | Login campaign prizes for login points (e.g. Savory Shank, 1000 points). Buy the prize from a Greeter Moogle **by hand once**; then `aa buy shank 3` buys at the nearest Greeter Moogle, one hidden talk per prize. Prizes change each campaign, so a prize learned in the December 2026 campaign is only bought in that campaign: in the next one, buy it by hand once again (if AA hasn't heard the moogle name the new campaign yet, it asks you to open and close its menu once) |
| `aa buy <text> [qty]` | one item matches (or the exact name): buys it; several: opens a list -- left-click a row to buy it (v5.54). Each word can be the start of a word of the name (`aa buy sar cot 12` = Saruta Cotton). Checks gil and free inventory slots first; walks to the moogle if it is within 50 yalms |

Every shop any of Shadow's characters has learned ships with each release in `aa_shops.lua` (v5.87), so other characters, players and mules can `aa buy` right away without scanning or buying by hand first. What a character learns on its own (an item or menu not in that list yet) is kept in `data/shops_<name>.lua` and goes into `aa_shops.lua` with the next release. It's safe for a character that hasn't unlocked an item: AA checks the moogle's live list before buying and says so if the item isn't there. Works typed, by tell and by party chat (each AA buys for itself).

### Storing: aa trade (v5.49)

Trades everything of one kind from your **inventory, satchel, sack and case** to the Port Jeuno storage NPCs, 8 stacks per trade, until none are left. AA walks you to the NPC if it is within 50 yalms (otherwise `aa nav shami`).

| Command | Does |
|---|---|
| `aa trade seals` or `aa trade crests` | every seal **and** crest (beastmen's, Kindred's seals; Kindred's, High and Sacred Kindred's crests) to **Shami** (Port Jeuno H-8; his brother Shemo next to him works too) (v5.50: both do the same) |
| `aa trade rem` / `rems` / `rem's` | Rem's Tale Ch.1-10 to **Monisette** (Port Jeuno I-8; talk to Sagheera once first) |
| `aa trade list` | the seals & crests list: what Shami holds (+ what you carry), and exchanges at Shemo if a kind is full |
| `aa trade swap <from> <to> [n]` | exchange at Shemo by hand-typed kinds: `bs`, `ks`, `kc`, `hkc`, `skc`; `n` = how many you get (default 1000) |
| `aa trade rate 2` / `3` / `auto` | Shemo's exchange rate (auto = what Shemo last said, else 3) |
| `aa stop` | stops a trade between rounds |

**Full:** Shami holds 9999 of each seal / crest kind and refuses the rest (nothing is lost), Monisette 255 of each chapter (she refuses the rest too, nothing is lost). A kind they won't take stays with you and AA tells you (`Shami is FULL on S. Kindred Crest (412 still with you)`). For seals and crests the list opens (same look as `aa nav`): every kind with what Shami holds, and the exchanges at **Shemo**, who swaps stored seals / crests **3 for 1**. The suggestion -- gold and highlighted -- is **3000** of the full kind for **1000** of the kind you have least of. During a seal / crest **campaign** Shemo takes **2 for 1** and the list says **2000 -> 1000**: AA reads the rate from Shemo's own words (the `(Maximum: N)` on his number line, "for N of yours", his "I'll be takin' N ..." offer), good for 3 days; `aa trade rate 2` sets it by hand.

**Exchanging:** click a line and AA walks to Shemo, opens his menu and tells you what to pick (`trade -> S. Kindred Crest -> Beastmen's Seal -> enter 1000 -> yes`). Shemo's offer and balances are drawn by the game from his menu itself, so AA can't check them with the menu hidden -- you confirm, AA reads the result and updates the counts.

AA knows what Shami holds from what he and Shemo say (after a trade, or Shemo's "Shami's holding a total of..."); kept per character in `data/trade_<name>.lua`. Items in your Mog Safe / Storage / Locker aren't traded (AA tells you how many). Works typed, by tell and by party chat (each AA trades its own).

### Pop-item NM farming: aa pop (v5.66)

**Provoke over /ra (v5.72):** with WAR main or sub, every pull (aa pull, aa fight leader, aa pop) of a mob inside Provoke range (17.8y) uses Provoke -- on recast, /ra keeps pulling until the mob is in melee range (v5.73; AA waits for Provoke only when it is back within `PROVOKE_FAVOR_WAIT`, 3s). The holds (hot-switch / quiet) only start once the mob is in melee range. No /ra while in melee range and not hitting. `PROVOKE_FAVOR = false` (autoattack.lua) for the old way.

**Quiet after the pull (v5.68):** in PULL mode (aa pull, aa fight leader, aa pop) and for aa fight members, AA uses no weapon skill, ability, spell, ring or food on a mob until one of your own melee rounds has landed on it, so the Trusts are in first. Let go after 20s or under 40% HP (`PULL_QUIET`, `PULL_QUIET_MAX`, `PULL_QUIET_HPP` in autoattack.lua, next to HOT_SWITCH_HOLD).

Farms mobs until the pop item drops, trades it to the **???**, kills the NM it spawns, and starts over. Each farm is an entry in `aa_config.lua` `pop_farm = {...}` (next to `mob_whitelist`):

```lua
local pop_farm = {
	["Nehebkau"] = {
		farm_mobs = {"Atrociraptor"},          -- mobs that drop the pop item
		pop_item  = "Hardened Raptor Skin",    -- traded to the ???
		qm_id     = 17662562,                  -- the ???  (//aa id while targeted)
		qm_pos    = nil,                       -- nil = AA reads it when you are near the ???
		nm_name   = "Nehebkau",
		nm_id     = 17662470,
		respawn   = 300,                       -- s before the ??? comes back
		lot       = true,                      -- lot the pop item from the treasure pool
	},
}
```

| Command | Does |
|---|---|
| `//aa pop <farm>` | start (the name, or part of it / the NM's name; with one farm, `//aa pop` alone shows it) |
| `//aa pop status` | phase, pop items carried, ??? up/down, pops / kills / drops, average NM fight |
| `//aa pop pos` | the target's ID and X / Y / Z, written as config lines (`//aa id` shows X / Y / Z too) |
| `//aa pop record` / `//aa pop resume` | (v5.85) pause the farm to walk out and record spots (no pulls, no being pulled back -- `spot add` while it runs pauses it too); resume goes on from the closest route point |
| `//aa pop spot add [set]` | (v5.68) save where you stand as the next farm spot (v5.70: of item set `set`, default the one being farmed); `spot list`, `spot del <n> [set]`, `spot clear [set]` |
| `//aa pop stop` or `//aa stop` | stop; the whitelist goes back to `aa_config.lua`'s |

How it runs: start it near the ???. AA sets a fight spot 2y from the ??? and runs PULL with the whitelist = `farm_mobs`, coming back to the spot after each move. When the pop item is in your bags and the ??? is up, AA makes **no new pulls**, finishes the mobs already on you, stops, walks to the ??? if it is over 5y away and trades one item. The NM up -> AA fights ONLY the NM (found by `nm_id`) until it is dead; farm mobs that join in are fought after (v5.69). NM dead -> farming again. While the ??? is down (about 5 min after a kill) AA keeps farming and tells you how long is left.

**Pop items in hand (v5.70):** (v5.71: checked when you start -- items you already carry aren't farmed again; with all of them AA goes straight to the ???.) once every pop item is in your bags AA pulls nothing more and targets nothing that isn't fighting you: it finishes the fight on hand, walks the route back (3 > 2 > 1 > ???) and waits at the ??? with its loop off, fighting only what attacks. ??? up -> it trades. While the NM is up, nothing but the NM can be targeted.

**Several pop items (v5.70)** -- number them; every item is traded together:

```lua
	["Koios"] = {
		pop_item1 = "High-Quality Dhalmel Hide", farm_mobs1 = {"..."}, farm_spots1 = {},
		pop_item2 = "Sharabha Hide",             farm_mobs2 = {"..."}, farm_spots2 = {},
		qm_id = ..., nm_name = "Koios", nm_id = ..., respawn = 300, lot = true, spot_range = 25, spot_wait = 20,
	},
```

AA farms set 1 until its item drops, walks back to the ???, out along set 2's route, farms set 2, then back to the ??? to pop. `//aa pop spot add 2` adds a spot to set 2's route.

**NM by name (v5.81):** `nm_id` can be left out (or be wrong) -- AA then finds the NM by `nm_name` at the ??? and tells you its ID to put in the config.

**Out of range (v5.86):** in every PULL mode, a mob beyond what your pull tools reach right now (/ra 24.9y only with a ranged weapon/ammo on, Provoke 17.8y with WAR) that isn't fighting you is dropped after 3s and skipped 15s -- AA looks for a closer one; in aa pop, with none in reach at the spot, it moves to the next spot after `spot_wait`.

**Only the spots (v5.85):** in aa pop AA never walks toward a mob (only the small emergency step onto one already on you); mobs are pulled in with Provoke / /ra, and a spot with no pullable farm mob is left after `spot_wait`.

**Route walking (v5.80):** AA only ever walks the route spot by spot -- ??? > 1 > 2 > 3 out, 3 > 2 > 1 > ??? back. If a fight carried you off the route, it first goes back to the spot it was at; a fight on the way -> back to the last spot reached, then on. When you start `aa pop` more than 20y from the route, walk to the ??? or a spot first.

**Farm spots (v5.68):** when the farm mobs aren't near the ???, give the farm spots -- `farm_spots = {{x = .., y = ..}, ...}` in the config, or walk to each place and `//aa pop spot add`. Spot 0 is the ???; the spots are walked **in order** (??? -> 1 -> 2 -> ... and back the same way), so add them in the order you'd run, with extra spots around walls. AA fights from the closest spot, moves to the next one after `spot_wait` (20s) with no farm mob within `spot_range` (25y), and goes back to the ??? when it has the pop item and the ??? is due (about `respawn` after the last kill). Attacked on the way -> it fights there, then walks on. `pop_item` takes the short or long name ("Hd. Raptor Skin" / "Hardened Raptor Skin").

The ??? spot: you don't need to capture it. When the ??? is loaded (within ~50y) AA reads its position and keeps it in `data/popfarm_<name>.lua` (with pop / kill / drop totals). To put it in the config instead, target the ??? and `//aa pop pos`.

Ends by itself after 3 failed pops in a row, if you die, or if you zone. A tell `aa pop ...` from a friend works; a party line `aa pop ...` only runs on the one who said it.

### Travel: aa nav

`//aa nav <text>` lists every zone and place with `<text>` in its name (case doesn't matter) and the **fastest** way there from where you stand, in a box on screen (v5.06, `nav.lua`).

| Command | Does |
|---|---|
| `//aa nav <text>` | the list: **Zones**, **Other matches** (places inside a zone: Auction House, Mog House, Entrance, Adoulin districts, Cavernous Maw ...), then **NPCs** (by name or by what they are -- v5.18: `aa nav mystery` finds the Gobbie Mystery Box NPCs -- with their zone; the warp that lands closest wins). One zone found: every way to it. A zone with no route from where you are is still listed. |
| left-click a line, or `//aa nav <n>` | go there (v5.31: every line is its own box like the craft window's list; the one under the mouse lights up with white text. v5.40: `[X] close` on the title line is a red button that lights up when the mouse is on the top line) |
| right-click a line, or `//aa nav p<n>` | the whole party: says `/p aa nav ...`, every AA goes there its own fastest way and answers in party chat |
| `//aa nav party <text>` / `/p aa nav <text>` | the whole party (friends only, like every party command). v5.19: with `/p aa nav <text>` you get the list and your pick goes to everyone; the others only go by themselves when the name is clear (one match / exact name). `aa stop` stops nav too. |
| `//aa nav next` / `prev` | another page of the list (v5.20; also the mouse wheel over the list or clicking `<< prev` / `next >>`) |
| `//aa nav cancel` / `close` | stop a warp or a wait / close the list (v5.21: or click the title line, `[X] close`; a new search replaces the list) |
| `//aa nav unlocks` | what AA knows about this character's unlocks and Home Point |
| `//aa nav routes` / `forget <name>` | v5.22: routes learned by hand (any NPC menu choice followed by a zone change -- Mog House moogle, Mog Dinghy, Adoulin NPCs ...) / drop a wrong one |
| `//aa nav pos <x> <y>` | move the list (`nav.gui.x` / `y` keeps it there) |

**Ways it uses:** zone-moving NPCs (v5.11: Faurie out of the Chateau, gates, Postern, Runic Seals, Afdeen ...), Home Points, Survival Guides (gil first; tabs only under 200 gil, or `use_tabs = true`), Waypoints, Proto-Waypoints (always listed last), Unity Concord, Escha / Reisenjima portals and entrances, Abyssea, Runic Portals, Campaign Arbiters, Voidwatch, Warp Ring, Dim. Rings, Tavnazian Ring, Instant Warp, and your own Warp / Warp II / Teleport / Recall spells.

**Order:** speed only, cost never counts -- walk to the warp NPC + menu + zoning, plus `hop_seconds` (90s) for every zone you still have to walk. A zone with no warp of its own shows the nearest zone that has one ("..., then walk 1 zone"); a zone next to you also shows plain walking.

**Doing it:** AA stops its loop, dismounts, talks to the NPC and answers the menu with packets, so the menu never shows (the packet steps come from SuperWarp). If the NPC is more than 6 yalms away but within 50 (`walk_range`), AA walks you to it and warps (v5.09; it stops if it gets stuck, you fight, mount or `aa nav cancel`). Farther than that, the list shows how far; walk there and AA warps the moment you're in reach (gives up after 120s). Rings go on the **right ring** like `aa warp` and your ring goes back after the zone. It always answers the sender: going / arrived / why not.

**Trips with legs (v5.12):** with no warp in your zone, nav leaves by an NPC (Faurie out of the Chateau) or on foot into the zone next door, then uses the warp there that is nearest to where you arrive, and carries on by itself after each zone change (up to 3 legs).

**Escha / Abyssea entrances (v5.30):** a zone you can only enter through a portal (Reisenjima, Escha, Abyssea) is reached by getting to the portal's zone first -- e.g. `aa nav empor` from San d'Oria: "Dim. Ring (Dem) -> Konschtat Highlands, then talk to Dimensional Portal". After the ring AA heads for the portal (its spot is built in, so it doesn't have to be loaded yet), uses it, and then finds Emporox. v5.60: the Undulating Confluences work the same way -- Escha - Zi'Tah through Qufim Island, Escha - Ru'Aun through Misareaux Coast ("Home Point -> Qufim Island, then talk to Undulating Confluence").

**Walk of Echoes (v5.32):** `aa nav walk of echoes` goes to Xarcabard [S] (Home Point there), then the Veridical Conflux next to it. Without Kupofried's medallion AA buys it there first (1000 gil; it says so if you're short), then goes in. The first time you pick in the conflux's menu yourself (buy, then enter); AA remembers both choices in `data/nav_learned.lua`. The Veridical Conflux inside Walk of Echoes takes you back to Xarcabard [S] (also learned the first time).

**Mog Garden (v5.33):** the Mog Dinghy in Port San d'Oria / Port Bastok / Port Windurst, the Moogle in your Mog House (San d'Oria, Bastok, Windurst, Jeuno, Whitegate, Adoulin) and Dangueubert in Western Adoulin all lead there; the first time you pick Mog Garden in the menu and AA remembers it (a Mog House moogle's choice works in every town). Which way each character takes is `nav.via` in aa_config.lua -- e.g. `via = {['Mog Garden'] = {default = 'Eastern Adoulin / Cunegonde', Scracheebrat = "Southern San d'Oria"}}` (a zone, or `zone / NPC`). Since v5.37 only that way in is used, marked `[your way]`.

**Numbered warps by name (v5.63):** `aa nav kamihr drifts #4` (or `aa nav kamihr 4`) goes to that exact Waypoint / Home Point / Survival Guide number. With no warp of that kind where you are, AA first takes you to a zone that has one ("Home Point -> Eastern Adoulin #1, then Waypoint -> Kamihr Drifts #4") and carries on there. Numbered warps only show when your search has a number in it. v5.64: `nav.via` works for a place too, and `'<zone> #<n>'` picks the warp you land on -- Kamihr Drifts #4 goes `Home Point -> Western Adoulin #1` (by the Auction House), then the Waypoint (`via = {['Kamihr Drifts #4'] = {default = 'Western Adoulin #1'}}`).

**Into your Mog House (v5.62):** where you have to press or open something to get in -- the Elevator Button in Ru'Lude Gardens, Gate: Residential Area in Al Zahbi -- `aa nav <town> mog house` takes you there, walks to it, presses it and answers its menu (the first time you pick; AA remembers). Other places like that are learned the first time: whatever you talk to or open right before you end up in your Mog House.

**Leaving your Mog House (v5.46):** inside your Mog House every aa nav trip starts by going out the door to the area you entered from, then the Home Point / Survival Guide close by there (worked out once you're outside). The first time you walk out and pick "area you entered from" yourself; AA remembers that choice and where the door is, and after that walks you to the door and picks it for you.

**Leaving Mog Garden (v5.35, v5.37):** from Mog Garden aa nav always leaves for Eastern Adoulin -- the Green Thumb Moogle or the Mog Dinghy's Eastern Adoulin choice (its bottom option; v5.38), whichever is closer (`nav.garden_exit`; set it to `''` to also allow the Mog Dinghy to the ports) and carries on from there. No warp ring, item or spell is used to leave it.

**Into Mog Garden (v5.37):** everyone goes through Eastern Adoulin: Home Point #2 or the Survival Guide there, then Cunegonde (`via = {['Mog Garden'] = {default = 'Eastern Adoulin / Cunegonde'}}`). The first time you pick Mog Garden in Cunegonde's menu; AA remembers it.

**Things in the way (v5.34):** when AA walks you to a warp NPC and gets stuck (a box in front of Dangueubert in Western Adoulin), it goes around -- to the right first, a bit wider each time, then to the left. If it still can't get there it asks you to walk; either way the way that worked is kept (`path:<zone>:<NPC>` in `data/nav_learned.lua`) and walked point by point next time.

**Side-step off the spawn (v5.43):** coming out of the Mog House / Mog Garden in Eastern Adoulin there's a post right in front of you; when AA starts a walk there it bears a little to the right for the first 5 yalms.

**Rings on cooldown (v5.33):** AA notes when you use Warp Ring, Dim. Rings, Tavnazian Ring or Instant Warp (by nav, `aa warp` or by hand) and leaves them out until their 10-minute reuse is over. A ring that doesn't go off is marked used and AA tries the next way (Walk of Echoes: the Veridical Conflux back to Xarcabard [S], then its Home Point).

**Home warps last (v5.41):** in a zone with a Home Point or Survival Guide, Warp Ring, Instant Warp and Warp / Warp II never come out on top -- they're listed after the Home Point / Survival Guide ways (locked warps stay at the bottom).

**Warp Ring before Instant Warp; Walk of Echoes by its conflux (v5.44):** Warp Ring is always listed above Instant Warp (Instant Warp is used when the ring is on its reuse timer or missing). In Walk of Echoes the Veridical Conflux back to Xarcabard [S] (then its Home Point) comes first; rings and Instant Warp are listed after it.

**No warp in your zone (v5.32):** when the zone you're in has no Home Point, Survival Guide or other warp, Warp Ring (or Instant Warp / your Warp spell) to your Home Point is offered, then the Home Point there to where you're going (v5.33: also to places with no Home Point of their own, like Mog Garden -- "Warp Ring -> Port San d'Oria, then talk to Mog Dinghy").

**In-zone warp to the NPC (v5.31):** once in the NPC's zone, a warp inside the zone that lands closer is used first when it is faster than walking -- in Reisenjima the Eschan Portal (#8 for Emporox) -- and then AA finds the NPC.

**Finding an NPC or object (v5.12):** once you are in its zone, AA tells you how far it is, which way to walk and its X / Y (every 5s), and puts the cursor on it as soon as it is within 40 yalms (`seek_range`; v5.15 tries the target packet, `/target <name>` and `/targetnpc` in turn, and only says "targeted" when the cursor is on it). Progress from `/p aa nav` shows in each player's own chat window, never in party chat (v5.15). A typo later in a word is forgiven ("ghebi damonohe" finds Ghebi Damomohe).

**Unlocks:** which warps a character has only shows up in the warp menu. The first menu of each kind you open -- by hand or by nav -- gives every unlock of that kind (one Home Point = all Home Points) and is kept in `data/nav_<name>.lua`. Until then a warp counts as unlocked; a locked one is cancelled cleanly and shown as `[LOCKED]` afterwards. Where Warp Ring / Warp take you is learned the first time you use them (`aa warp` counts too).

**Files:** `nav.lua`, `nav_maps.lua` (warp data from [SuperWarp](https://github.com/AkadenTK/superwarp) by Akaden, BSD licence -- SuperWarp itself isn't needed), `nav_zones.lua` (which zones connect), `nav_npcs.lua` (about 9,000 NPCs with zone and spot, from the Topaz server project; read only while searching), `nav_transports.lua` (v5.11: 120 NPCs that move you to another zone, from the same project's NPC scripts; 26 are answered automatically, the rest show their menu the first time -- you pick, AA remembers it in `data/nav_learned.lua`). NPCs AA sees in game are added to `data/nav_npcs_seen.lua`, so newer NPCs show up once you've been near one. `aa update` brings all three; if they're missing after updating from v5.05 or older, AA downloads them once at load.

**Settings** (`nav = {...}` in aa_config.lua): `enabled`, `max_rows` (14), `device_range` (6), `walk_range` (50), `seek_range` (40), `seek_timeout` (600s), `seek_every` (5s), `arm_timeout` (120s), `run_speed` (5), `zone_seconds` (10), `hop_seconds` (90), `max_hops` (3), `use_tabs` (false), `hide_locked` (false), `proto_last` (true), `gui` (`x`, `y`, `font`, `size`).

---

## Modes: ASSIST and PULL

### ASSIST

* Targets your party's battle target (`<bt>`), turns to face it, and uses `/attack on`.
* Keeps facing every 3 seconds during the fight, and every second for 5 seconds after a new target.
* Will not use Provoke, even if it is in the ability list.
* Does not scan for mobs and does not rescue you from a purple (other-party-claimed) mob.
* (v4.42) Only sends `/target <bt>` when the battle target is a live, targetable mob, the cursor isn't already on it, and no kill / treasure-casket quiet window is open. It never targets a dying or despawning mob, and it checks again that the mob is still alive right before `/attack on`. Skips are logged once per reason as `ASSIST-BT-SKIP (...)` / `ASSIST-ENGAGE-SKIP` at debug level 2.

### PULL

1. Looks for priority mobs: any mob targeting you or one of your trusts or party members, any mob your party has already claimed, and any mob already inside your melee range. The closest of these is targeted.
2. If none, picks the nearest allowed mob within pull range. Mobs that are already part of your fight are preferred over fresh ones. If nothing is in range, it waits (no game-side `/targetbnpc`, which ignores the blacklist).
3. Turns to face it, sends `/attack on`, and fires the pull.
4. Watches the mob while it walks in, re-facing every second for the first 5 seconds.
5. Fights it using the combat chain below.

**Pull methods** (`pull.method`, or `master_pull_method.type` to override every job):

| Method | Command sent | Pull range |
|---|---|---|
| `ranged_attack` | `/ra <t>` | 24.9 yalms |
| `provoke` | `/ja provoke <t>` | 17.8 yalms |
| `dia` | `/ma dia <t>` | 20.0 yalms |

If you are WAR main or sub and Provoke is ready and the mob is within 17.8 yalms, Provoke is used as the pull instead of your configured method. If Provoke is ready but the mob is farther than 17.8 yalms (still inside your pull range), the pull is held for up to 6 seconds (`provoke_hold_state.wait`) so the mob can come into Provoke range; after that your configured method fires. If Provoke is on recast, the configured method fires right away. Your pull method is never used on a mob that is already in melee range (3 yalms + the mob's size). Since v4.40 Provoke is saved for pulling: it is used for pulls, re-pulls, and right after a hot-switch (the new mob is Provoked as soon as you switch to it, if Provoke is ready and the mob is within 17.8 yalms; `HOT_SWITCH_PROVOKE`, `HOT-SWITCH-PROVOKE` in the log). If your weapon skill killed the last mob, that Provoke waits until 3.5 seconds after the weapon skill (`HOT_SWITCH_PROVOKE_WS_GAP`), because the game drops a Provoke sent during the weapon skill's animation (v4.56). A Provoke entry in your job's `abilities` still fires as configured. (v4.41) After a hot-switch the puller also does nothing else (no weapon skills, job abilities, magic, rings or food, pet commands, heals, PullNext, closer-target switch or backup pull) until one of its own melee rounds lands on the new mob, so Trusts and party members engage it (`HOT_SWITCH_HOLD`, `HOT-SWITCH-HOLD` in the log). The hold ends early if the target changes or dies, after 15 seconds with no melee round (`HOT_SWITCH_HOLD_MAX`), or if your HP drops below 40% (`HOT_SWITCH_HOLD_HPP`). The v4.37/v4.38 melee-range Provoke (`MELEE_PROVOKE_NO_HIT`, Provoke on a mob in melee range you are not hitting) is now off by default; set it to `true` in autoattack.lua to bring it back. If you have not hit it for 4 seconds the script also re-faces it, and after 15 seconds with no contact (`MELEE_STALL_LIMIT`) it treats the mob as unreachable, blacklists it and disengages. The one exception is when the game itself says the mob is out of range.

**PullNext_OnLowHP.** When enabled for a job, once your current target is below `LowHPPrcnt` percent HP the script pulls a second mob and switches back to the first one. `PullNextMax` is the total number of mobs allowed in the fight, including the current one. There is a 5 second cooldown between these pulls.

---

## What the loop does each tick

The loop wakes about once a second. Right after your target dies (v4.19, `FAST_RETARGET = true`) it ticks faster for up to 4 seconds: it wakes the moment the 1-second post-kill targeting quiet window ends, scans and targets the next mob, and runs the pull 0.1s after you engage instead of a second later. The WS animation wait also ends early when the WS was the killing blow. The quiet window itself is never shortened (it guards against the client crash seen when targeting while a corpse/casket despawns). Set `FAST_RETARGET = false` near the top of the targeting section of `autoattack.lua` to go back to the v4.18 timing.

**Hot switch (v4.20, PULL mode).** When your target dies while you're engaged, the addon immediately switches to the nearest *live* mob within melee reach (3.0 + mob size + `HOT_SWITCH_EXTRA`, default 1.0y) without disengaging, so your weapon stays out. Mobs already in your fight (on you, on a party member, or claimed by your party) are preferred; a fresh mob is used only when a new pull would be allowed (HP not below `LOW_HP_NO_PULL_PCT`, nothing else on you). It moves the cursor to the new mob and sends the game's own *Switch target* action. Nothing is sent at the corpse. If no mob is close enough, or the switch doesn't take (`HOT-SWITCH-MISS` in the log), the normal re-target runs. Set `HOT_SWITCH = false` to turn it off. It is skipped in `//aa target native`.
Since v4.21 the reach is your pull distance (`HOT_SWITCH_RANGE = 'pull'`, the default): Provoke 17.8y, ranged 24.9y, Dia 20y. You stay engaged on the farther mob and the engaged pull (Provoke / ranged / Dia) brings it in, instead of sheathing and drawing again (which often hits "You must wait longer"). `HOT_SWITCH_RANGE = 'melee'` limits it to mobs within melee reach.

**Closer switch (v4.24, PULL mode).** While engaged, if you are not hitting your current target (it's still out at range, or held for Provoke), the addon switches without disengaging to a closer mob that is in your fight: hitting you or a Trust, claimed by your party, or targeting one of you, and at least 2y closer. If the current target hasn't been pulled yet, it also switches to a fresh mob at least 5y closer (when a new pull is allowed). Both must be within pull range; there is a 3s cooldown between switches. After the kill the hot switch picks the next closest. Log: `CLOSER-SWITCH >>>>`. Set `CLOSER_SWITCH = false` to turn it off.

**move_to_target (v4.28, PULL mode, `'off'` by default; replaces v4.22's `move_in_range`).** Set it in `aa_config.lua`, or `//aa move <value>` for this session:

| Value | What happens |
|---|---|
| `'off'` | Never runs. Pulls only mobs already in pull range. |
| `'pull'` | Runs until the mob is 1.5y inside pull range (/ra 24.9y, Provoke 17.8y, Dia 20y), then pulls. |
| `'provoke'` | Like `'pull'`, but when Provoke is ready and the mob isn't already coming, keeps running to 16.3y and Provokes. With Provoke down (or no /WAR) it pulls with /ra from pull range. |
| `'melee'` | Runs into melee reach (3y + the mob's size) and starts swinging. Provokes on the way if it is ready and in range. |
| `'target'` | Runs right up to the mob (`MOVE_TARGET_STOP`, 1.5y), then swings. |
| a number, e.g. `12` | Runs until the mob is that many yalms away, Provokes on the way, then the normal pull / melee logic. |

How the running works (all modes except `'off'`): when your target is beyond the reach of both pull methods (past your pull distance), the addon runs toward it until it is 1.5y inside pull range, then pulls as usual. When nothing is in pull range at all it targets the nearest valid mob out to `MOVE_SCAN_DIST` (50y, about the farthest the game client tracks mobs). It runs in 2-second bursts so trusts, heals and safety checks keep working. Terrain handling: it checks your X/Y/Z every 0.5s; if you barely moved (rock, wall, slope) or stopped getting closer, it detours left or right (50° first, wider on the same obstacle, preferring the side that worked last), backs up and tries the other side if that fails, and gives up after 8 stalls, 30 seconds, or a large height gap (cliff) -- the mob is then blacklisted like other unreachable mobs. It stops if the mob dies or is claimed by someone else, your HP drops below `LOW_HP_NO_PULL_PCT`, or you `//aa stop`. Log lines: `MOVE`, `MOVE-SCAN`, `MOVE-STUCK`, `MOVE-BACKUP`, `MOVE-OK`, `MOVE-GIVEUP`.

**Releases** are built with `python tools/make_release.py`, which always ships `move_to_target = 'off'`, the mob whitelist commented out, and `master_pull_method` with `type = ''` and the other fields `nil` (no overrides).

**Not engaged (status 0)**
1. Calls trusts (at most every 10 seconds, see [Trusts](#trusts)).
2. If `heal_buff_outside_battle` is true, heals the party and casts buff-type magic between fights.
3. ASSIST: takes `<bt>` and engages. PULL: runs the scan and pull described above.

**Engaged (status 1)**
1. ASSIST facing and target refresh.
2. Purple-mob check (PULL mode).
3. Party healing (`cure` list).
4. PULL mode: re-pull or Provoke if the mob is out of melee range.
5. PullNext_OnLowHP if enabled.
6. The combat chain, in this order: Provoke for hate (PULL only), magic burst, job abilities, weapon skill, rings, food, magic, weakness magic.
7. Facing (every 3 seconds).

While a skillchain lockout is active (see [Skillchain lockout](#skillchain-lockout)) the chain runs only weapon skills.

---

## Configuration

### Config files (v4.29)

The settings you change most live in their own file, so you never have to dig through `autoattack.lua`:

| File | What it is |
|---|---|
| `aa_config.lua` | **Your settings.** `mob_whitelist`, `mob_blacklist`, `domain_invasion`, `elemental_farming`, `master_pull_method`, `ws_mode`, `heal_buff_outside_battle`, `move_to_target`, and the whole `job_config` table (trusts, pull, abilities, magic, weapon skills, rings, food for every job). Edit this one. |
| `aa_knowledge.lua` | **Shipped group skillchain knowledge** (v4.90): learned WS, skillchain and magic burst damage for the group, merged from everyone's learning when a release is built. Read only; `aa update` replaces it. |
| `data/aa_learned_<Character>.lua` | **This character's learning** (v4.90). Written by AutoAttack as it plays (and from what teammates send); never shipped and never replaced by `aa update`. |
| `aa_config_defaults.lua` | **Shipped safe defaults.** Don't edit it. Whitelist empty, Domain Invasion / elemental farming off, standard blacklist, no `master_pull_method` overrides, every job's `PullNext_OnLowHP = false`, `ws_mode` `"Normal"` with lockout `"true"`, `heal_buff_outside_battle = false`, `move_to_target = 'off'`. |

* If `aa_config.lua` is missing, AutoAttack copies the defaults file to `aa_config.lua` on load. To start over, delete `aa_config.lua` and reload.
* If a setting is missing from `aa_config.lua`, the default is used and chat says which one.
* If `aa_config.lua` has a typo / Lua error, chat shows the error and the whole defaults file is used until you fix it.
* Releases ship only `aa_config_defaults.lua`, so updating AutoAttack never overwrites your `aa_config.lua`.
* After editing, reload: `//lua r autoattack`.

Debug options (`debug_level`, `DEBUG_LOG_FILE`, `cmd_mode`, ...) and the advanced tuning values stay in `autoattack.lua`.

Booleans in the first few blocks of `aa_config.lua` are written as the **strings** `"true"` / `"false"`.

### Mob filters

```lua
local domain_invasion    = {toggle = "false", moblist = { ... }}
local elemental_farming  = {toggle = "false", moblist = { ... }}
local mob_whitelist      = { "Death Jacket" }
local mob_blacklist      = { "Om'xzomit", ... }
```

* If `domain_invasion.toggle` or `elemental_farming.toggle` is `"true"`, their `moblist` entries **replace** `mob_whitelist`. Both may be on at once and their lists are merged.
* Otherwise `mob_whitelist` is used.
* **An empty whitelist means "pull anything".**
* Names are matched case-insensitively and must match the in-game name exactly.
* (v5.82) A mob that is attacking you, a party member or a Trust is fought whatever its name -- the whitelist only limits what AA *pulls*. `WL_FIGHT_HITTERS = false` (autoattack.lua) for names only.
* `mob_blacklist` is never pulled or engaged, whatever the whitelist says.
* When `domain_invasion.toggle` is `"true"`, trusts use each job's `dragons` list instead of the job's normal trust group.
* `purple_escape_exclusions` (further down the file) lists mobs that should not trigger the "claimed by another party" disengage, such as Domain Invasion mobs and open-world NMs that several parties fight at once.

### Global options

| Variable | Default | Meaning |
|---|---|---|
| `master_pull_method` | `{type = '', PullNext_OnLowHP = nil, LowHPPrcnt = nil, PullNextMax = nil}` | Overrides every job's `pull` table field by field (v4.23). `type` (`'ranged_attack'`, `'provoke'` or `'dia'`) overrides the pull method when not empty; `PullNext_OnLowHP`, `LowHPPrcnt` and `PullNextMax` each override when not `nil` (`false` counts as a value). Leave a field `nil` (or `type = ''`) to use the job's own setting. |
| `ws_mode.type` | `"Normal"` | Which weapon-skill sub-list to use: `"Normal"`, `"AoE"`, `"Odin"`, `"Savage_Blade"`, etc. Only sub-lists that exist in the job's `ws_list` can be chosen. `"Off"` turns weapon skills off for every job (v4.31). |
| `dread_spikes` | `{enabled = true, max_duration = 180, clear_hits = 4, forget_after = 3600, melee_rounds = 1, melee_wait = 8, cast_range = 20, lock_gearswap = true}` | Dread Spikes tracking and mode (v4.32). See [Dread Spikes mode](#dread-spikes-mode). |
| `ws_mode.lockout` | `"true"` | Set to `"false"` to disable the skillchain lockout everywhere. |
| `heal_buff_outside_battle` | `false` | Heal and buff between fights (for mage and support jobs). |
| `debug_level` | `1` | `0` = off, `1` = RELEASE (minimal, high-level `[AA]` lines), `2` = DEV (every decision, ms timestamps, TIMING lines, file log). `//aa debug 0\|1\|2` changes it in game. |
| `DEBUG_LOG_FILE` | `false` | At level 2, also writes every line (and every `[CMD]`) to `data\logs\aa_<Character>_<date>.log`. |
| `DEBUG_SLOW_TICK` / `DEBUG_FRAME_STALL` | `3.0` / `0.5` | Level 2 thresholds (seconds) for the TIMING lines. |
| `cmd_mode` | `false` | Prints a `[CMD]` line for every command the script sends. Useful when the game reports "Invalid argument". |
| `ws_blocked_debug` | `false` | Prints "WS BLOCKED: needs X TP" messages. |

### Trusts

Under `job_config[JOB].trusts`:

```lua
trusts = {
    trust_group = 'mlt',   -- which list below to use
    enabled = true,
    max_trusts = 5,        -- lower this if you have fewer trusts unlocked
    mlt = {
        {cast='Koru-Moru',    mob='Koru-Moru'},
        {cast='Shantotto II', mob='Shantotto'},
    },
}
```

* `cast` is the exact spell name you cast (for example `Apururu (UC)`).
* `mob` is the name that appears in your party list once the trust is summoned (for example `Apururu`). It is used to tell whether the trust is already out.
* Trusts are only called when you are the party leader, or when there are no other players in the party, and never while engaged.
* Zone limits are applied automatically: 0 trusts in towns and most instanced areas, 3 in Limbo and Dynamis. Otherwise `max_trusts` applies.
* If a trust still isn't in the party after 3 calls in a row (`TRUST_MAX_FAILS`), it is skipped for 10 minutes (`TRUST_FAIL_SKIP`) so the loop doesn't keep re-casting it (v4.34). Zoning resets this.
* Every trust in the list must be one you have unlocked. The script does not check whether you own the spell.

---

## Job configuration reference

Jobs currently configured: **WAR, THF, SAM, RDM, BLM, WHM, NIN, DRK, COR, DRG, MNK**, plus starter blocks for **BST, SMN, PUP** (edit their pets, Ready moves, pacts and maneuvers before use). Each entry under `job_config` (in `aa_config.lua`) can contain the sections below. To add a job, copy an existing entry, rename the key to the three-letter job code, and edit the lists.

> If you play a job that has no entry, the script currently falls back to the **WAR** table and prints "No config found for XXX. Defaulting to WAR". Add an entry for your job before using the addon on it.

### `pull`

```lua
pull = {method = 'ranged_attack', PullNext_OnLowHP = false, LowHPPrcnt = 10, PullNextMax = 2}
```

### `backup_pull`

A backup for when the main pull can't fire right now. Example: you've targeted a mob and drawn your weapons, it is standing just outside melee range, and Provoke is on recast. The first ready entry fires at the mob to tag it and pull it in.

```lua
backup_pull = {
    {name='Jump',      max_dist=9.5},
    {name='High Jump', max_dist=11.5},
},
```

| Field | Meaning |
|---|---|
| `name` | A job ability, pet command or spell, or `'Ranged Attack'` for `/ra <t>`. |
| `max_dist` | Only when you are within this many yalms of the mob's edge (its distance minus its size). Default 4.5. |
| `pet`, `hpp_above`, ... | Same as in `abilities`. |

The main pull counts as "not ready" when Provoke is on recast or you have no /WAR (`provoke`), when you have no bow, gun or throwing weapon with ammo (`ranged_attack`), or when Dia is on recast or you're short on MP (`dia`). A backup pull never fires in melee range, in ASSIST mode, or within 6 seconds of the last pull (`PULL_APPROACH_WAIT`). It skips anything you can't use yet: ability not learned or on recast, spell below your job level or out of MP, silenced, amnesia, or no ninja tools. The log shows `BACKUP-PULL (engaged): X at 6.1y -- main pull not ready, using Jump.`, and every 5 seconds it lists why nothing fired.

Default lists: DRG Jump, Spirit Jump, Soul Jump, High Jump (Super Jump is left out because it wipes your hate). SAM and COR use Ranged Attack. RDM uses Dia II, Bio, Stone. BLM uses Bio, Stone. WHM uses Dia II, Banish. NIN uses Kurayami: Ichi, Hojo: Ichi, Jubaku: Ichi. DRK uses Bio, Stone, Drain. WAR and THF have none, because `/ra` is already their pull. BST, SMN and PUP have commented examples only, because the pet already attacks when you engage.

### `abilities`

A list of job abilities, tried **in order**. The first one whose conditions are met fires; the loop then waits for the animation.

```lua
{name='Berserk', target='<me>', tp=0, min_time=250, buff_any={56,58,64}}
```

| Field | Meaning |
|---|---|
| `name` | Exact ability name. |
| `target` | `'<me>'`, `'<t>'`, or a player name. |
| `tp` | Minimum TP needed before it is used (for example Haste Samba at 350). |
| `min_time` | Minimum seconds between uses. |
| `uses_per_mob` | Maximum uses per target. The counter resets on every new target. |
| `buff_id` | Skip while this buff is active. |
| `buff_any` | Skip while **any** buff in the list is active. |
| `mp_threshold`, `hp_threshold` | Only for `Convert`: use it when MP% is at or below `mp_threshold` and HP% is at or above `hp_threshold`. Afterwards it casts Cure IV on you. |
| `tp_max` | Only when your TP is at or below this (for example Jumps at 999, so they never sit on a weapon skill). |
| `hpp_above`, `hpp_below`, `mpp_above` | Only when your HP% / MP% is within these limits. |
| `max_recast` | For charge abilities (Ready, Maneuvers): usable while the recast timer is this many seconds or less, instead of only at 0. |
| `buff_stack` | With `buff_id`: skip only once this many copies of the buff are up (PUP maneuvers). |
| `need_buff` | Only usable **while** this buff is up (for example Cooldown while Overloaded). |
| `max_dist` | For abilities aimed at the mob (`target='<t>'`): only fire when you are within this many yalms of the mob's edge (its distance minus its size, so big mobs work too). The DRG config uses the published ranges: Jump and Spirit Jump 9.5, High Jump and Soul Jump 11.5, Super Jump 12.5, Dragon Breaker 12, Angon 10 (Smiting Breath 10 is a guess; no range is published). Jumps without it default to 4.5. When it holds an ability the log says `RANGE: holding Jump -- 6.2y from the mob's edge, max_dist 4.5y.` |
| `pet` | `true`: only when your pet is out. `false`: only when no pet is out. |
| `pet_name` | Only when your pet's name contains this text (keeps Blood Pacts on the right avatar). |
| `pet_hpp_below`, `pet_hpp_above` | Pet HP% limits (Spirit Link, Reward, Repair). |
| `pet_tp_min` | Only when your pet has at least this much TP. |
| `pet_engaged` | `true`: only while the pet is fighting. `false`: only while it is idle. |

Abilities are skipped while you have Amnesia. Provoke entries are ignored in ASSIST mode.

Abilities aimed at the mob (`target='<t>'`, such as Jump or Dragon Breaker) wait until you have faced the mob and landed your first melee round on it, so your Trusts engage first. Until then the loop turns you toward the mob every 2 seconds. After 12 seconds with no swing they are allowed anyway. Provoke and emergency (`hpp_below`) entries are not held back.

Pet commands, Ready moves and Blood Pacts go in `abilities` like any other ability. They are sent with `/pet` automatically.

### `pet`

Used by pet jobs (DRG, BST, SMN, PUP). Each tick the addon re-summons a missing pet, sends it at your target when you engage or switch targets, and can call it back when you are not engaged.

```lua
pet = {enabled = true,
    summon = {'Call Beast', 'Bestial Loyalty'}, -- tried in order; spells (avatars) are cast with /ma
    summon_idle = true,          -- also summon between fights, not only while engaged
    summon_block_buffs = {126},  -- don't summon while any of these buffs are up
    engage = 'Fight',            -- 'Fight' (BST), 'Assault' (SMN), 'Deploy' (PUP), nil for a wyvern
    retreat = 'Heel',            -- 'Heel' / 'Retreat' / 'Retrieve' when you're not engaged; nil to leave it
}
```

Optional timers: `summon_retry` (default 6 seconds), `engage_retry` and `retreat_retry` (default 4 seconds). Pet TP comes from the game's pet status packet, so `pet_tp_min` and `//aa pet` work without other addons.


### `magic`

A list of spells, tried in order. Set `enabled = false` to turn the whole list off. `fast_cast_pct` is your Fast Cast total and is used to estimate how long to wait after each cast.

| Field | Meaning |
|---|---|
| `name` | Exact spell name. |
| `type` | `'buff'`, `'buff_party'`, `'buff_party_mages'`, `'debuff'`, `'damage'` or `'heal'`. |
| `target` | `'<me>'`, `'<t>'` or a player name. Not needed for the party types. |
| `buff_id`, `buff_any` | Buff IDs that show the spell is already active. |
| `min_time` | Minimum seconds between casts on the same target. |
| `uses_per_mob` | Maximum casts per target. |
| `max_dist` | Maximum distance, default 21. Checked for debuffs and nukes. |
| `buff_duration` | For party buffs. Recast after this many seconds even if the buff still looks active. This covers missed wear-off packets and trusts, whose buffs cannot be read. |
| `targets` | With `type='buff'`: a list of names; the first one missing the buff is chosen. |
| `only_names`, `skip_names` | With `buff_party` types: whitelist or blacklist of names. |
| `min_mp_pool` | With `buff_party_mages`: estimated max-MP threshold, default 400. |
| `cast_time` | Overrides the computed wait after casting. |

Behaviour worth knowing:

* Damage spells are skipped when MP is under 30%.
* Debuff and damage spells turn you toward the target first.
* Magic stops while you are Silenced.
* Ninjutsu checks your tool supply. On NIN main it will unpack a universal toolbag; on /NIN you must carry the raw tools.
* After a party buff the script waits about 5 seconds and checks the buff landed. If not, it retries in about 30 seconds.

### `cure`

```lua
cure = {enabled = true,
    {name='Cure IV',  hpp_threshold=30, min_mp=88},
    {name='Cure III', hpp_threshold=50, min_mp=46},
}
```

Spells are tried in order. The first one whose MP requirement is met and whose recast is ready is cast on the lowest-HP party member, if that member is under `hpp_threshold`. With `heal_buff_outside_battle` on, the threshold between fights is 100%.

### `weakness_spells`

Casts an element the target is weak to, and (if `mb_enabled = true`) tries to magic burst a skillchain.

```lua
weakness_spells = {enabled = true, mb_enabled = false,
    ice = { {name='Blizzard IV', min_time=10, uses_per_mob=999}, ... },
    fire = { ... }, lightning = { ... }, earth = { ... },
    wind = { ... }, water = { ... }, light = { ... }, dark = { ... },
}
```

The target's weakness comes from the `mob_weaknesses` table near the top of the file, which matches on **part of the mob name**. Edit that table for the mobs you fight. A 6 second lockout applies between weakness casts.

### `ws_list`

Weapon skills are grouped into named lists. `ws_mode.type` chooses which one is active.

```lua
ws_list = {enabled = true,
    ["Normal"] = {
        {name='Full Break',   uses=1, min_time=3, SA=0, LockOut=1, min_tp=1000},
        {name='Upheaval',     uses=1, min_time=3, SA=0, LockOut=1, min_tp=1000},
        {name="Ukko's Fury",  uses=1, min_time=3, SA=0, LockOut=1, min_tp=1000},
        {name='Upheaval',     uses=1, min_time=3, SA=0, LockOut=0, min_tp=1000},
    },
}
```

| Field | Meaning |
|---|---|
| `name` | Exact weapon-skill name. |
| `uses` | How many times to use it before moving to the next entry. Required. |
| `min_time` | Seconds that must pass since the **previous** weapon skill. Required. |
| `min_tp` | Minimum TP for this entry (never below 1000). |
| `SA` | `1` = use Sneak Attack first when it is ready. |
| `LockOut` | `1` = starts a skillchain lockout. `0` = this is the closing skill; it ends the lockout. Leave out to change nothing. |

The list is walked in order and wraps back to the first entry. The position resets on every new target and when a fight ends.

### Stacking watch and fight anchor (v4.75)

* `aa fight` on the leader saves its spot. In PULL mode the leader runs back to it whenever it is more than 1 yalm away: between mobs always, while engaged only if the mob can still be hit from the spot.
* Party members in `aa fight` watch their distance to the leader. Engaged and more than `party_range` + `restack_slack` (2 yalms) away for `restack_delay` (2 s), but within `restack_max` (10 yalms): they re-stack right away, mid-fight, and face the mob again. Farther than that: logged once, stacked between fights. `aa fight` also stacks a member who is already fighting. `stack_watch = false` turns it off.
* All of the above is `aa fight` only. `aa assist` / `aa pull` on their own (typed, by tell or party chat) end fight mode: no following, re-stacking or fight spot -- the player stays where they are. Since v5.97 a plain `aa pull` also keeps a fight spot (where it was given) and returns to it after every kill; stand somewhere else and `aa pull` again (or `//aa home`) to move it, `//aa home clear` to roam, or set `party.pull_home = false`.
* v4.78: the leader goes back to the fight spot mid-fight too (the mob follows), and logs a POSITION line every minute ("NOT STACKED" in chat when a player is more than 4y off). Members more than `restack_max` away re-stack after `restack_far_secs` (20s); `aa stack` works while fighting.
* Stepping in to a mob is an emergency only (`STEP_IN_EMERGENCY`): on trouble the leader Provokes, then shoots (if a ranged weapon is ready); it steps in only when the mob keeps hitting it with none of its rounds landing, or nothing fixed it in 12 s. "Out of range" alone never makes it step in.

### Group skillchain (v4.70)

When another player is in the party (`group_skillchain.min_players`, default 2 with you), every AutoAttack plans the party's weapon skills together and the job's `ws_list` is paused. When you are the only player (just you and Trusts, v5.79) GSC stays on in solo mode and plans your own best skillchains instead (`group_skillchain.solo = false` gives the `ws_list` back when solo). No messages pass between characters: each AutoAttack works out the same plan from the party list, each player's job (party packets), TP, `group_skillchain` in `aa_config.lua`, and the weapon skills it sees land on the mob (players' and Trusts').

* **Continuing a chain.** After a WS lands, whoever adds the most goes first: the skillchain level, the stronger closing WS (`power`), and what can still follow it. Melee come before fillers. If that player doesn't go, the next best gets a turn `handoff_wait` seconds later. Nobody breaks a live chain that someone else can still continue.
* **Opening.** With no live chain, the ready player whose opener leads to the best 2-4 step chain (counting players who are ready or nearly ready, `soon_tp`) opens; the next best opens `opener_wait` seconds later if they don't.
* **Once per mob.** `once_per_mob = {['Great Axe'] = 'Full Break'}`: a player who still owes that WS on the current mob opens with it, then the chain carries on (Full Break > Kasha = Fusion > Ukko's Fury = Light > Fudo = Light).
* **Fillers** (`filler_jobs`, default RDM BLM WHM SCH GEO BRD SMN, or `fillers = {'Name'}`): magic burst first; use TP to continue a chain only when no melee can, otherwise only while the melee are under `filler_wait_tp` (or the filler is near 3000 TP).
* **Weapons.** Yours is read from your main hand; other players' from `job_weapons[job]`, or `weapons[name]` until their job is known. `pools[weapon]` lists the WS each player brings (yours only the ones you have learned).
* **Collision guard.** No WS while another party member's WS is readying. Teammates see each other's TP a moment late, so a teammate within `soon_tp` of 1000 keeps their opener turn, and whoever made the last WS continues only after everyone else (v4.71).
* **Window** (from logs): skillchains formed 4-10 s after the previous WS at every step (2 s never, 3 s about half), so the next WS is sent 3.2 s after the last one lands (`window_open`) and up to `window_close` 10 minus `ws_lead` 1.2; no shrink per step (v4.72).
* **Light on Light ends the chain** (v4.72): a Light made from two Light-property WS (e.g. Ukko's Fury and Fudo) can't be continued, so the next opener goes instead. A Light made from Fusion + Fragmentation can take one more Light WS.
* **Damage model** (v4.72): each WS is worth its own damage plus the skillchain damage it closes (`power` / `sc_power`, built in from logs: Light closed by Savage Blade 32k, Upheaval 25k, Ukko's Fury 25k, Shoha 16k).
* **Turn order** (v4.73): a teammate placed ahead of you keeps the turn from `block_tp` (500 TP), because you see their TP a moment late.
* **Per-player lists** (v4.73): `players = {Scracheebrat = {'Savage Blade'}}` gives a teammate's exact WS list instead of `pools[weapon]`. Your own list is always read from the game. Since v4.90 a teammate's profile (below) is used when they send one; this list overrides only when you set it.
* **No-shows** (v4.71): a teammate who passes on a planned WS `noshow_max` times (3) stops being planned for it this session.
* **TP bank** (v4.71): no new chain on a mob at or under `bank_hpp` % HP (10) unless you have 2000+ TP; that TP opens the next mob.
* `//aa gsc` shows what it sees (players, jobs, weapons, TP, pools, last chain). `//aa gsc on|off` overrides `enabled` for this session; `//aa gsc auto` goes back to the config. Also by tell or party chat: `aa gsc off`.
* Only with `ws_mode.type = "Normal"`; AoE / Odin / other modes still use `ws_list`.

### Dynamic group skillchain (v4.90)

Any job, any weapon: if Shadow comes as THF with daggers, everyone's AutoAttack plans his Rudra's Storm / Evisceration / Exenterator.

* **Skillchain properties** come from Windower's own weapon skill list, so every weapon skill works. The built-in table only corrects it.
* **Profiles.** Each AutoAttack sends its job, level, weapon and the weapon skills it will use in a hidden party line (`aa~g p ...`, never shown in the chat window; since v4.91 teammates' lines are dropped before the game prints them):
  * on `aa fight`, when a player joins, after zoning, and on `aa gsc ?`;
  * when your job or main-hand weapon changes while you're idle, after it stays that way `weapon_hold` seconds (3). Swaps mid-fight (Abyssea red-procs) and Dread Spikes weapons are ignored.
  * Lines go out 1.5 seconds apart by party slot, so four players never post at once.
  * A teammate's profile comes before the `job_weapons` / `pools` guesses. Without one, the weapon skills you see them use are added to their list.
* **Learning.** Every AutoAttack learns, for every player in the party (Vayne included): each WS's damage, the skillchain damage each closing WS makes (as Light-equivalent) and magic burst damage. It's saved to `data/aa_learned_<Character>.lua` every 2 minutes, on zoning, logout and unload.
  * `aa_knowledge.lua` is the master. At load both are read. Since v4.98 the learning file keeps what was learned on this PC since the master, and the master lists what it already holds, so nothing is counted twice and nothing is lost. Older files convert themselves.
  * The newest `learn_window` (60) samples make each figure, so gear changes show quickly.
  * Per mob type: the player's figure for that mob is blended with their all-mob figure x how hard the party hits that mob type (`mob_k` 5). A new mob type is right after a kill or two.
  * A sample under 25% of a settled average (20+ samples) is skipped unless 3 come in a row (`odd_ratio`, `odd_min`, `odd_repeat`).
  * Only real weapon skills count: DRK Weapon Bash (which arrives with Ruinator's ID) is ignored since v4.98.
  * The plan uses learned damage first (that player's, then the party's, after `learn_min` samples), then the built-in figures. Each skillchain also counts the fillers' learned magic burst x `mb_weight`.
* **Sharing.** On `aa fight` and when a player joins, every AutoAttack posts a short digest (`aa~g d`). Whoever knows the most about a player sends those entries (`aa~g k`), and the others take any entry with more samples than theirs.
* **Master file.** When a release is built on MarksPC, `make_release.py` adds the new samples of every `data/aa_learned_*.lua` (and the entries teammates sent) to `aa_knowledge.lua`, records what it took, and ships it; `aa update` downloads it (`extra=` in `manifest.txt`).
* **Party stats and report (v4.99).** Only Shadow's log files can be reached, so every AutoAttack reports over hidden party lines:
  * `aa~g s` every 10 minutes: its own engage time after the party leader picks a mob (and why, when over 5s: other mob, casting, mob coming, far, dead, AA off), WS landed / missed / interrupted, out of range and can't see messages, deaths, errors, learned samples not yet in the master.
  * `aa~g e` right away for a death, an error or a watchdog restart. Every other AutoAttack shows and logs it as `PARTY-EVENT <name>: ...`.
  * The leader (PULL mode) writes a `PARTY REPORT` every 10 minutes from what its own game sees (kills per hour, each player's WS, skillchains by type, WS that closed one, magic bursts) plus each member's line. `//aa report` (or `/p aa gsc report`) asks everyone now and prints it after about 10 seconds.
  * The knowledge sync also carries the per-mob-type figures.
* **v5.00:**
  * Members in `aa fight` remember the leader's mob. If they're still engaged on the mob that just died, they switch to it at once (`FAST-SWITCH`); if idle, they attack it.
  * The leader's hot-switch hold also ends (after 1s) once every party player in range is on the mob.
  * Filler jobs (RDM, BLM ...) magic burst while the group skillchain is active (`burst = true`), and hold weakness nukes while a skillchain step is live so they land as bursts (`nuke_hold = true`). A skillchain bursts every element it carries (Light: fire, thunder, wind, light; Fusion: fire, light ...), with a 7s window.
  * Damage learning compares a low sample only with samples at similar TP (`tp_band`, `band_min`).
* **v5.47:**
  * `aa fight` members never block the leader's mob after a targeting miss (it cost a member about 20s on every other mob in a tight pack); an existing block on it is lifted. Members' `PARTY-STATS` now include `target give-ups N (leader's mob M)`.
  * The group skillchain's look-ahead only counts on a teammate under 1000 TP when their TP gain gets them there in time (same `tp_project` check as v5.04), so a closer isn't spent on a weaker skillchain betting on a WS that won't come (THF: Shark Bite's Fragmentation instead of Rudra's Storm's Darkness).
* **v5.78:** `aa fight` members: when the target packet misses the leader's mob, the engage packet (names the mob by ID, no cursor needed) goes first, twice per mob; then `/assist <leader>` and the target packet take turns. `engage_direct = false` in `party` turns the first part off. `ENGAGE-STUCK` now times from when the member was last engaged (no more false "48s" reports when the bats respawn) and its short line has the player status (`s<status>` after the distance).
* **v10.34:** the pop farm's bag scan is cached (frame stalls on slow PCs); no more /targetoff every 1.5 s.
* **v10.33:** lighter on old laptops: no shared log without Bridge, fewer and later file writes.
* **v10.32:** a farm that reaches its goal stocks up, then goes to Mog Garden (`nav.farm_done_then`).
* **v10.31:** the stock-up takes items from your satchel / sack / case instead of buying them.
* **v10.30:** WAR/DNC uses Curing Waltz III / II on itself under 45% HP.
* **v10.29:** GSC keeps what it learned about teammates' timing across reloads (no more breaking a teammate's own chain after a reload).
* **v10.28:** a pop farm's wait for a ??? ends on time (it could sit 40-50 min).
* **v10.27:** a farm whose task died is started again; the trails save no longer freezes the game.
* **v10.26:** Attohwa's miasmas are only what is up now: stalls by one are not learned as walls, and the old ones are taken out.
* **v10.25:** farm fixes from the logs: no cursor flapping on mobs in the open; Abyssea stays for an NM due soon; DI Trusts after the Elvorseal; a vendor's refused item skipped for a day.
* **v10.24:** one-way spots (cliffs dropped off, never climbed) are known; a way that would climb one takes the walked way round.
* **v10.23:** falls off cliffs are caught whichever way the height runs, and each one over 2.5y is logged.
* **v10.22:** AA no longer loads GearSwap (`gearswap_autoload = 'always'` brings it back).
* **v10.21:** `aa nav <Abyssea zone>` goes by Horst's teleport; `aa nav` opens doors it is stuck at (Temple of the Goddess).
* **v10.20:** drops off cliffs of any height are kept as one-way links (each one is logged).
* **v10.19:** trails know one-way ground: a link goes the way you walked it, so a ledge you dropped off is never climbed.
* **v10.18:** trails look at where you are every 0.5s, so running (by hand too) records the walked links, not only the ground.
* **v10.17:** `aa nav survey` goes on where the last one left off (`... all` redoes every place); its own walls no longer pen you in.
* **v10.16:** the survey runs again (v10.15 stopped right after listing its places).
* **v10.15:** the survey's walls really are gone round now (the way's blocks were dropped when you stood near one); same stall three times -- on to another part of the zone.
* **v10.14:** a cutscene door's cutscene is ended at once and the survey moves on past it; the survey's go-round-walls works now.
* **v10.13:** a door that starts a cutscene is remembered and never clicked again; walks go round it.
* **v10.12:** `aa nav survey` goes round walls it stalled at (another way each time), does your floor first and skips places behind a wall it could not pass.
* **v10.11:** no more jittering right over a goal that is on another floor (survey of Upper Jeuno, Chocobo Stables); the survey reports it as not reached.
* **v10.10:** `aa ko raise` / `aa ko home`, while KO'd: take the raise (or the next one offered), or back to the home point now. Bridge's Accept raise / Go home buttons send them.
* **v10.09:** aa farm di: no raise within 5 minutes after a KO = home point, then the farm carries on.
* **v10.08:** KO'd while a farm runs: the raise is always taken and the farm goes on, no "raise" word needed (`noraise` turns it off for a farm). KO'd while no farm runs: AA does nothing, no raise and no home point.
* **v10.07:** every PC's walked trails are merged into aa_trails.txt at release and shipped; routes use everyone's walked ground.
* **v10.06:** aa farm di always takes the (free) raise when KO'd; other farms still need "raise".
* **v10.05:** ways use the walked trails (where the mesh has none, or they aren't much longer); aa nav survey [zone] walks a zone's stall spots / NPCs / edges by itself and reports what it couldn't reach.
* **v10.04:** trails are 3D (x, y and height): every walked cell, its average spot and the links walked between cells.
* **v10.03:** trails -- the ground you walk and where you stall is kept per zone (data/sync/trails_*.txt); aa nav trails shows it. Next: routes use it.
* **v10.02:** Abyssea: under 60 min stored on the way in, visitant status is set to 120 min (2 stones) before the Trusts.
* **v10.01:** Stock Up gets the Emporox's Ring by itself on every PC (his menu is learned); the trip waits for the Ethereal Ingress instead of walking across Reisenjima.
* **v10.00:** No OneDrive any more: what AA learns for the other PCs goes to `data/sync/` on every PC, and Bridge carries it through #aa-learnings.
* **v9.99:** AA log files are kept one month (31 days; dev.log_keep_days to change).
* **v9.98:** every PC keeps an AA log file (level 2, data/logs, kept for good) that Bridge sends to #aa-learnings hourly; dev.share_log = false turns it off.
* **v9.97:** Stock Up / `aa buy empring`: no Sneak / Invisible in Reisenjima near the entrance and near Emporox.
* **v9.96:** a Dark Miasma that takes a counteragent and stays gets up to 3, then the way round; each release writes a "what it learned" summary (realeases/learned vX.txt).
* **v9.95:** a Dark Miasma still there after a counteragent gets no more of them, and the mesh way goes round it until it is gone.
* **v9.94:** out of M. Counteragent at a Dark Miasma: crafts up to 12 on the spot with the craft addon (recipe key item + materials in your inventory), then the farm carries on.
* **v9.93:** Abyssea farms call Trusts only after the Visitant status is got / topped up at the Conflux Surveyor.
* **v9.92:** `aa buy stockup` goes for a missing or empty Emporox's Ring also while AA doesn't know his menu: take the ring by hand that once (3 min), AA learns it.
* **v9.91:** Horst: the pick AA asked you for is kept for that place even when it lands in a Maw zone AA didn't know.
* **v9.90:** red proc again on every new spawn of an NM (the same mob id was "done" for the whole session after the first).
* **v9.89:** Abyssea - Attohwa: a Dark Miasma in the way gets an M. Counteragent traded to it (or a loud note when you have none).
* **v9.88:** no Sneak / Invisible on the walks back to a camp the farm is still working; the next camp gets them again.
* **v9.87:** visitant status: stored time used alone while over 20 min -- the Surveyor sets the status (1 stone = 72 min, 2 = 120), so a stone on top of stored time was mostly wasted.
* **v9.86:** aa farm matches partial names ("itzpap scale") and opens a pick window when several items / NMs match; all nine Abyssea Maws known (Horst -> Maw -> in).
* **v9.85:** no raise is taken when KO'd unless the farm was started with "raise" (aa farm di raise, aa farm <item> 5 raise).
* **v9.84:** `aa buy stockup` (or `aa stockup`) also gets a new Emporox's Ring when yours is gone or has 0 charges (500 Escha Beads; nav.stock_empring = false: not). Take it by hand once with `aa buy empring`: AA now really learns it.
* **v9.83:** aa farm di: the waiting spot in each DI zone is 5-8y off the recorded one, a new random one each visit (farm.spot_jitter).
* **v9.82:** drops crawl skips mobs already found with no drops and starts again after a reload; the Unity Wanted NMs' coffers and materials are in the drop list.
* **v9.81:** Unity farm: another Wanted objective of the same zone is cancelled first -- only the farmed NM's objective is on.
* **v9.80:** Unity Wanted farm: aa farm unity <NM> [fights] -- sets the Records of Eminence objective, nearest Ethereal Junction, fight, again; aa farm <its drop> [count] too.
* **v9.79:** aa drops crawl also reads the drops of NMs only the mob list knows (Unity Wanted, Voidwalker NMs); aa drops <name> finds their zone.
* **v9.78:** aa pops names where a pop item comes from when no monster drops it (Zeni from Sanraku, Gobbie box, Auction House, quests).
* **v9.77:** Abyssea - Vunkerl and Abyssea - Uleguerand: every ??? NM's pop added (30 NMs) -- every Abyssea zone now has its pops.
* **v9.76:** Abyssea - Misareaux: every ??? NM's pop added (Cirein-croin, Cep-Kamuy, Amhuluk, Sobek ...) -- aa farm Cirein-croin's Lantern has a plan now.
* **v9.75:** DI farm: no more short freeze once per dragon (the Elvorseal NPC's way is looked up once).
* **v9.74:** aa farm tomb no longer takes a party member in another zone for Master Level 0 (wrong Level Sync, Trusts held back); warp rings: no more false "did not go off".
* **v9.73:** Any reload keeps the fight mode, fight spot, aa fight following and the running farm; aa farm tomb never leaves a fight and fights at the camp you are already at.
* **v9.72:** aa farm tomb: the leader walks, the party follows (no more members wandering or the repeated camp line); cursor cleared before walking; fights at once on arrival; camps taken only after 3 checks.
* **v9.71:** aa farm tomb rests before a walk only when the way passes low-HP aggro mobs (Hati, skeletons).
* **v9.70:** aa farm tomb: Level Sync only when Master Levels differ, set before the Trusts are called (no calling them twice). Tomb stealth corrected: Hati / Spartoi hear you (Sneak), bats are passive.
* **v9.69:** Walking out of the Mog House, learned in one town, works in the rest of that nation's towns.
* **v9.68:** aa farm tomb: Invisible only in the tomb (bats don't aggro; Hati / skeletons see you); everyone's HP up before walking to a camp.
* **v9.67:** aa farm tomb: Level Sync only when nobody is fighting, and one already on is kept (changing it sends the Trusts away).
* **v9.66:** aa farm tomb finishes the fight before leaving a camp (taken / quiet) or setting off for one.
* **v9.65:** aa nav to a named spot that isn't an NPC (aa farm tomb's camp) ends at the spot -- no repeating walk-that-way line.
* **v9.64:** aa farm tomb: fights from the middle of the bats up at the camp (and keeps that spot), not the learned average.
* **v9.63:** Trusts are called only while standing still -- no more interrupted casts on the way.
* **v9.62:** Characters who cast Sneak and Invisible buy no Silent Oil / Prism Powder (aa buy stockup, aa farm tomb, trip stock-ups); nav.pots_keep back to 36.
* **v9.61:** aa farm tomb: the whole party stocks up and goes down to the bats (aa farm tomb join), Level Sync once the lowest Master Level and the leader are both in the tomb, the camp picked once everyone is down.
* **v9.60:** Domain Invasion: a Trust on cooldown no longer holds pulls -- the dragon's adds are fought right away.
* **v9.59:** DI farm: the walk to the Elvorseal NPC ends once you're there -- it no longer sets off later and pulls you away from the dragon spot.
* **v9.58:** DI farm after a crash / reload / lost connection: a dragon whose last word came before AA was listening again is taken as over after 15 min (12 after its adds) -- on to the next dragon.
* **v9.57:** DI farm calls all its Trusts before the Elvorseal, and walks straight to the dragon spot (the route's last point) on the mesh.
* **v9.56:** DI farm: waits for the stock-up; rings on their reuse aren't tried; 'no longer sense' only ends a dragon whose invasion had begun.
* **v9.55:** DI farm: a dragon with no word for 15 min after its adds is taken as over (on to the next); aa nav unstick closes the Escha NPC menus.
* **v9.54:** Farm lean mode never unloads GardenHelper, MuleLogger, findAll (nor AutoAttack, GearSwap, Bridge).
* **v9.53:** aa farm di / beads: 'no longer sense the monster presence' ends that dragon and the farm moves on.
* **v9.52:** aa nav unstick also closes the last menu any NPC opened (not only AA's).
* **v9.51:** The Escha way out reads short: Confluence -> Qufim Island > HP -> Misareaux Coast > Confluence -> Escha Ru'Aun.
* **v9.50:** Escha Zi'Tah -> Ru'Aun: out by the Confluence, Home Point to Misareaux Coast, in by its Confluence (no more back into Zi'Tah).
* **v9.49:** The Undulating Confluence out of Zi'Tah / Ru'Aun is planned from anywhere in the zone, not only when it's in sight.
* **v9.48:** Eschan Portals / Veridical Confluxes are only used within their own zone; Escha zones are left by their exit (the way you came in).
* **v9.47:** Tomb camps within 40y of skeletons / undead are tier 3.
* **v9.46:** aa farm tomb picks camps by tier: no other mobs near first, then others out of aggro range, undead (low-HP aggro) last.
* **v9.45:** Mog House doors learned on foot: after you walk in / out once in a town, aa nav walks you in and out there.
* **v9.44:** aa nav mesh rec hands you the controls (stops the farm / trip); aa nav mesh stop keeps the walk and AA carries on.
* **v9.43:** Walks you record (aa nav mesh rec / stop) are now the preferred ways in that area, not only where the mesh has no way.
* **v9.42:** Mob farms go for the nearest one on foot (the way round the walls) and stick with it -- no running back and forth between two.
* **v9.41:** Mob farms go for any mob of that name within 50y, and walk the busiest area round in a loop instead of back and forth.
* **v9.40:** A farm keeps AutoAttack on (a fight fought off during it no longer leaves it walking with nothing pulling).
* **v9.39:** A needed NM seen up comes first (go where it was seen; re-route to a closer one that's up); camps walk every spot before "not up"; no 23 s camp restart loop.
* **v9.38:** The 3-5 s game freezes when a walk mesh was read (or the ways weighed) are gone: AA's slices now really wait a frame between them.
* **v9.37:** Frame stall lines show AA's memory before / after and the longest AA work in the stall.
* **v9.36:** Freeze finder: any handler or task that holds the game over 250 ms is logged with its place in the code.
* **v9.35:** Farm plans kept on disk (remade when the lists change), walking lengths kept and shipped, the ways to a step weighed in parts; timing in the log.
* **v9.34:** Learned walking paths and recorded routes are walked smooth: loops / back-and-forth taken out, straight where the mesh is clear.
* **v9.33:** Every PC's learning (mob spots, NM timers, nav tricks, routes) reaches the release PC: kept in data/sync/ where there is no OneDrive folder, posted hourly to #aa-learnings by the Bridge bot (v1.16.0), merged at release.
* **v9.32:** The short walks to shops, trade NPCs, the Mog House and NPCs a friend used go by the mesh (they ran straight, into walls); `aa stop` ends them and a stock-up
* **v9.31:** `aa update` works again (v9.30's file list had 4 wrong sizes), and a wrong size in the list no longer blocks an update
* **v9.30:** Doors / gates are opened when in the way; objects that move you (the tomb's ???) are part of mesh ways (learned + shipped). aa stop ends farm tomb. Stalled trips restart. Stock up before Joachim's stones.
* **v9.29:** `aa buy stockup` (or `topoff`) tops up your inventory to 36 Prism Powder, 36 Silent Oil, 36 Red Curry Buns, 1 Instant Warp and 1 Instant Reraise III: it travels to the Curio Vendor Moogle and Asrahd and buys only what is missing (not while a farm runs). `aa update` works again (wrong file sizes in the manifest).
* **v9.28:** `aa farm tomb`: party Master Level camps in King Ranperre's Tomb -- sync to the lowest ML, down via king1, the first free Locus Dire Bat camp, aa fight. Camps learned as you pass (`aa farm tomb scan | camps`).
* **v9.27:** Mob farms (aa farm Canyon Eft) farm the busiest area of the mob's spots, not the outskirts; `aa farm <mob> all` for every spot.
* **v9.26:** aa farm beads / di: free raise waited for (no Home Point); dragon timing learned (next one and when, in aa farm status); 3-min stall watch; Bridge status; beads / dragon / NM kill totals (`aa farm totals`).
* **v9.25:** KO'd during aa farm beads / di: waits 2 min for a raise before the Home Point; the beads farm carries on by itself.
* **v9.24:** KO'd: a raise offered is taken, else home point after 20 s; then the same farm starts again. Camping a killed NM says when it spawns.
* **v9.23:** Each place an NM was seen (20y+ from its listed spots) is added to its camp route, instead of an average of all sightings.
* **v9.22:** Kills of every NM (Adze, Minhocao too) are kept across reloads; removed bad nav spots stay removed, also from the shipped data.
* **v9.21:** Learned escape / wider-corner points are used (and learned) only where the mesh has floor.
* **v9.20:** Mesh ways keep 1y off the corridor's edges (no more cutting past rocks); conflux trips no longer cut short at the conflux.
* **v9.19:** Gaze moves (Tefenet's Mortal Blast, an instant KO): AA turns its back until the move is over, then faces the mob again.
* **v9.18:** Conflux teleports wait for the walk there (no second walk at the same time); a step stuck on the way tries a conflux next, then waits 5 min; bad wedge spots from that removed.
* **v9.17:** Lean mode (`aa farm beads`) keeps the Bridge addon loaded.
* **v9.16:** A walk that will need both Sneak and Invisible puts Sneak on first, then Invisible (a Silent Oil after Invisible took it off).
* **v9.15:** NMs in sight watched (up / claimed / killed, by whom) and logged to data/nm_log/; someone else's NM pauses its farm step; a ??? that ignores a trade no longer counts as a failed step.
* **v9.14:** Farm status written every 30 s to data/remote/<you>_farm.txt (for the Bridge addon).
* **v9.13:** Visitant top-up / restock for a loop under way only needs the time its remaining steps take.
* **v9.12:** Leaving a step for a needed NM in sight no longer counts as a failed step.
* **v9.11:** Remote inbox: data/remote/<you>.txt -- aa commands, reload AA, gs commands, waits; results in <you>_out.txt.
* **v9.10:** A pop step is picked only once all its key items / pop items are held.
* **v9.09:** Robust unstick (back up, angles, 8-20y right/left), what works is learned and used by every later path.
* **v9.08:** A step ending no longer stops the fight with a mob on you; low time + low pots: out to restock, back in.
* **v9.07:** Weapon skills held while a mob's damage-absorbing move (Glavoid's Gorge / Disgorge) is on; learned per mob.
* **v9.06:** Prism Powder / Silent Oil topped up to 72 each (was 36).
* **v9.05:** Visitant top-up uses your real time left (the menu's number is the full length).
* **v9.04:** No Sneak/Invisible items used to hide from the mobs the farm is hunting.
* **v9.03:** Conflux hops inside Abyssea never pick "Cavernous Maw" (that's the exit).
* **v9.02:** After fighting a mob that attacked you, the farm's current mob list is put back (not an old one).
* **v9.01:** Each weakness WS is tried 3 times in all, counting tries before the hint.
* **v9.00:** After a reload, no Surveyor trip while visitant time is over 15 min.
* **v8.99:** After the weakness hint: each matching WS's tries x/N and how many red proc tries are left.
* **v8.98:** Any kill of a farm NM is kept on disk; a new farm / reload waits out its respawn.
* **v8.97:** A needed timed NM in sight (75y) is taken on any farm walk, not walked past.
* **v8.96:** Pop farm walks go round NMs whose items you already hold (no early kills); never pulled.
* **v8.95:** Spots where walks wedge are learned and shipped; every mesh way turns wider there from then on.
* **v8.94:** Farm chase / respawn walks follow the points (no corner cutting), turns wider when wedged.
* **v8.93:** Stripped gear (Dustvoid) put back (checked every second); no /attack off on claimed mobs; farm buffs paced.
* **v8.92:** Pop farm takes a needed timed NM (Minhocao, Adze) it sees up nearby, before the step it was on.
* **v8.91:** Farm walks fight mobs attacking you first; no Sneak/Invisible items while under attack.
* **v8.90:** `aa farm status` fixed (gave nothing); shows the last farm's loop when none runs.
* **v8.89:** Abyssea lockout minutes read right (colour codes); red line once, countdown once a minute.
* **v8.88:** Visitant at 15 min: the step ends, conflux to the Surveyor, top up -- or out for stones and back in.
* **v8.87:** Pop farm fights mobs that attack you before walking on; stuck walks ask the mesh again.
* **v8.86:** Farm route corners: mesh way round first, wider of the corner, kept for next time.
* **v8.85:** `aa farm status` shows the farm loop: steps done of the loop, key items x/y, step now, steps left, time to finish the loop.
* **v8.84:** In farms AA runs well inside melee range and hits, no standing back waiting for Provoke.
* **v8.83:** `aa farm status`: items gathered, the NM's key items x/y, run % done, time in vs expected.
* **v8.82:** Abyssea re-entry lockout ("must rest for another N minutes") read from chat and waited out, with a status line every 30 s.
* **v8.81:** Conflux Surveyor and Joachim answered with their menus hidden (as Horst), so the server takes AA's answers.
* **v8.80:** At Horst, the teleport straight into the Abyssea wanted comes first (no detour via another).
* **v8.79:** NPC menu answers sent with the client's update request first (Joachim, Surveyor).
* **v8.78:** A ??? that doesn't answer waits 3 min (not a failure); a farm that stops by itself leaves AA in assist mode.
* **v8.77:** Stuck check on the walk to a route fixed; 90 s with no headway gives up the step; leaving the zone ends it.
* **v8.76:** The walk to a farm spot is planned again when the way left grows by 15y.
* **v8.75:** Each load frees the GearSwap slots a red proc locks.
* **v8.74:** A timed NM claimed by someone else: said in chat with who and when, other steps meanwhile, back later.
* **v8.73:** Real weapons kept on disk for red procs; armor freed at the end; fixed after a reload mid red proc.
* **v8.72:** Red proc: Amnesia waited out, a WS that didn't go off isn't a try; Energy Drain last in a hint.
* **v8.71:** The abyssite's "darkness" hint is read.
* **v8.70:** aa farm says what each step is for, why it walks instead of teleporting, and how far it has to go.
* **v8.69:** Red proc during aa farm only for key items you lack; mesh kept through a pop farm.
* **v8.68:** Stuck: run on at an angle past the object (left / right), no stepping back.
* **v8.67:** Invisible off before talking to warps; visitant time read from chat.
* **v8.66:** Stuck on the walk to a farm route: side step + a new mesh way (not a straight run).
* **v8.65:** After an abyssite hint only that element's red proc WS (4 more each), then full damage.
* **v8.64:** TH mode on for every kill step of aa farm <pop item> (mobs for pop items, NMs).
* **v8.63:** Mesh looks 30y around you for a way out; an Abyssea walk with no mesh way loses to a conflux.
* **v8.62:** Visitant status: the farm waits up to 3 min for your pick instead of stopping; menu packets logged.
* **v8.61:** Warp NPC answers given by hand (Horst) are learned and replayed.
* **v8.60:** A warp destination taken by hand is saved (per character) and used even when the menu bits say locked.
* **v8.59:** Abyssea farms from town: stock up first, then Joachim and Horst.
* **v8.58:** Traverser stones from Joachim by packet (answer 2 s in, retried); Joachim never learned as a zoner.
* **v8.57:** Abyssite of Discernment hints: the hinted element's red proc WS go next.
* **v8.56:** Red proc WS held only for a move the NM readies (not its plain swings).
* **v8.55:** Red proc: 3 s after the NM's move, the WS that procced kept per NM and tried first, chat stagger line counts.
* **v8.54:** Visitant status: stored time first (no stones), then a second talk adds stones.
* **v8.53:** A warp menu that stops half way is closed after 6 s (and on unload); aa nav unstick.
* **v8.52:** Abyssea teleport picks by the mesh's walking distance; a farm held on its way says why.
* **v8.51:** No Sneak / Invisible while aa farm is on its route (only on the way there / to the next step).
* **v8.50:** aa farm's walk to its route asks the mesh again when it had to run straight (rocks / ledges).
* **v8.49:** ??? spots for pop farms read right (the height was taken as the map's y).
* **v8.48:** Pop farm skips (and says how to add) a mob with no spawn spots; aa farm spot <mob>; Hieracosphinx spot shipped.
* **v8.47:** Gear a mob takes off goes back on once Encumbrance wears off.
* **v8.46:** Red proc status: "red proc attempt 14/20: Seraph Blade (sword) - (round2)".
* **v8.45:** Timed NM not at its spot: other pop steps meanwhile, back in 5 min; an NM is up only when targetable.
* **v8.44:** No food in Abyssea farms / red procs; red proc WS held while the NM readies a move or casts; the pop farm survives a step's NM dying.
* **v8.43:** Red proc weapon skills in Mark's order: dagger, sword, great sword, scythe, polearm, club, staff (nav.redproc_order).
* **v8.42:** Red proc counter in chat: round, WS x of the ones you can do, of 13, and the NM's HP.
* **v8.41:** The Abyssea teleport check prints your position, the step's, and the ways it weighed.
* **v8.40:** The nearest warp NPC is measured from where it stands (a far Veridical Conflux looked 1y away).
* **v8.39:** No more nav.lua:2863 errors at a Veridical Conflux; Surveyor menu-close no longer learned.
* **v8.38:** A Veridical Conflux no longer picks a warp to itself.
* **v8.37:** Visitant time read from the buff timer and saved; 60+ min left at start: no Surveyor trip.
* **v8.36:** A warp within the zone (Veridical Conflux) finishes when you've moved -- no waiting for a zone change.
* **v8.35:** Conflux Surveyor: your learned answers, a 2 s wait and one retry; option 2 / 3 by visitant state.
* **v8.34:** Conflux Surveyor answers learned from you once; no visitant status -> loud stop.
* **v8.33:** A warp destination you take by hand (Horst -> Abyssea - Tahrongi) is learned as unlocked.
* **v8.32:** Horst's teleport not unlocked: loud message and the next best way into Abyssea (no more waiting).
* **v8.31:** Abyssea farms always go in by Port Jeuno: Joachim (stones), then Horst to the Maw.
* **v8.30:** Before Horst's Abyssea teleport: Joachim tops traverser stones up to your cap (no menu).
* **v8.29:** Abyssea: visitant time topped up before a loop it wouldn't cover; no stones -> out to Joachim and back in.
* **v8.28:** Abyssea farms: traverser stones, the trip in, visitant status (reuse / +60 / 120), Conflux teleports with loud warnings, no menus; Invisible off before ??? trades.
* **v8.27:** The Dimensional Portal into Reisenjima wins (walk on = one warp hop); rings on their recast aren't offered.
* **v8.26:** aa getempring lists the devices it sees and the ways it weighed.
* **v8.25:** A portal / maw within 60y straight into the zone you're headed to always wins over warping out.
* **v8.24:** A Dimensional Portal right there beats warping out to town; a ring worn at AA load waits its equip delay.
* **v8.23:** aa getempring / aa buy empring -- a new Emporox's Ring (old one dropped), wardrobe 6, used, warp out.
* **v8.22:** aa farm <item> turns GearSwap's TH mode on for the NM that drops it (first hit), off after.
* **v8.21:** Sneak / Invisible for an NM only when it is up; popped NMs aren't learned as aggro.
* **v8.20:** Red proc armor comes off when a WS takes over 5% (was 10%).
* **v8.19:** Trust sets 'farm' / 'redproc' per job; red procs take armor off (2 at a time) when a WS hits for over 10%.
* **v8.18:** aa move target ('melee') is on while aa nav / aa farm run; back to your setting after.
* **v8.17:** The Voidwalker farm fights only the mob that aggroed (by ID) -- no switch to the next one of that name.
* **v8.16:** Yacumama and the other San d'Oria Voidwalkers hunted in all 4 zones (+ Jugner Forest and [S]).
* **v8.15:** Stands still for Sneak / Invisible; Invisible put back after a Silent Oil drops it.
* **v8.14:** The Voidwalker /heal steps away only from mobs your Sneak / Invisible don't hide you from (always from true sight / sound).
* **v8.13:** A mob that attacks you unprovoked is learned and hidden from from then on (Bat Eyes in Beaucedine Glacier).
* **v8.12:** Supplies are topped up only when leaving a town (also mid-trip through one) -- never a trip back from the field.
* **v8.11:** Instant Warp / Instant Reraise III (Rare / Ex) stocked one at a time.
* **v8.10:** Leaving a town for the field: Instant Warp, Instant Reraise III, 36 Prism Powder / Silent Oil / Red Curry Bun topped up first.
* **v8.09:** AA walks go round true-sight / true-sound mobs that would aggro (Glacial Imps); Curio Moogle stop for Instant Warp / pots (36) before the next zone.
* **v8.08:** A Warp Ring GearSwap just put on waits out its equip delay.
* **v8.07:** Sneak / Invisible go on for mobs that aggro a 99 (lv 79+); Curio Moogle tops up stealth tools.
* **v8.06:** Any gate / door in the way of an AA walk is opened (Iron Bar Gate into Xarcabard [S]).
* **v8.05:** Voidwalker farm: per-zone hour (hunts the next zone instead of waiting), kill target (aa farm Feuerunke 6), two targets (aa farm Feuerunke Erebus), low-HP rest, history.
* **v8.04:** Review: the Trust travel hold can't get stuck; the Voidwalker attack watch makes less garbage.
* **v8.03:** Mesh kept during Voidwalker farms and freed right after reading; warp walks wait out NPC talk; wait line shows total kills.
* **v8.02:** Farms top Instant Warp scrolls up to 2 at a nearby Curio Vendor Moogle before setting off.
* **v8.01:** A warp ring that is already on and ready is used right away (no 11 s wait).
* **v8.00:** Farms call Trusts as soon as they are in the farm zone, before any /heal or fight.
* **v7.99:** Northlands Voidwalkers (Feuerunke...) are hunted in Xarcabard first.
* **v7.98:** The Voidwalker farm sees mobs attacking your Trusts from their attacks (the mob list didn't show it) and fights them.
* **v7.97:** The Voidwalker farm fights mobs attacking you or your Trusts during the respawn wait as well.
* **v7.96:** During a Voidwalker's respawn wait, AA waits at the spot that has the most of its spawn spots within the abyssite's reach.
* **v7.95:** Voidwalker beams under 12y are run straight (it stood still at 5y).
* **v7.94:** Voidwalker hunting: full beam distance, known spawn spots on a faint light, higher-tier beams avoided, kill counts kept.
* **v7.93:** Voidwalker farm keeps the target's hour from its last kill (saved): no /heal with the Colorful Abyssite until it is up.
* **v7.92:** The Voidwalker farm fights mobs attacking you before walking / resting on.
* **v7.91:** Voidwalker farm steps away from aggressive mobs before resting (/heal).
* **v7.90:** Trusts aren't called while AA is on the way out of a zone (warps, zone lines); they come once you're where you farm.
* **v7.89:** The Clear Abyssite is bought from Assai Nybaem with no menu from the start (answers built in).
* **v7.88:** Voidwalker farm: says whether a kill turned the abyssite up; scouting on a faint light is capped at 6 walks per zone.
* **v7.87:** Walking out through a zone line goes the right way (behind the arrival spot), e.g. King Ranperre's Tomb -> East Ronfaure.
* **v7.86:** A key item bought from an NPC by hand once is bought by AA with no menu after that (the Clear Abyssite for aa farm Yacumama).
* **v7.85:** Every Voidwalker NM (6 areas, tiers 1-4): `aa farm <name>` hunts it with the right abyssite (working up from Clear), `aa nav <name>` goes to its zone.
* **v7.84:** The Voidwalker farm hunts East Ronfaure and East Ronfaure [S] only.
* **v7.83:** `aa farm Yacumama` -- Voidwalker hunting: Clear Abyssite (tier 1) until it turns Colorful, then Yacumama every hour; /heal, follow the abyssite's beam, fight what pops.
* **v7.82:** Code review: walked zone lines are saved, the farm sees aa_config's mob_whitelist, a respawn-tracker error fixed, less per-frame garbage.
* **v7.81:** aa nav with a single match goes there right away (no list).
* **v7.80:** Warp Ring / Instant Warp / Warp go first when the zone's Home Point / Survival Guide is over 100y away (nav.book_near).
* **v7.79:** A farm camp that is one spot (all route points within 12y) is stood on, not paced back and forth.
* **v7.78:** Your home point is only learned from a warp that went off, into a zone with a Home Point (a failed Instant Warp had made Garlaige Citadel "home"); a Banishing Gate (or any gate you opened by hand once) in the way of an AA walk is clicked and opened.
* **v7.77:** All zone lines ship (318 more: second entrances like Sauromugue J-10 -> Garlaige Citadel); the nearest is used.
* **v7.76:** Warps that land outside the zone they're named for (Voidwatch dungeon warps) are planned as such; zone lines you walk through are learned, the nearest is used.
* **v7.75:** The walk to a warp NPC (Atmacite Refiner...) no longer stops short when the NPC loads mid-walk.
* **v7.74:** A warp of your own after talking to an NPC is no longer learned as that NPC's zone move; the wrong ones already learned (Greeter Moogle, Monberaux, gate guards...) are dropped.
* **v7.73:** Shops (Curio Vendor Moogle, Asrahd, Gate Guards) are never used as zone moves -- a buy followed by a warp had been learned as one.
* **v7.72:** An NM's window stays its minimum (60 min default); only a sooner pop lowers it -- a late pop no longer stretches it.
* **v7.71:** `aa farm <NM>` with the NM's window open waits on the NM's own spot through the placeholder's respawn, then kills the placeholder if it popped instead.
* **v7.70:** `aa update` / `aa update force` always report the walk-mesh check (all match, or what was downloaded); with nothing new to install it checks the meshes right away.
* **v7.69:** After `aa update` / `aa update force` every walk mesh and the mesh reader are checked against GitHub (sizes) and missing / wrong ones downloaded; `aa nav mesh check` any time.
* **v7.68:** `aa farm <NM>`: the NM's window after a kill in the minute line; once open, the farm also checks the NM's own spot between placeholder pops.
* **v7.67:** `aa farm <NM>` learns where the NM itself was seen and adds that spot to the farm route and the shipped NM list.
* **v7.66:** Starting on a cut-off bit of mesh (stairs, landings): AA steps to the nearest connected spot, then walks the mesh -- not straight at the goal.
* **v7.65:** Recorded mesh walks are joined into one net and AA takes the shortest way through them (not the walk's own loops).
* **v7.64:** `aa nav mesh rec` / `aa nav mesh stop`: walk a way the mesh is missing and AA uses (and ships) it; `aa nav mesh walks`, `aa nav mesh forget <n|all>`.
* **v7.63:** A goal on a part of the mesh you can't reach: AA walks the mesh to the nearest spot you can reach (within 20y), then straight on -- not straight from where you stand.
* **v7.62:** `aa nav`: walking into the next zone now counts the zoning and the walk on the far side, so a Home Point next to you wins when it's quicker.
* **v7.61:** AA checks every NPC and object near you against its NPC list and saves new, moved and confirmed ones per zone in `data/npcs` (only your current zone is in memory). `aa nav npcs` = this zone's tally, `aa nav npc <name>` = what AA saw. `nav.npc_learn = false` turns it off.
* **v7.60:** Mesh ways no longer take a straight leg up a staircase to another level (Ru'Lude Gardens: round the palace stairs to the Magian Moogles).
* **v7.59:** `aa nav` lists Warp Ring (to your Home Point, then on) from every zone, below the book / Home Point ways where there are some.
* **v7.58:** `aa nav` walks to a warp 12-50y away on the mesh too (was a straight line, into Whitegate's fountain), and to an NPC on his real level (Curio Vendor Moogle in Port San d'Oria, not the harbour under him).
* **v7.57:** Mesh walks start on the right floor in zones whose ground is at height 0 (Port Jeuno: a 17-leg detour into walls is now 3 legs).
* **v7.56:** Mesh walks cross missing stair steps between the pieces of a zone's mesh (Bastok Markets, San d'Oria, Windurst, Jeuno, Whitegate ...), and pick a level you can reach for an NPC. A misspelled name (`aa nav ashrad`) finds the closest spelling (Asrahd).
* **v7.55:** After `aa update` (or any load with meshes missing) every zone's walk mesh downloads in the background (`nav.mesh_auto = false` to turn off).
* **v7.54:** A zone mesh that can't be downloaded is reported in chat (was silent straight-line walking); `aa nav mesh all` downloads every zone's mesh up front.
* **v7.53:** Tracked drop rates count only from 25+ tracked kills (`nav.drops_min_kills`); fewer keep the server's grade with the tracked rate shown beside it.
* **v7.52:** `aa drops crawl` and `aa farm <pop item>` no longer stop with "attempt to yield across metamethod/C-call boundary".
* **v7.51:** `aa drops` reads ffxidb's drop table correctly (name, Average %, kills).
* **v7.50:** `aa drops` follows ffxidb's redirect (was "HTTP 301").
* **v7.49:** Typed `//aa drops` / `pops` / `redproc` / `find` / `where` work (were "Unknown command"); every mob's drops in the pop list, so `aa farm <item>` also offers regular mobs.
* **v7.48:** `aa farm <item>` keeps only the part of the pop list its plan needs in memory (was the whole list, ~3.9 MB).
* **v7.47:** `aa drops crawl` fills drop rates from ffxidb.com (tracked kills); `aa farm <item>` with several sources opens a pick list with the rates (`from <#>`).
* **v7.46:** 3D mesh walking without PlayerNav (AA's own `mesh/` copy; missing zones download on first use); NM drop lists complete (gear drops); an NM kill restarts its placeholder slot timer.
* **v7.45:** Pop farm does other steps (another NM, drops, ??? pops) while a timed NM respawns, then goes back for it; works for any NM drop; `data/pops_extra.lua` for your own lines.
* **v7.44:** Pop plans start with the NMs that spawn on their own (the long respawn wait), then drops and ??? pops.
* **v7.43:** Red proc: low-level weapon on before the pull, every WS once then again, main and sub job, no-damage Trusts in Abyssea. `aa farm <pop item> [N]` now walks the pop plan: kills for drops, pops NMs at their ???, fights them; Mog House storage warnings.
* **v7.42:** Red proc: on Abyssea NMs that drop key items AA swaps to low-level weapons and tries each red weapon skill twice until the red stagger, then your weapons back (`aa redproc`).
* **v7.41:** NM pop list (`aa_pops.lua`): `aa pops <item | key item | NM>` builds the pop chain plan with what you have.
* **v7.40:** Farm keeps going for a mob that drops out of sight (edge of range) instead of turning back.
* **v7.39:** The wait point between placeholder spots is a walkable point on the farm route (the plain middle was inside a wall).
* **v7.38:** NM placeholder that pops at either spot: the farm waits between the spots with both in sight; spot waits give up 2 min past their time.
* **v7.37:** NM farms keep to the listed placeholders (no more learning adds as placeholders); Bugbear Strongman reset to 16822421 / 16822426.
* **v7.36:** Farm waiting picks the spawn spot it can reach soonest after the pop (walk time counted); a pop due while busy elsewhere is kept until you've checked its spot.
* **v7.35:** The PlayerNav mesh stays loaded while `aa farm` runs (checked every 10 min; let go if AA grows).
* **v7.34:** `aa farm` remembers the kill times over an AA restart (data/rs_<char>.lua).
* **v7.33:** `aa nav <friend>` (asks where they are, travels and mesh-walks there, follows as they move); `aa where <friend>`; out of Sneak / Invisible: fight through by master level (ML 30+: up to lv 119, else 115) or stop.
* **v7.32:** Farms wait at the next spawn spot once the respawn is validated (deaths noticed by an empty spot count; spots from what farms saw).
* **v7.31:** `aa farm`: a mob behind walls isn't targeted until the farm has walked the mesh way to an open line to it; wedged spots: back along the way you came, then the way again.
* **v7.30:** No engaging through a wall after a stall; the target lock comes off while the mesh way goes round walls (back on when there).
* **v7.29:** `aa farm <NM>` keeps camping after every kill by default (`once` to stop at the first kill).
* **v7.28:** Run to a found mob: the farm no longer steers at the same time (the jitter that looked like a wall); a stall on the mesh way steps back and plans again instead of angled detours.
* **v7.27:** Respawn times validate from kill -> seen-again (not only seen spawning), pooled per mob name; the lists keep the resource time apart from the seen times and a validated flag.
* **v7.26:** Sneak / Invisible only when mobs that would aggro are coming up on the way, not for the whole route.
* **v7.25:** Shared sync folder for mob / NM learning; `aa farm <x> stealth`; stealth on `aa nav <route>`; trips stop when Sneak / Invisible can't go on and lv 120+ mobs are on the way (`force` to go anyway); mesh walk all the way in to the mob before pulling.
* **v7.24:** `aa nav` / `aa farm` walks use Sneak / Invisible past mobs that would aggro you (from the mob list); mob learning only while farming.
* **v7.23:** Mob list (aa_mobs.lua, 11,231 mobs) that AA keeps learning from (names, IDs, spawn spots, roaming, respawns); `aa nav <mob>`, `aa farm <mob>`, `aa nav mob <name>`.
* **v7.22:** Mesh ways keep up to 1y off the corners they wrap round (fewer bumps on the way to a mob).
* **v7.21:** Farms write learned respawn times / placeholders into the NM list (aa_nms.lua) as they go; releases ship them.
* **v7.20:** `aa farm` trusts a respawn time after 3 timed pops per mob (nav.farm_timed) and tells you the plan and how many pops are left.
* **v7.19:** A mob attacking you from range (casters): AA runs in to melee on the mesh way instead of waiting for Provoke.
* **v7.18:** Fix: AA's run at a mob silently fell back to straight lines whenever the mesh had to load -- it now always goes the mesh way (MOVE-MESH in the log).
* **v7.17:** Mesh walking back to the original straight legs (no corner smoothing).
* **v7.16:** `aa farm` tells you each respawn it times and confirms (N of M confirmed).
* **v7.15:** Mesh walking: straight legs again, corners only slightly rounded (nav.path_ahead = 1).
* **v7.14:** Mesh running keeps going until it reaches the mob (fixed "no way through" under ceilings, e.g. Oldton), and walkers look 2.5y ahead so corners are curves.
* **v7.13:** Farms patrol until each mob's respawn time is confirmed in-game (seen dying and spawning), then wait at the next spawn spot.
* **v7.12:** Mesh walking takes bends in short curves, like a player would.
* **v7.11:** Farms wait at the spawn spot for known respawn times (a line every minute) instead of running around; running at a mob goes round walls on the PlayerNav mesh.
* **v7.10:** `aa nav` / `aa farm` call your Trusts first in any zone that allows them, before walking on to the NPC / NM / route.
* **v7.09:** `aa nav` / `aa farm` trips walk you to a far warp NPC / Survival Guide / Home Point too (PlayerNav mesh), not just within 50y.
* **v7.08:** `aa nav` walks you all the way -- to the NPC / NM after the last warp, and into each zone line on foot -- on the PlayerNav mesh; mesh work no longer freezes the game (sliced / in the background, mesh kept 60 s while in use).
* **v7.07:** `aa nav <NM name>` walks you to the spawn spot on the PlayerNav mesh; `aa farm <NM name> [keep]` camps it -- kills the NM and its placeholders (placeholders standing on the spawn spots are learned), stops when it's dead.
* **v7.06:** No more weapons out / away / out again when a mob you killed respawns: its respawn (same ID) is treated as a new fight.
* **v7.05:** Smaller memory: garbage collected sooner, game data dropped when idle, slimmer item cache, `aa mem` shows what AA holds. `aa nav <NM name>` -- 2,268 NMs (aa_nms.lua, read only for a search).
* **v7.04:** `aa farm <route>` gets to the route first (trip there, then the PlayerNav mesh way to the nearest spot on it) and starts farming as soon as it's there.
* **v7.03:** `aa update` fix -- nav_mesh.lua has its own manifest key (older versions refused the v7.02 update); fetched on its own if missing.
* **v7.02:** `aa nav` / `aa farm` routes go round walls using PlayerNav's walk meshes (read from addons/PlayerNav, loaded only for a moment) -- routes can be a few points; getting stuck tries the mesh way round first. `aa nav mesh` shows whether the zone has one.
* **v7.01:** `aa farm <route>` goes back to the route ahead of where it left it after a fight (about 45 degrees, as far on as it is off the route), instead of doubling back.
* **v7.00:** STUCK (no attacks landed for 30 s) no longer fires right as you engage a respawned mob -- its timer restarts after any gap.
* **v6.99:** `aa farm <route>` never stops to look at a mob: it runs at it to melee range while AA provokes / shoots / engages on the way (holds only while a /ra or spell goes off).
* **v6.98:** `aa farm <route>` cuts U-turns at the route's ends and merges points under 3 yalms apart, so a recording started short of the end doesn't make it double back.
* **v6.97:** `aa farm <route>` sets `move_to_target` to `nav.farm_move` ('melee') while it runs, so AA runs in to the mob and hits it instead of pulling from where the farm stopped.
* **v6.96:** engaged in "melee range" but no melee round for 6 s: AA steps in closer instead of waiting (MELEE-STEP-IN); no more /targetoff spam with nothing targeted.
* **v6.95:** `aa farm <route>` walks straight at a targeted mob until it is inside pull range (no more standing 30y away).
* **v6.94:** `aa stop` also ends `aa farm <route>` / `aa farm beads`, the same as `aa farm stop`.
* **v6.93:** `aa farm <route>` follows the route to the spot nearest a mob off the route, and only then walks off it toward the mob.
* **v6.92:** `aa farm <route>` walks off the route (up to `nav.farm_reach`, 30 yalms) to whitelisted mobs outside pull range, then back.
* **v6.91:** `aa farm <route> [mob, mob ...]` walks a recorded route back and forth, stops to pull / kill whitelisted mobs it finds (AA in `aa pull roam`), then carries on from the nearest route point. `aa farm stop` ends it.
* **v6.90:** `mob_whitelist` entries can be mob IDs (`17555784`) or indexes (`419`, `"0x1A3"`) as well as names; the order still sets the priority.
* **v6.89:** the whitelist's order is the target priority: AA picks the mob highest on `mob_whitelist` (or the DI / elemental moblist, or aa pop's list) first, the nearest among equals. `whitelist_priority = false` = nearest first.
* **v6.88:** `aa nav <text>` lists every way to the zone when the hits hold one zone (e.g. `aa nav toraim` shows the Survival Guide too); every Survival Guide now has its spot in nav_zones.lua (34 added).
* **v6.87:** `aa find plates` runs findAll's `//find plates` (Sortie plate timers): `/p aa find plates` in party chat, `/t <name> aa find plates` by tell.
* **v6.86:** cancel on move (Retaliation after 5 yalms) works in `aa stop` too -- any time AA is loaded.
* **v6.85:** on a trip with more than one warp, `aa nav` waits until the zone on the way has loaded (plus `nav.zone_settle`, default 3 s) before going to the next warp.
* **v6.84:** every Unity warp destination in `nav_maps.lua` now has the spot where it lands (x / y, from LandSandBoat), so `aa nav` can compare Unity warps with the other ways.
* **v6.83:** `nav.prefer_warp = {['<zone>'] = '<warp kind>'}` puts the ways whose last warp into that zone is that kind first; shipped with Behemoth's Dominion = Unity.
* **v6.82:** `aa nav <route>` picks the way that lands nearest any point of the route (plus the walk left from there), and AA learns where Unity (and other) warps land so it can compare them.
* **v6.81:** `aa nav <zone>` also lists the fastest Unity warp (and every other warp kind) when the way is "warp to a city, then a warp there" -- before, only the 4 fastest showed and those were always Survival Guides.
* **v6.80:** MNK job block (Impetus, Footwork in its gaps, Chakra / Dodge / Inner Strength at low HP, sub job buffs, Asuran Fists / Howling Fist). A job missing from your `aa_config.lua` now uses its block from `aa_config_defaults.lua` instead of WAR's.
* **v6.79:** `aa con <command>` runs a Windower console command on other clients: `/t <name> /con <cmd>` (or `aa con` / `con`) on that player's client, `/p aa con <cmd>` on every party member's. `//cmd` = console, `/cmd` = game command. Friends only.
* **v6.78:** `aa find` searches key items too ("KI <name>: who has it"); `aa find ki <words>` = key items only.
* **v6.77:** `aa find` also runs findAll's own searches and passes the results on: `/p aa find cur galli`, `/t <name> aa find quest <words>`, `mission`, `next`, `title`, `aug` / `gear`, `pots`.
* **v6.76:** the `aa buy` list shows how many of each item you already have: `have 12+30` = 12 in the inventory + 30 in your other bags, `have -` = none.
* **v6.75:** `aa buy <text> [qty]` buys straight away when only one item at the shop next to you matches (`aa buy red cur 36` = 36 Red Curry Buns), even if other shops have more matches; several here or none here open the list.
* **v6.74:** `aa buy <text>` lists every match again, in two sections: "Available here" (the shop next to you) first, then "Available elsewhere". Only a single match, sold here, is bought straight away.
* **v6.73:** `aa find <item> [all]`: searches every character on this PC (you live, the others from findAll's saved data). `/t <name> aa find <item>` has that player's AA search their PC and tell you the results; `/p aa find <item>` has each party member answer for their own character (`all` adds the others on their PC).
* **v6.72:** `aa buy potion` lists every match in the shop near you (Potion, Hi-Potion, X-Potion ...), the exact name first; only a single match is bought straight away.
* **v6.71:** `aa buy <text>` only matches items of the shop near you: one match is bought straight away (no list to click), several open the list with just that shop's items, none near says where they are sold.
* **v6.70:** Shipped routes, shops and nav data reach every PC: `aa update` on the same version still downloads any shipped data file (`aa_routes.lua`, `aa_shops.lua`, `aa_navdata.lua`, `aa_knowledge.lua`, nav files) that is missing or differs from GitHub. `aa nav <route>` that isn't there says why; `aa nav routes` shows which shipped file is loaded. Releases merge the GitHub copies first, so a build on any PC keeps what the others shipped.
* **v6.69:** `aa farm beads` looks for the Domain Invasion when it doesn't know where it is: Zi'Tah (or the Escha zone you are in), then Ru'Aun, Reisenjima and round again, one question to each NPC. Stops when the connection to the server is lost.
* **v6.68:** `aa farm beads` scores higher: closes in until it hits (Quetzalcoatl), buffs while waiting instead of mid-fight, no Haste / Refresh on most Trusts (`farm.haste_trusts`, `farm.buff_trusts`), no Dia pull, and waits for a recharging Warp Ring.
* **v6.67:** `aa farm beads` recovers by itself when left alone: failed NPC picks are retried, open menus closed, it carries on after a defeat, and a guard restarts it after an error or 50 min without a kill (`farm.no_kill_mins`).
* **v6.66:** The Elvorseal + teleport picks for all three zones and the `di_` routes ship with AA: `aa farm beads` works on a new client without picking or recording anything.
* **v6.65:** `aa farm beads` runs lean: it unloads every addon not in `farm.lean_keep` and sets draw distance 1 while farming, and loads them back 60s after it stops (`aa farm lean on|off`). AA no longer loads the full item list before each trip.
* **v6.64:** `aa farm beads` no longer needs Unity chat: it sees the kill itself, keeps the last 20 kills in `data/farm_beads.lua` (`aa farm history`), starts from the zone after the last one, and asks the NPC every 30s until the Elvorseal is on offer.
* **v6.63:** `aa farm beads` waits at the NPC until the Elvorseal is ready: Apururu's line, or 6 min after the last kill in Reisenjima / 3:20 elsewhere (`farm.elvo_wait`).
* **v6.62:** `aa farm beads` walks back to the end of the zone's `di_` route once the adds near you are dead, ready for the dragon (`farm.home = false` turns it off, `farm.home_clear` = how far to look for DI mobs, 30).
* **v6.61:** `aa farm beads` takes the Elvorseal and then the NPC's teleport to the DI. Pick both by hand once per zone (Affi / Dremi / Shiftrix); AA remembers them. With the Elvorseal but still at the NPC it goes for the teleport, and never runs to a `di_` route more than 100y away.
* **v6.60:** `aa farm beads` never heads for the DI without the Elvorseal: it goes to the zone's NPC first (the Elvorseal teleports you to the DI).
* **v6.59:** `aa farm beads` warps out with the Warp spell whenever it can be cast (main or /BLM sub); the Warp Ring only when it can't.
* **v6.58:** `aa farm beads` fights only the DI dragon and its adds; never uses the Dim. Ring when you are already in Reisenjima; without the Elvorseal it walks you to the zone's Elvorseal NPC.
* **v6.57:** `aa farm beads` without a recorded route stays where the Elvorseal teleport put you, and doesn't run anywhere until the dragon or its adds are up.
* **v6.56:** `aa farm beads` waits at the Elvorseal NPC until Apururu announces the next dragon in that zone (or 3 min after the last kill) before asking for the Elvorseal.
* **v6.55:** `aa farm beads` turns you back to your target whenever you face more than 30 deg away from it.
* **v6.54:** `aa farm beads` turns the group skillchain off while it runs, so the WS goes at 1000 TP (no TP saved for chains).
* **v6.53:** `aa farm beads` fights with `aa pull roam` (no home spot): no more running back and forth between the adds.
* **v6.52:** `aa farm beads` reads a Dim. Ring's own reuse timer (it said a ready ring wasn't); not ready: says the time left.
* **v6.51:** warp rings (aa nav / aa warp / aa farm beads) wait 8s after zoning, check the ring is really on (equip again if not), and try the ring a second time when it doesn't go off.
* **v6.50:** `aa farm beads` saves the last dragon kill (data/farm_beads.lua) and after a restart goes for the zone after it; `aa farm beads next` works.
* **v6.49:** `aa farm beads` runs in to the dragon (move_to_target melee while farming) and fights from its shoulder (70 deg off its nose: away from breath and tail).
* **v6.48:** while you record a route (`aa nav rec` ... `rec done`) nothing of AA moves you: the fight, nav / route walks, follow / stacking and `aa farm beads` wait until you finish.
* **v6.47:** `aa farm beads qufim` / `aa farm beads naga` ... -- start the bead farm with that zone's dragon (zitah / qufim / azi, ruaun / misareaux / naga, reisen / theine / quetz).
* **v6.46:** `aa farm next` -- go for the next Domain Invasion zone now; `aa farm zitah` / `ruaun` / `reisen` -- go for that one.
* **v6.45:** `aa farm beads` leaves a Domain Invasion zone by Warp (when your main job casts it) or the Warp Ring, then takes a Home Point to the next dragon's zone.
* **v6.44:** `aa farm beads` -- Domain Invasion loop: follows Apururu's Unity lines (or looks zone by zone), gets the Elvorseal, walks the recorded route to the dragon spot (`di_zitah` / `di_ruaun` / `di_reisen`), gear + 'dragons' Trusts + extra enfeebles, fights, counts the beads, moves on. `aa farm stop`.
* **v6.43:** characters without Adoulin (`nav.no_adoulin`, default: names ending in vf / vfi) reach Mog Garden only by a port's Mog Dinghy and leave it by the Dinghy to a port -- never the Mog House or Adoulin.
* **v6.42:** `aa nav` mounts up (your `party.mount`, else Raptor) for walks of 40+ yalms where the zone allows it, and dismounts before clicking doors / ??? / warp NPCs and at a route's end. `nav.mount = false` turns it off.
* **v6.41:** `aa gsc only <element|skillchain> ...` -- plan and close only those skillchains (an element = every skillchain carrying it). Short names work (`aa gsc only frag dark`, `aa gsc no dist`). `aa gsc only clear` undoes it.
* **v6.40:** `aa leader <name> sync <name>` typed in party by the leader right after inviting now runs (leader check falls back to the party packet's leader flag); a leader-only command you type yourself says why when it doesn't run.
* **v6.39:** `aa gsc no <element|skillchain> [strict]` -- leave out skillchains and spells of an element (e.g. `aa gsc no water`: no Reverberation / Distortion, no water spells or bursts; `strict` drops Light / Darkness too). Shared with the whole party; `aa gsc no` shows it, `aa gsc no clear` / `aa gsc yes <x>` undo.
* **v6.38:** Copper Voucher popup: one Provisions click = 30 items for 60 vouchers (the game's max per exchange).
* **v6.37:** `aa trade copper` checks how many vouchers are stored (max 999) and trades only what fits, relays what the NPC says, and opens a Copper Voucher exchange popup (provisions first, then currencies by endgame use, each with what you have). Each exchange is picked by hand once, then AA repeats it; `aa trade copper menu` opens the popup.
* **v6.36:** `aa trade copper` is a plain trade -- Copper Vouchers go to the nearest Sparks NPC (aa nav there first), 8 stacks a trade, no menu handling. Everything AA learns now ships: new `aa_navdata.lua` carries the learned NPC menus, doors, paths, Escha/Abyssea entrances, aa buy menus and Shemo exchanges, alongside `aa_shops.lua` (aa buy shop lists) and `aa_routes.lua` (aa nav routes), so other PCs don't relearn.
* **v6.35:** `aa trade copper` fixed: no more false "FULL" or Shami's seal list. The Sparks NPC's own menu comes up after the trade -- pick once and AA repeats that choice by itself after that (`aa trade copper ask` to pick again).
* **v6.34:** `aa trade copper` -- every Copper Voucher you carry (inventory, satchel, sack, case) to the nearest Sparks / Records of Eminence NPC (Rolandienne, Isakoth, Fhelm Jobeizat, Eternal Flame); AA travels there first.
* **v6.33:** `aa trade <item> <how many> <player>` -- e.g. `aa trade pots 24 vayne` (24 Silent Oil + 24 Prism Powder), `aa trade imperial br 5 myth`. Items come from inventory, satchel, sack and case; the other player's AA accepts and confirms by itself for friends (`auto_trade = false` in `party` turns that off).
* **v6.32:** v6.31 (each player's game memory in the PARTY REPORT) taken back out -- same as v6.30.
* **v6.30:** `aa follow` mirrors the player you follow: the doors, ??? and NPCs they click (with the same menu choices -- teleports, warps), Sneak / Invisible, mounting and dismounting, and walking out of the zone through a door or cave. `follow_mirror = false` in the `nav` settings turns it off.
* **v6.29:** `aa buy` also buys login campaign prizes from the Greeter Moogle (e.g. `aa buy shank`): buy the prize by hand once in the current campaign so AA learns it.
* **v6.28:** AA's party chat answers and commands go out before its hidden skillchain data lines, so replies show right away even while the AAs are syncing what they learned (that sync could hold replies back for minutes).
* **v6.27:** `aa raise me` / `aa raise <name>` (by /tell or /p): the AA that gets it casts its best Raise (Arise > Raise III > Raise II > Raise) on that player. `aa invite <name>` works like `aa invite me` for someone else -- the sender can be anywhere, and players without AutoAttack can be invited too.
* **v6.26:** group skillchains: a player with a weak opener waits (up to `opener_save` s) when a teammate with a clearly better opener is about to reach 1000 TP -- e.g. Vayne's Power Slash no longer opens in front of Shadow's Evisceration > Darkness.
* **v6.25:** group skillchains: the player who opened keeps the close when theirs is clearly bigger (e.g. Shadow's Evisceration > Rudra's Storm = Darkness instead of a teammate's Distortion). `own_close` / `own_close_ratio` in `group_skillchain`.
* **v6.24:** when someone joins, AA shares learned skillchain data only for players in the party (no more minutes of `aa~g k` party lines about absent characters slowing the skillchain messages).
* **v6.23:** king1 no longer walks back after the ??? (its first point downstairs is dropped), and any route carries on from the nearest point ahead of where a ??? puts you.
* **v6.22:** the ??? on a route really gets clicked now (it silently failed and the walk ran on past it). `aa nav <route>` starts at the nearest point on the floor you are on (upstairs / past the ??? downstairs).
* **v6.21:** route updates name the next ??? / door and how far it is ("Next: ??? in 34y"), and say right away when AA reaches one, clicks it and when it has moved you.
* **v6.20:** `aa nav` reports progress every 5 seconds to whoever sent it (your chat, party or tell): route point and yalms to go, warp menus, zone changes, walking to a warp. `update_every` in the `nav` settings (0 = off).
* **v6.19:** recorded routes are shipped to everyone with `aa update` (`aa_routes.lua`, like the `aa buy` shop list): `aa nav king1` works on any PC. Your own recordings (`data/nav_routes.lua`) win by name; `aa nav routes` marks shipped ones.
* **v6.18:** a ??? on a route that doesn't move you is tried up to 3 times (AA walks back to its spot, stops, clicks again) before the route stops there. `aa stop` stops a route right away again.
* **v6.17:** a route stops at a ??? that didn't move you (instead of running on), and `aa nav <route>` from another zone is no longer stopped right after landing by nav's own delayed `aa stop`.
* **v6.16:** recorded routes keep the move a ??? makes (like the stairs down in King Ranperre's Tomb) and do it when walking. Record such a route again (`aa nav rec king1` ...) after updating.
* **v6.15:** `aa nav king1` (a route you recorded) from anywhere: AA first travels to where the route starts -- Home Point / Waypoint / Survival Guide legs, landing as close to the route's first point as it can -- then walks the route by itself.
* **v6.14:** `aa nav` with one place found (e.g. `aa nav port san m`) lists every way there, fastest first -- a Waypoint then a Home Point, rings, NPCs -- not only the Home Point of the same kind. Menus your own character opens (Sortie gadget, cutscene exits) are no longer learned as "talk to <you>" routes.
* **v6.13:** `cancel_on_move` (Retaliation off after moving 5 yalms) also works in `aa quiet`.
* **v6.12:** solo: AA plans skillchains with your own two WS only when your real WS-to-WS TP gain gets you back to 1000 in time -- one fast multi-attack round after a break no longer switches a WAR from Upheaval to Steel Cyclone openers that never get closed.
* **v6.11:** your own routes: `aa nav rec king1` where you start, run along (`aa nav pt` at turns if you like; doors, ??? and NPCs you click are kept with the menu choices you pick), `aa nav rec done` at the end. `aa nav king1` walks it from the nearest point, clicking the doors and answering their menus itself, through zone lines too; from another zone it travels to the route's first zone first. `aa nav routes` lists them, `aa nav forget king1` drops one, `aa nav rec cancel` throws a recording away. Saved in `data/nav_routes.lua`.
* **v6.10:** the PARTY REPORT shows time per kill (report time / kills) and fight length (first hit to death, average and median), e.g. `12 kills (72/h -- 50s per kill, fight 31s avg / 29s median)`.
* **v6.09:** AA loads GearSwap itself when it starts and after each login, for characters that have a GearSwap file (`gearswap_autoload = false` in aa_config.lua turns it off) -- no more fighting without weapon skill gear after a client restart.
* **v6.08:** `aa buy pots 36` tops up Prism Powder and Silent Oil to 36 each in your inventory (Prism Powder first; `aa buy pots` alone = 12).
* **v6.07:** the group skillchain learns what each opener's chains actually dealt per WS spent and favours the better one (up to 30% either way, after 12 chains each; `chain_learn`, `chain_min`, `chain_cap`, `chain_window` in `group_skillchain`; kept in `data/aa_chains_<Character>.lua`). AA now reads fight actions from the packet as the server sent it, so addons such as battlemod no longer hide magic bursts from it.
* **v6.06:** `aa buy instant warp` / `aa buy instant reraise` work at any conquest gate guard of your nation without buying one by hand first (10 / 7 conquest points each).
* **v6.05:** while AA is on, Retaliation is cancelled once you move more than 5 yalms from where you had it (`cancel_on_move = {[405] = 5}` in aa_config.lua -- any buff ID and distance; `{}` turns it off). AA uses Retaliation again in the next fight when its recast is up.
* **v6.04:** when a teammate is continuing their own weapon skill (learned timing), group skillchain leaves that step to them for the whole window instead of firing ~8s in (Myth's own continue often lands at 8-8.5s).
* **v6.03:** `aa buy` also buys from the conquest gate guards (conquest points). Buy the item from any gate guard of your nation by hand once so AA learns the menu answers; after that `aa buy instant warp 12` buys at the nearest gate guard.
* **v6.02:** group skillchain learns how quickly each teammate continues their own weapon skill (e.g. Myth's Kasha -> Shoha -> Fudo every ~7s) and waits for it instead of trusting their TP as seen from your PC, which shows up late (`selfcont_learn` in `group_skillchain`).
* **v6.01:** group skillchain skips a level-1 skillchain whose weapon skill + skillchain damage is under 90% of your best weapon skill alone (`weak_best` in `group_skillchain`; THF solo: no more Dancing Edge loops in place of Evisceration). Solo self-skillchain planning follows a 60-second average TP rate, so it no longer flips every few weapon skills.
* **v6.00:** switching modes while AA runs (e.g. ASSIST, then `aa pull`) says "Switched to PULL mode (was ASSIST)." instead of the misleading "Already running ... ignoring start command"; AA's chat lines no longer contain characters the game shows as junk.
* **v5.99:** `aa nav` also lists warp-then-warp trips: a Home Point / Survival Guide / Waypoint from here to a zone that has a warp into your destination, the walk to it, then that warp (e.g. Port San d'Oria -> Northern San d'Oria Home Point -> Survival Guide -> King Ranperre's Tomb). AA carries on after the first zone change.
* **v5.98:** `aa pull roam` pulls and fights with no home spot (roam freely); `aa pull home` uses where you stand as the home spot; plain `aa pull` uses a home spot. Typed, by tell or in party chat.
* **v5.97:** `aa pull` saves the spot where it was given, and AA runs back to it after every kill, before the next pull, so long sessions no longer drift after emergency moves. `//aa home` saves the current spot, `//aa home clear` lets PULL roam until the next `aa pull`; `party.pull_home = false` turns it off.
* **v5.96:** group skillchain waits for a teammate who is continuing their own weapon skill until their TP is back at 1000 (and their learned delay after that), instead of giving up after a fixed ~5s and firing into their WS (`selfcont_tp`, `selfcont_lead` in `group_skillchain`). Solo self-skillchain planning no longer flips on and off at the TP-rate threshold. The memory line now knows when pol.exe can use 4 GB.
* **v5.95:** `//aa quiet` -- melee only: the fight loop stops (no job abilities, weapon skills, skillchains, spells, pulling or target changes) but you keep auto-attacking the mob you're engaged on. Teammates' AAs stop planning weapon skills for you. `//aa assist`, `//aa pull` or `//aa stop` end it; `/p aa quiet` sets the whole party.
* **v5.94:** when the leader uses a sub-target (`<st>`, the blue arrow) on another mob, party members stay on the leader's main target. A new leader target only counts once the old mob is dead or gone, the leader's melee round or weapon skill lands on it, or it stays the leader's target for 5 seconds.
* **v5.93:** items AA looks up (and your inventory and wardrobes) are saved to `data/aa_items_cache.lua`, so Windower's full item list (20-40 MB) is loaded only for an item AA has never seen, not again after every reload. Safe to delete; it is rebuilt after a game update.
* **v5.92:** long-run quiet. Routine per-fight lines (HOT-SWITCH, ATTACKING, PULLING, GSC opener / step lines, Using WS, PARTY REPORT, ENGAGE, TRUSTS, POP, TROUBLE, RINGS) now go to the log file only; errors, warnings and deaths still show in chat, everything else is capped at 6 lines a minute with no repeats inside 60s, and whatever a typed `//aa` command prints always shows (`//aa chat quiet|full`). The level-2 log drops its noisiest repeat lines (`//aa logdetail normal|full`). Every 30 minutes AA logs this game's pol.exe memory (`POL-MEM`) and warns in chat when it gets near the 2 GB limit (`//aa polmem` checks now). AA keeps 14 days of its own log files. Group skillchain decisions and timing are unchanged.
* **v5.91:** area weapon skills (Aeolian Edge, Cyclone, Circle Blade, Shockwave, Fell Cleave, Spinning Attack, Spinning Scythe, Earth Crusher, Sonic Thrust) are **never** used -- not by group skillchain (no setting turns them on) and not from a job's `ws_list` (the entry is skipped and the log says to remove it).
* **v5.90:** group skillchain never uses area weapon skills (Aeolian Edge, Cyclone, Circle Blade, Shockwave, Fell Cleave, Spinning Attack, Spinning Scythe, Earth Crusher) -- they hit and pull every mob around the target.
* **v5.89:** group skillchain gives each teammate's learned turn 0.75s more (`turn_pad` in `group_skillchain`, 0 = the v5.88 timing): the other player's WS often landed just after your hold for them ended.
* **v5.88:** `aa fight` members always fight the leader's *main* target (its `<t>`). A Provoke / pull the leader sends at another mob through `<st>` no longer moves them, a mob hitting someone doesn't pull an idle member off the leader's mob, and a member engaged on a live mob that isn't the leader's switches to the leader's without disengaging (`LEADER-TARGET >>>>`).
* **v5.87:** `aa buy` shops ship with every release (`aa_shops.lua`, built from every character's `data/shops_*.lua` on the release PC): other characters, players and mules don't have to scan or learn them again. `data/shops_<name>.lua` now keeps only what that character learned beyond the shipped list.
* **v5.84:** ASSIST finds a mob on you by its hits too: a mob that hit you in the last 10s, targets you, or is claimed by you counts as "hitting me". When such a mob is not fought, the log says why once (`ASSIST-SKIP`: too far, claimed by another party, on mob_blacklist, ...).
* **v5.83:** ASSIST mode fights the party leader's mob first (the leader engaged on it, within 25y, not claimed by another party), otherwise the closest mob hitting or targeting you; only when there is neither does it follow `<bt>` as before. Engaged on another mob while the leader is on one, it switches to the leader's mob without disengaging (`ASSIST-SWITCH`); a mob hitting you takes over only when the current target is dead or gone. `ASSIST_PRIORITY = false` in autoattack.lua restores the old `<bt>`-only behaviour.
* **v5.79:** GSC solo: with no other player in the party (just you and Trusts), GSC stays on and plans your own best skillchains instead of your job's `ws_list` -- it continues your own WS when your TP gain gets you back to 1000 TP before the window closes, and continues Trusts' WS. Solo WS: `group_skillchain.solo_pools[weapon]` if set, else every WS you know for your weapon (strongest `solo_pool_max`). `solo = false` brings back `ws_list` when solo.
* **v5.77:** `aa invite` waits up to 3 minutes (`invite_wait` 180, was 30s) for the invitee to accept. Every minute (`invite_check` 60) it checks the invitee again (alliance or other players -> cancels, Trusts out -> drops them), sends the invite again and tells the sender how long is left.
* **v5.76:** no alliances while farming (Trusts can't be called in an alliance). AA watches for an alliance every 2s and says so once; while AA is running or busy, the alliance leader breaks it up (`/acmd breakup`) or a party leader leaves it (`/acmd leave`) -- 3 tries, then a reminder every 5 minutes. Friends who were in the other party are told to drop their Trusts and send `aa invite me` again. When the game answers a Trust call with "You cannot use Trust magic unless you are solo or the party leader", AA works out why (alliance -> breaks it up; not leader -> says who is). `aa invite` breaks up your own alliance first, checks the invitee again right before `/pcmd add` (in an alliance -> cancels; Trusts out -> drops them first), and after the invite times out tells the invitee to decline the old invitation and ask again. `no_alliance = false` in `party` turns it off.
* **v5.75:** group skillchain self-continue guard: when it is your turn 1 but the player who made the last WS is about to continue their own WS (their turn starts `handoff_wait` after the window opens), you hold for their turn (their learned turn length) if they are engaged, can continue it and have or will have 1000 TP. It ends before the window closes, and not at the TP cap. Aimed at the most common double WS (SAM opens and continues his own WS while the other melee sends too). `selfcont_guard = false` turns it off.
* **v5.74:**
  * Group skillchain counts a teammate's TP forward from when the game last sent it (their learned TP per second, up to `tp_catchup_max` 6s), so a teammate who just reached 1000 TP keeps their turn instead of two WS landing in the same second. `tp_catchup = false` turns it off.
  * `yield_close` (default on): when two ready players are within `yield_margin` (25%) of each other for turn 1 or the opener, the one earlier in the party order (party leader, then by name -- the same on every PC) goes first. Each PC ranks with its own learned damage, so near-equal players could both decide they were first.
* **v5.48:**
  * `aa fight` members: when the target packet misses the leader's mob (or `/attack on` went out twice and they're still idle), fast assist uses the game's own `/assist <leader>` to get the cursor on it, then attacks. Turn it off with `assist_fallback = false` in `party`.
  * `ENGAGE-STUCK`: a member still idle 6s after the leader engaged writes one line saying what fast assist tried and saw, sends a short `stuck` event to the leader (shown as `PARTY-EVENT <name>: stuck -- ...` in the leader's log, at most one per 15s) and tries `/assist` right away. Short form: `<idle s> <distance>y s<status> f<calls>/<skips>/<attack on>/<assist>/<engage packet> <last reason>|<lead watch>|t<cursor> bt<battle target> q<quiet s> b<blocked s> L<main loop s ago> <game message>`; for cursor and battle target `=` means on the mob, `x` on another one, `0` none.
* **v5.52:**
  * `aa fight` members watch their switch off the last kill (`FAST-SWITCH`) the way the leader's hot switch does: if the game drops them out of attack with the cursor already on the new mob, `/attack on` goes out at once; still engaged on the corpse after 0.35s, the switch is sent again; idle with the cursor elsewhere, fast assist takes over straight away. Log: `FAST-SWITCH-OK` / `FAST-SWITCH-MISS`. Turn it off with `switch_verify = false` in `party`.
  * Fast assist: `/attack on` with the cursor on the leader's mob that hasn't engaged within 1.2s is followed by the engage packet the client sends for `/attack on` (at most 2 per mob), before the `/assist` fallback moves the cursor. Turn it off with `engage_packet = false` in `party`. The `ENGAGE-STUCK` short form gets a fifth count: `f<calls>/<skips>/<attack on>/<assist>/<engage packets>`.
* **v5.53:**
  * Group skillchain turns are learned per teammate: each AA measures how long after a teammate's turn opens their WS lands, and gives them that (80% of the time) minus 0.5s, between `handoff_wait` and `handoff_max` (3.0s), before the next player goes -- continuers and openers. On 11-24, 11.5% of skillchain steps were wiped by a second WS landing 0-3s after them. `handoff_learn = false` goes back to fixed turns.
  * A teammate who came under half the times the plan waited on them keeps the plain `handoff_wait` (a longer turn would only slow the chain).
  * Late guard: a player who becomes ready after the next player's turn opened gives that player their full turn first.
  * `//aa gsc` shows each teammate's learned turn, your send-to-land time and the steps lost to a too-soon WS; debug `GSC-STOMP` lines log each one.
* **v5.54:**
  * `aa buy` with several matching items ("saruta" = Saruta Cotton and Saruta Orange) opens a list: left-click a row to buy it. Words match by their start (`sar cot`). Shop slots are read as one byte, so items saved with a wrong slot (e.g. Grain Seeds) can be bought; saved lists are fixed on load.
* **v5.55:**
  * `aa trade seals` / `crests` / `rems`: AA presses Enter through Shami's / Monisette's talk after each trade, so you don't click through it (their lines still show, so the counts are still read). `trade_auto_talk = false` in `nav` turns it off.
  * Fix: AA no longer stops with "Shami's talk is still open" when the talk opens a moment after the trade.
* **v5.61:** `aa buy` also buys Asrahd's Imperial Standing items (Instant Reraise III etc.): buy each one from him by hand once so AA learns his menu answers, then `aa buy <name> [qty]` does it, one hidden talk per item.
* **v5.59:** `aa invite` / `aa retrust` that waited for a fight no longer cancel themselves when the fight ends (AA's own `aa stop` now ends only the fight loop), and the progress tells arrive whole: Windower cut them at the `;` before "gives up in ..." -- AA's chat lines never carry a `;` now.
* **v5.58:** Group skillchain: the first teammate in line for a skillchain step keeps that turn -- a player whose TP comes up a moment later and outranks them waits out their turn instead of firing on top of them (overnight 11-25, 12-17% of steps were still wiped by a second WS landing too soon).
* **v5.57:** `aa invite` / `aa retrust` sent while the party is fighting wait up to 3 minutes (`finish_timeout` 180) for the fight to end, and answer the sender (tell or party, the way the command came in) when the wait starts and every 30s (`finish_progress`) with the mob's HP% and the time left before the command gives up.
* **v5.56:** `aa leader <name> sync <name>` (or `aa sync <name> leader <name>`) does both: the current leader sets the Level Sync first (turning an old one off, ~30s), then passes the leader. Before, the sync part was ignored.
* **v5.05:** `aa fight` members stack once after each kill instead of following the leader; they switch to a new party leader and stop when the leader leaves. `aa follow` stops when the followed player leaves.
* **v5.04:** the group skillchain only waits for a teammate under 1000 TP when their TP gain (tracked per player) gets them to 1000 before the chain window closes (`tp_project`).
* **v5.03:** the leader's engage timing (`ENGAGE-LAG`, `ENGAGE` summary) counts each member's first action on the mob, recorded when it happens.
* **v5.02:** `aa fight` members stack on the leader after every kill (`stack_after_kill`, when more than `stack_kill_min` 0.5y away and within `stack_kill_max` 30y) and when their melee is out of range (`stack_on_oor`). Members follow the leader's target the moment it changes. A Level Sync that wears off is announced.
* **v5.01 (debug level 2):** `ENGAGE-LAG` lines say how each member got on the mob and, when slow, where they were 3s in; a `MELEE-ROUNDS` line per mob counts each player's melee rounds on it; members' `PARTY-STATS` split "out of range" into melee / WS with the median distance.
* `//aa gsc` marks players whose profile it has with `(profile)`. `//aa gsc k` lists what is learned for the party, `//aa gsc sync` compares now, `//aa gsc save` writes the learning file, `//aa gsc report` / `//aa report` prints the party report, `//aa gsc ?` (or `/p aa gsc ?`) re-sends profiles.
* Settings in `group_skillchain`: `announce`, `learn`, `sync` (all true), `learn_min` 3, `learn_window` 60, `mob_k` 5, `odd_min` 20, `odd_ratio` 0.25, `odd_repeat` 3, `pool_max` 6, `weapon_hold` 3, `mb_weight` 0.5, `sync_min` 5.

### `ring_config`

```lua
ring_config = {enabled = true,
    default_ring = 'Chirich Ring',
    exp_rings = {'Echad Ring'},
    cp_rings = {'Trizek Ring', 'Endorsement Ring'},
    emporox_ring = "Emporox's Ring",
}
```

If you have no EXP/CP/Emporox buff, the script equips a ring in slot ring1, uses it, then equips `default_ring` back. Exp and CP rings are locked for 2 hours after use; the lock is stored in the settings file. Rings are looked up in your inventory and wardrobes. **Equipping and using a ring takes about 18 seconds, during which the loop does nothing else.** The `/item` waits until 5 seconds have passed with no kill nearby (`RING_KILL_HOLD`). (v4.43) If kills keep coming for 20 seconds (`RING_HOLD_MAX`), the ring is skipped, `default_ring` goes back on, and that ring is tried again 60 seconds later (`RING_HOLD_RETRY`). Set `enabled = false` (or leave a list out) if you do not want this.

**v4.70 notes**

* `ws_list` entries take `once_per_mob = true` (fires once on each mob, then the list carries on without it).
* `abilities` entries take `yield_to = {'Berserk'}` (and `yield_secs`, default 30): the JA is held while that JA is up or ready within `yield_secs`. Built in for Defender (Defender and Berserk cancel each other). Berserk and Aggressor stack, so their `buff_any` no longer skip each other.
* No job ability within 4 seconds of your own WS, and a JA the game refuses ("Unable to use job ability") is tried again after the gap instead of waiting its whole recast.
* Rings: one ring per pass and 60 seconds before the next ring after one that didn't go off. CP rings are skipped while exemplar points come in and capacity points don't, or when job points are capped.

### `item_food`

```lua
item_food = {enabled = true,
    {name='Red Curry Bun', target='<me>', min_time=30, uses_per_mob=1, buff_id=251},
}
```

Uses an item when its `min_time` has passed, you do not have its `buff_id`, you are not moving, and you actually have the item. `min_time` is required.

### `dread_spikes`

```lua
dread_spikes = {enabled = true,
    gear       = {main = 'Item Name', sub = 'empty', range = 'Item Name'},
    after_gear = {},       -- {} = put back what was worn before
    dispel     = 'auto',   -- 'auto' | {'Dispel'} | {}
    nukes      = 'auto',   -- 'auto' | {'Thunder IV', 'Thunder III'} | {}
    ranged     = true,
},
```

Used when the top-level `dread_spikes.enabled` is `true` and your target has Dread Spikes (v4.32).

| Field | Meaning |
|---|---|
| `enabled` | `false` turns the mode off for this job: no gear swap and weapon skills stay on. Tracking still runs. |
| `gear` | Worn while the target has Dread Spikes. Slots: `main sub range ammo head neck ear1 ear2 body hands ring1 ring2 back waist legs feet` (also `weapon` = `main`, `ranged` = `range`, v4.36). `'empty'` takes that slot's item off, e.g. `sub = 'empty'`. `''` leaves the slot alone. Gear goes on main first. Swapping `main`, `sub` or `range` costs your TP. `{}` = no swap. |
| `after_gear` | `{}` puts back exactly what was worn before: every swapped slot, plus `sub` when `main` was swapped and `ammo` when `range` was. Slots you list here use your items instead, and every other slot still goes back to what was worn before (v4.36). The restore is checked and re-sent every 3s, up to 5 tries. |
| `dispel` | `'auto'` tries Dispel, Magic Finale and Dark Shot, whichever this job (main or sub) can use. Or list your own. `{}` = none. Dispel goes first every time it is ready. |
| `nukes` | `'auto'` uses this job's `magic` entries with `type='damage'`. Or list spells strongest first. Cast when no dispel is ready. |
| `ranged` | `true` = `/ra` between melee rounds when a ranged weapon and ammo are ready. Ranged attacks don't trigger spikes. |

### Dread Spikes mode

The game never sends a mob's buffs to the client, so AutoAttack tracks Dread Spikes (status 173) per mob ID from the messages it can see:

- **Marked up:** the mob "gains the effect of Dread Spikes" (spell or TP move), or anyone's melee hit on it (yours, the party's, Trusts') shows "spikes drain N HP".
- **Marked down:** a wear-off or dispel message, the mob dies, `clear_hits` landed melee hits in a row with no drain, or `max_duration` seconds since it was last seen. The spell lasts 3:00 and ends early once it has drained its cap, so 180 is the most it can last after a cast or a drain.
- **Forgotten:** no news about the mob for `forget_after` seconds (60 minutes). Everything is cleared when you zone.

When the mob you are fighting has it:

1. The job's `gear` goes on. With `lock_gearswap = true`, `//gs disable` is sent for those slots so GearSwap can't swap them back.
2. No weapon skills, and the skillchain lockout is cleared.
3. Dispel (spell or JA) first, then nukes, then `/ra`. Nukes and shots wait for `melee_rounds` of your melee in between, so the drain messages keep the record current. If you aren't swinging, they wait `melee_wait` seconds at most.
4. When it's down, you switch to a clean mob, or you leave the fight, `after_gear` (or the gear worn before) goes back on and `//gs enable` is sent.

`//aa ds` shows the tracked mobs. At debug level 1 you see `DREAD SPIKES` lines only for your own target. Level 2 shows every mob.

---

## Safety systems

### Skillchain lockout

When a weapon skill with `LockOut=1` fires, all non-weapon-skill actions are held back so the next skill in the chain is not delayed. A `LockOut=0` skill ends the lockout. The lockout is also cleared when a new target is picked, when the fight ends, when you change job, and when you change `ws_mode.type`. Set `ws_mode.lockout = "false"` to switch it off.

### Purple (claimed) mob handling

* Mobs claimed by anyone outside your party are ignored when scanning.
* If your target becomes claimed by someone else, or the game says "already claimed", the script sends `/attack off` and `/targetoff`, then looks for a replacement. If none is in range it waits up to 15 seconds.
* Mobs in `purple_escape_exclusions` are exempt.
* ASSIST mode does not do the replacement scan.

### Unreachable mobs

* **Cant-see counter.** Three "Unable to see" / "You cannot see" messages on one mob within 8 seconds blacklists it and disengages. Repeat offenders are skipped for longer each time: 10s, 30s, 120s, then 300s.
* **Stuck watchdog (PULL mode).** If you are engaged with the mob in melee range but have not swung, weapon skilled, shot or cast at anything for 30 seconds (`STUCK_TIMEOUT`), the mob is blacklisted the same escalating way and you disengage. It pauses while you are asleep, stunned, petrified or terrorized.
* **Pull line-of-sight.** "Unable to see" within 5 seconds of a PullNext pull blacklists that mob for 30 seconds.
* **Stale pull.** The same mob chosen 3 times in 12 seconds without an engage is blacklisted for 10 seconds.
* **Pull-in timeout.** A mob chosen within pull range has 20 seconds (`PULL_IN_TIMEOUT`) to reach your melee range, take a swing from you, or be fighting a party member. The clock restarts while it is targeting your party and still walking closer. Otherwise it is blacklisted for 30 seconds (`PULL_IN_BLACKLIST`, never lifted early), you disengage, and the closest mob is picked again. A mob that is targeting you and is already claimed by your party (for example a Provoked caster that stops at casting range) is never timed out this way for up to 60 seconds (`PULL_IN_CLAIMED_MAX`). (v4.39) Before giving up on a mob in Provoke range, if you are WAR main or sub and Provoke has not been tried on it yet, Provoke fires first; if it lands the mob gets a fresh 20 seconds. If Provoke comes back within 8 seconds (`PULL_GIVEUP_PROVOKE_WAIT`) the script waits for it before giving up (`GIVEUP-PROVOKE` / `GIVEUP-HOLD` in the log).
* **Mobs on you come first.** A mob that hit you in the last 10 seconds is taken off any temporary blacklist and targeted again. No new mob is pulled while a mob is on you (it hit you, or it targets you and your party has claimed it, within 25 yalms), for at most 45 seconds per mob (`FRESH_HOLD_MAX`), and no new mob is pulled while your HP is below 50% (`LOW_HP_NO_PULL_PCT`, 0 turns it off).
* **Step-in (`APPROACH_ENABLED`).** If the game says a mob is out of range while it looks close, or a Trust is tanking it a few yalms away (within 10 yalms, `APPROACH_MAX_DIST`), you walk toward it in a short burst instead of re-pulling, and that mob's melee range is shrunk to what the game actually allows. Mobs fighting a Trust or party member are never blacklisted by the re-pull limit, the stuck watchdog or the melee stall check.
* **Step-in when hit (v4.34, reworked v4.38, `STEP_IN_WHEN_HIT`).** If a mob in melee range is giving you trouble, Provoke goes first and a short step in (1.5 yalms closer, never nearer than 1.5 yalms) only follows if that didn't fix it. Trouble means the mob has attacked you 4 times (`STEP_IN_MOB_HITS`, hits or misses) without one of your melee rounds landing on it, or the game just said "out of range", "Unable to see", "You cannot see" or "unable to reach" about it (`TROUBLE` in the log). The step in happens 3 seconds (`STEP_IN_AFTER_PROVOKE`) after a Provoke lands on that mob if you still aren't hitting. If Provoke is on recast it waits up to 8 seconds (`STEP_IN_PROVOKE_MAXWAIT`), then steps in anyway; with no /WAR it steps in right away. (v4.40) With `MELEE_PROVOKE_NO_HIT` off (the default) it no longer waits for a Provoke: it steps in as soon as there is trouble, except for 3 seconds after a Provoke that just landed on that mob. After a step it needs fresh trouble before stepping again (`STEP-IN` in the log). This works even with `APPROACH_ENABLED = false`. Set `STEP_IN_WHEN_HIT = false` to turn it off.
* **Step back after a step-in (v4.37, `STEP_IN_RETURN`).** Right before a step-in, AutoAttack saves the spot you are standing on. As soon as a melee round lands on that mob you run back to that exact spot (within 0.35 yalms, `STEP_IN_RETURN_TOL`) and face the mob again; mobs follow you, so the fight carries on at your old spot. It also goes back if the mob dies or you switch targets. This happens once per mob (`STEP_IN_RETURN_MAX`); if you still can't hit it after going back, the next step-in keeps you there. If nothing lands within 60 seconds (`STEP_IN_RETURN_WAIT`) the spot is forgotten. Log: `STEP-HOME` / `STEP-BACK`. Set `STEP_IN_RETURN = false` to turn it off.
* **Re-engage when no melee rounds (v4.35, `REENGAGE_WHEN_STUCK`).** If you're engaged with the mob in melee range but haven't landed a melee round on it for 15 seconds (`REENGAGE_WAIT`; weapon skills, job abilities and Provoke don't count), AutoAttack sends `/attack off`, targets the mob again and sends `/attack on` (`RE-ENGAGE` in the log, which also shows your battle target and where your last melee round went). It repeats every 15 seconds while the problem lasts. Set `REENGAGE_WHEN_STUCK = false` to turn it off.
* **Close-fight re-pull (v4.02).** A mob within 10 yalms that is hitting you or a Trust while you aren't hitting it is re-pulled with Provoke (`CLOSE-REPULL` in the log). If Provoke is on cooldown the script waits for it instead of wasting the re-pull, and the mob is never blacklisted. A Provoke pull command on cooldown is no longer sent.
* **Re-pull limit.** After 3 re-pulls with the mob still out of melee range, it is blacklisted for 10 seconds and you disengage. (v4.39) The same Provoke-first check runs before the limit is hit. Also, if a ranged pull just got "Unable to see" / "You cannot see" and Provoke is back within 8 seconds (`RA_CANT_SEE_PROVOKE_WAIT`), the script waits for Provoke instead of sending another `/ra` that won't land.
* **Dead cursor.** If your cursor is on a corpse, it is cleared and that ID is skipped for 5 seconds.
* **Dead-mob guards (v4.42, `DEAD_MOB_GUARD`).** No command is sent at a corpse that may still be despawning (the cause of the FFXiMain.dll crashes). ASSIST's `/target <bt>` waits for a live battle target (see ASSIST above). In PULL, when your mob dies and nothing is hot-switched to, `/attack off` + `/targetoff` are held for up to 3 seconds while the game disengages on its own (`CORPSE-HOLD` in the log), and a pull aborted because the mob died clears the cursor 3 seconds later, only if it is still on that corpse. Food and other `item_food` items wait 5 seconds after a kill, like rings. Set `DEAD_MOB_GUARD = false` in autoattack.lua for the v4.41 behaviour.
* A first-time blacklist entry is lifted early if the mob starts targeting you or moves into range. From the second strike on it is not, and the aggro scan will not lock back onto a blacklisted mob. Strikes are forgotten after 15 minutes without a new one (`CANT_SEE_STRIKE_DECAY`) or when that mob dies (v4.18). All entries are cleared when you zone.

### Full party rule (v4.54)

In PULL mode no **new** mob is pulled while the party is short of Trusts -- the job's `max_trusts`, the zone limit and 6 per party all count (with 2 players and `max_trusts = 5`, full is 4 Trusts). Mobs already fighting you or the party (hitting, claimed by, or targeting you, a player or a Trust) are still fought. While it holds, AutoAttack keeps calling Trusts and prints `PULL HOLD: party not full (n/m Trusts, x/6 in party)` every 10 seconds. The cursor is left alone. It covers the idle scan, idle mobs in melee range, the engaged pull, hot switch and PullNext. ASSIST mode never pulls, so it is not affected. Turn it off with `full_party_pull = false` in the `party` block of aa_config.lua, or `//aa fullparty off` for the session.

**Ghost slot.** A disconnected player can leave a party slot the party list doesn't show: the party reads 4/6 or 5/6 but the game says the maximum Trusts are out. When that game line comes in (or 3+ Trust calls fail over 60 seconds with none joining, while you are not silenced or mounted), the idle leader sends `/retr all`, waits for the Trusts to leave, clears the Trust skip list and calls them again. This never happens while a mob is on the party. If it happens again within 10 minutes in the same zone, AutoAttack stops retrying and tells you to remove the disconnected member or use `//aa fullparty off`. `//aa fullparty fix` forces the fix. The game line is "You have called forth your maximum number of alter egos." ("The party is full" counts too, but only within 10 seconds of a Trust call). Every game chat line with "alter ego" is logged at debug level 2 (`TRUST TEXT`); AutoAttack's own `[DEBUG]` / `[AA]` lines are ignored, so they can't set it off (v4.55).

### Main-loop watchdog

If the main loop goes silent for 120 seconds (`AA_WATCHDOG_STALL`, normally a Lua error, shown in the Windower console), AutoAttack restarts it; after 5 restarts in 30 minutes it stops. (v4.43) A restart (or a stop + start) always turns auto-run off first, so a loop that died mid-move doesn't leave you running, and a replaced loop that is still waiting somewhere can no longer send anything: its commands, target packets and movement are dropped (`STALE-LOOP` in the log).

### Low-HP stop

If your HP is at or below 25% (`LOW_HP_STOP_PCT`) and nothing has healed you for 30 seconds (`LOW_HP_NO_HEAL_SECS`, counted from when your HP dropped that low), AutoAttack sends `/attack off`, prints a red warning in chat and stops. If a mob is still on you it does **not** stop (that would leave you standing there): it prints a red warning and keeps fighting. Set `LOW_HP_EMERGENCY_CMD` to a Windower command (for example `'input /ja "Super Jump" <t>'`) to run it once when your HP drops that low with a mob on you. Each warning also logs a `PARTY:` line with every Trust's HP, MP and distance. Set `LOW_HP_STOP = false` to turn this off.

**Emergency abilities.** Every `abilities` entry with `hpp_below` (Spirit Surge, Restoring Breath, Super Jump, ...) is checked at the start of every loop cycle, even with no target, and the first ready one fires (`EMERGENCY: HP n% -- using X`). If one is skipped while your HP is under its limit, the log says why every 10 seconds (no live pet, recast, out of reach, ...). Abilities aimed at the mob respect their `max_dist` (yalms from the mob's edge); Jumps without one use 4.5 yalms (3.0 + `JUMP_REACH_PAD`).

### Facing

Facing is built in (since v3.84); the separate Facing addon is not needed. The script turns you toward your target every 3 seconds during a fight, before spells and pulls, and immediately after an "Unable to see" / "You cannot see" message. It uses the same math as the Facing addon and turns you toward `<st>` if a sub-target cursor is open, otherwise `<t>`. With `cmd_mode = true` each turn is logged as `[CMD] face ...`.

---

## Debugging

AutoAttack has three debug levels (v4.25), set with `debug_level` at the top of the file or in game with `//aa debug`:

| Level | `//aa debug` | What you see |
|---|---|---|
| `0` | `0` / `off` | Nothing except command replies and warnings. |
| `1` | `1` / `release` | **Default.** Short `[AA] ...` lines for the important events only: loaded, mode start / stop, `PULLING` / `ATTACKING`, target switches, weapon skills, emergencies, trusts, food and ring use, setup problems and errors. |
| `2` | `2` / `dev` | Everything. Each line is stamped `[DEBUG 23:33:41.512 +0.084]` (time to the millisecond and seconds since the previous line). Adds `TIMING:` lines when a pass of the main loop takes longer than `DEBUG_SLOW_TICK` (naming the step it was on) or the game freezes between frames for longer than `DEBUG_FRAME_STALL`. With `DEBUG_LOG_FILE = true` (or `//aa debug file on`) every line and every command the script sends is also written to `data\logs\aa_<Character>_<date>.log`, saved line by line so it survives a client crash. |

* If something goes wrong, run `//aa debug dev`, reproduce it and send the log file with your report.
* If the game shows "Invalid argument" in the console, set `cmd_mode = true` (or use level 2 with the file log), reproduce it, and look at the `[CMD]` line just above the error.
* If an item or tool is not recognised, run `//aa dumpinv` and compare the name to your config.
* Level 2 is very verbose; go back to `//aa debug 1` for normal play.

**Updates and your settings (v4.63).** `aa update` only replaces `autoattack.lua`, `aa_party.lua`, `aa_config_defaults.lua` and `README.md`; your `aa_config.lua` is never touched. When a new version adds a setting your `aa_config.lua` doesn't have, the default is used (at any level, e.g. a new `party` option or a new field in a job's `pull` block) and one line tells you: `[AA] aa_config.lua: N new settings using defaults -- //aa config new to see them`. `//aa config new` lists them with their default values; copy a line into your `aa_config.lua` to change it. Your own lists (abilities, magic, food, trust groups, WS lists, mob lists, friends) and jobs are never added to or changed.

**Dev settings (v4.62).** `dev = {debug_level = 2, debug_log_file = true}` in aa_config.lua overrides the debug values at the top of autoattack.lua (also `cmd_mode`, `ws_blocked_debug`), so `aa update` never resets them. Leave it `{}` to use the file's values.

**Long runs (v5.92).** Settings in `dev = {...}` in aa_config.lua: `chat = 'quiet'` or `'full'`, `chat_per_min = 6`, `log_detail = 'normal'` or `'full'`, `pol_memory_check = true`, `pol_memory_mins = 30`, `log_keep_days = 14` (0 = keep every log). A `POL-MEM` line (log file) shows the game's memory and its growth per hour; a chat warning comes 300 MB before the 2 GB limit, and "restart the game now" 150 MB before it. A crash after many hours is usually the whole game running out of memory (every addon and plugin shares it), so for multi-day runs load only the addons you need.

**Memory (v4.61, v5.93).** v5.93: the items it has looked up are saved to `data/aa_items_cache.lua` and read back on load. AutoAttack no longer keeps Windower's full item list (about 20 MB) loaded. It keeps only the items it has looked up. When it needs one it hasn't seen, it loads the list for a moment and releases it 10 seconds later (`ITEMS_KEEP_SECS`). At level 2 the `HEARTBEAT` line (every 10 minutes) shows `AA lua <KB>` and `item list loads <n>`, and each load / release is logged as `ITEMS: ...`.

---

## Settings file

`addons\autoattack\data\settings.xml` is written by the addon. It stores, per character, the time each food or pouch was last used and the ring lock timers. It is safe to delete; it will be recreated.

---

## Known limitations

* **Turning side effect.** The built-in facing uses the same `windower.ffxi.turn()` call as the Facing addon, whose documentation warns that overusing it can desync your character from the camera (invisible character, frozen camera) until you zone or log out. AutoAttack turns often.
* **Configuration is done in the Lua file.** There are no in-game commands to change the whitelist or weapon-skill mode (`//aa debug` changes the debug level for the session only).
* **It does not check what you know.** Spells, trusts and abilities that you have not learned, or that your sub job cannot use, are still attempted and the game will report an error.
* **Party members from your alliance** are treated as "another party" for claim checks.
* **Job changes.** Re-send `assist` or `pull` after changing jobs.
* **One character.** The loop is per client. Run it on each client separately.

---

## Troubleshooting

| Symptom | Likely cause and fix |
|---|---|
| Nothing happens after `//aa pull` | You changed zones (zoning stops the loop), or no mob passes your filters. Send `//aa pull` again and check the `[DEBUG]` lines. |
| "Already running" message | The loop is already active. Send `//aa stop` first. |
| Trusts never appear | The `cast` or `mob` name in the trust list is wrong, or you have not unlocked that trust. Check `[DEBUG] TRUSTS:` lines. |
| A weapon skill never fires | It needs at least 1000 TP, `min_time` must have passed since the last weapon skill, and if a lockout is active only weapon skills run. Turn on `ws_blocked_debug`. |
| Pulls only target one kind of mob | A whitelist is active. Empty `mob_whitelist` and set both farming toggles to `"false"` to pull anything. |
| Character keeps running at a far-away mob | With a whitelist active, the script leaves the cursor on an out-of-range whitelisted mob so you can run to it. It will not pull until it is in range. |
| Spells fail with "Unable to cast" or "Unknown spell" | The spell is not available on your current main/sub job or is not learned. Remove it from `magic`. |
| Game crashes (FFXiMain.dll access violation) | Check the last `TARGET-SET` / `TARGET-SKIP` / `TARGET-QUIET` lines in the log before the crash. If crashes keep happening right after kills, raise `TARGET_QUIET_WINDOW` (default 1.0s), or set `SET_TARGET_VIA_ADDON = true` and load SetTarget to go back to the pre-v3.95 targeting. To rule the injected packet out entirely, run `//aa target native` (v4.07) and play a normal session. |
| Ring log says `game refused /item ... (command error)` | The game itself rejected the `/item` (still on its reuse timer, or level too low). The ring is locked for 2h and the default ring goes back on. Clear the lock in `data/settings.xml` if you know the ring is ready. |

---

## Credits

Written by Mark Williams. Depends on the Windower 4 project. `aa nav`'s warp data and menu packet steps come from SuperWarp by Akaden (BSD licence, notice kept in `nav_maps.lua`). The built-in targeting is based on Windower's SetTarget addon, and the built-in facing on the Facing addon (Zero Serenity, Rubenator, Nattack).
