#!/usr/bin/env python3
# AutoAttack: builds aa_pops.lua (NM pops, ??? spots, pop items / key items, who
# drops them, NM drops, red proc weapon skills) from the LandSandBoat server
# project's data. Usage: build_pops.py <LSB server dir> <out aa_pops.lua>
import sys, os, re, glob, yaml
LSB, OUT = sys.argv[1], sys.argv[2]
LD = getattr(yaml, 'CSafeLoader', yaml.SafeLoader)
def norm(s): return re.sub(r'[^a-z0-9]', '', s.lower())
# enums
ITEM = {}
for line in open(os.path.join(LSB, 'scripts/enum/item.lua'), encoding='utf-8'):
    m = re.match(r'\s*([A-Z0-9_]+)\s*=\s*(\d+)', line)
    if m: ITEM[m.group(1)] = int(m.group(2))
# v7.46: every item name from the item table (the enum only has items scripts use -- NM gear drops
# like Aikido Koshita were left out of the drop lists)
for line in open(os.path.join(LSB, 'sql/item_basic.sql'), encoding='utf-8', errors='replace'):
    m = re.match(r"INSERT INTO `item_basic` VALUES \((\d+),\d+,'([^']+)'", line)
    if m: ITEM.setdefault(m.group(2).upper(), int(m.group(1)))
KI = {k.upper(): v for k, v in yaml.load(open(os.path.join(LSB, 'data/enums/key_item.yaml'), encoding='utf-8'), Loader=LD)['values'].items()}
ZONE = yaml.load(open(os.path.join(LSB, 'data/enums/zone.yaml'), encoding='utf-8'), Loader=LD)['values']
ZBYN = {norm(k): v for k, v in ZONE.items()}
WS = yaml.load(open(os.path.join(LSB, 'data/weapon_skills.yaml'), encoding='utf-8'), Loader=LD)
WS = WS.get('weapon_skills', WS)
DATAZ = {norm(os.path.basename(d)): d for d in glob.glob(os.path.join(LSB, 'data/zones/*'))}
CH = {'always': 'A', 'very_common': 'VC', 'common': 'C', 'uncommon': 'U', 'rare': 'R', 'very_rare': 'VR', 'super_rare': 'SR', 'ultra_rare': 'UR'}
used_items, used_kis = {}, {}
nms, drops = [], {}
templates = {}   # (zone, name) -> template
mobid_name = {}
for zd in sorted(glob.glob(os.path.join(LSB, 'scripts/zones/*'))):
    zname = os.path.basename(zd)
    zid = ZBYN.get(norm(zname))
    dz = DATAZ.get(norm(zname))
    if zid is None or not dz: continue
    mf = os.path.join(dz, 'mobs.yaml')
    if os.path.exists(mf):
        md = yaml.load(open(mf, encoding='utf-8'), Loader=LD) or {}
        for n, t in (md.get('templates') or {}).items(): templates[(zid, n)] = t or {}
        for i, s in (md.get('spawns') or {}).items():
            if isinstance(s, dict) and s.get('template'): mobid_name[int(i)] = (zid, s['template'], s.get('level'))
    ids = {}
    idf = os.path.join(zd, 'IDs.lua')
    if os.path.exists(idf):
        for line in open(idf, encoding='utf-8'):
            m = re.match(r"\s*([A-Z0-9_]+)\s*=\s*GetFirstID\('([^']+)'\)", line)
            if m: ids[m.group(1)] = m.group(2); continue
            m = re.match(r"\s*([A-Z0-9_]+)\s*=\s*(\d{8})\b", line)
            if m: ids[m.group(1)] = int(m.group(2))
    npcs = {}
    nf = os.path.join(dz, 'npcs.yaml')
    if os.path.exists(nf):
        nd = yaml.load(open(nf, encoding='utf-8'), Loader=LD) or {}
        for i, n in (nd.get('npcs') or {}).items():
            if isinstance(n, dict) and n.get('script'): npcs.setdefault(n['script'], []).append((int(i), n.get('display_name') or '', n.get('at') or []))
    for sf in sorted(glob.glob(os.path.join(zd, 'npcs', '*.lua'))):
        src = open(sf, encoding='utf-8', errors='replace').read()
        if not re.search(r'popFromQM|qmOnTrade|qmOnTrigger|SpawnMob', src): continue
        body = re.sub(r'--[^\n]*', '', src)
        mobs = []
        for c in re.findall(r'ID\.mob\.([A-Z0-9_]+)', body):
            v = ids.get(c)
            if isinstance(v, int): v = mobid_name.get(v, (0, None))[1]
            if v and v not in mobs: mobs.append(v)
        if not mobs: continue
        items = []
        for call in re.findall(r'(?:tradeHas\w*|qmOnTrade)\s*\(([^\n]*)', body):
            for it in re.findall(r'xi\.item\.([A-Z0-9_]+)', call):
                if it in ITEM and ITEM[it] not in items: items.append(ITEM[it])
        kis = []
        for call in re.findall(r'(?:qmOnTrigger|hasKeyItem)\s*\(([^\n]*)', body):
            for k in re.findall(r'xi\.keyItem\.([A-Z0-9_]+)', call):
                if k in KI and KI[k] not in kis: kis.append(KI[k])
        if not items and not kis: continue
        base = os.path.splitext(os.path.basename(sf))[0]
        spots = npcs.get(base, [])
        for i in items: used_items[i] = 1
        for k in kis: used_kis[k] = 1
        for mob in mobs:
            nms.append((mob, zid, [s[0] for s in spots], [s[2][:3] for s in spots if len(s[2]) >= 3], items, kis, base))
# v9.76: Abyssea - Misareaux (216): LSB's ??? scripts there are empty stubs (the trade / trigger lines are
# commented out), so its NMs got no pop line and "aa farm Cirein-croin's Lantern" had no plan. Filled in by
# hand: ??? ids / spots from data/zones/abyssea_misareaux/npcs.yaml (qm1-qm24), pop items / key items from
# Gamer Escape / FFXIclopedia / BG-Wiki (Abyssea - Misareaux).
QM216 = {1: (17662556, (521.284, 15.978, -270.679)), 2: (17662557, (346.536, 15.674, -437.75)), 3: (17662558, (180.219, -23.415, 287.267)), 4: (17662559, (120.741, -8.093, -121.448)), 5: (17662560, (-161.135, -15.556, 638.614)), 6: (17662561, (-198.742, -32.162, 77.431)), 7: (17662562, (321.219, 23.965, -354.059)), 8: (17662563, (41.46, -16.023, 80.373)), 9: (17662564, (201.284, -15.515, 520.97)), 10: (17662565, (718.408, 0.824, -485.326)), 11: (17662566, (-22.606, -23.586, 656.946)), 12: (17662567, (411.107, -7.55, 49.044)), 13: (17662568, (39.146, -15.5, 519.988)), 14: (17662569, (0.0, -16.0, -50.0)), 15: (17662570, (428.588, 23.641, -376.186)), 16: (17662571, (-199.15, -32.002, 160.019)), 17: (17662572, (54.146, -15.6, 519.988)), 18: (17662573, (15.0, -16.0, -50.0)), 19: (17662574, (443.263, 23.891, -369.686)), 20: (17662575, (-214.15, -31.402, 160.019)), 21: (17662576, (39.146, -15.6, 534.988)), 22: (17662577, (0.0, -16.0, -35.0)), 23: (17662578, (415.613, 23.391, -383.686)), 24: (17662579, (-199.15, -32.002, 145.019))}
for _name, _qs, _items, _kis in [('Minax_Bugard', [1], [3085], []), ('Sirrush', [2], [3086], []), ('Funereal_Apkallu', [3], [3087], []), ('Manohra', [4], [3088], []), ('Cep-Kamuy', [5], [3089], []), ('Ironclad_Observer', [6], [3090], []), ('Nehebkau', [7], [3091], []), ('Avalerion', [8], [3092], []), ('Karkatakam', [9], [3093, 3094], []), ('Nonno', [10], [3095], []), ('Tuskertrap', [11], [3096], []), ('Npfundlwa', [12], [3097], []), ('Cirein-croin', [13, 17, 21], [], [1504, 1505]), ('Amhuluk', [14, 18, 22], [], [1501, 1502, 1503]), ('Sobek', [15, 19, 23], [], [1498, 1499, 1500]), ('Ironclad_Pulverizer', [16, 20, 24], [], [1506, 1507])]:
    if not any(r[0] == _name and r[1] == 216 for r in nms):
        nms.append((_name, 216, [QM216[q][0] for q in _qs], [list(QM216[q][1]) for q in _qs], _items, _kis, 'qm%d' % _qs[0]))
        for _i in _items: used_items[_i] = 1
        for _k in _kis: used_kis[_k] = 1
EXTRA_DROPS = {(216, 'Boartrap'): [(3096, 'U')]}   # Spotted Flyfrond (pops Tuskertrap) -- not in LSB's loot
# Abyssea NM key item drops (base 20% in LSB, red proc: always)
abys = open(os.path.join(LSB, 'scripts/globals/abyssea.lua'), encoding='utf-8').read()
kidrop = {}
for m in re.finditer(r"\['([^']+)'\]\s*=\s*\{\s*\['Atma'\]\s*=\s*\{([^}]*)\},\s*\['Normal'\]\s*=\s*\{([^}]*)\}", abys):
    norm_k = [KI[k] for k in re.findall(r'xi\.keyItem\.([A-Z0-9_]+)', m.group(3)) if k in KI]
    atma = [KI[k] for k in re.findall(r'xi\.keyItem\.([A-Z0-9_]+)', m.group(2)) if k in KI]
    kidrop[m.group(1)] = (norm_k, atma)
red = [w.lower() for w in re.findall(r'xi\.weaponskill\.([A-Z_]+)', abys[abys.index('local redWeakness'):abys.index('local yellowWeakness')])]
# drops: every NM template, and any mob dropping a pop item
popset = set(used_items)
for (zid, n), t in templates.items():
    loot = ((t.get('loot') or {}).get('drops')) or []
    typ = t.get('type') or []
    is_nm = 'notorious' in typ
    dl = []
    for d in loot:
        if not isinstance(d, dict): continue
        it = str(d.get('item', '')).upper()
        if it in ITEM: dl.append((ITEM[it], CH.get(str(d.get('chance')), str(d.get('chance')))))
    pop_drops = [x for x in dl if x[0] in popset]
    kd = kidrop.get(n) if zid in ZONE.values() else None
    # v7.49: every mob's drops (was NMs + mobs dropping pop items)
    if dl or kd:
        keep = dl
        for i, _ in keep: used_items[i] = 1
        k1, k2 = kd if kd else ([], [])
        for k in k1 + k2: used_kis[k] = 1
        n = re.sub(r'(_noroam|_[0-9]+)$', '', n)   # v7.49: a template variant (_noroam, _2) is the same mob
        if (zid, n) in drops:
            o = drops[(zid, n)]
            have = {i for i, _ in o[1]}
            keep = o[1] + [x for x in keep if x[0] not in have]
            is_nm, k1, k2 = o[0] or is_nm, o[2] or k1, o[3] or k2
        drops[(zid, n)] = (is_nm, keep, k1, k2)
for (zid, n), dl in EXTRA_DROPS.items():   # v9.76
    o = drops.get((zid, n), (False, [], [], []))
    have = {i for i, _ in o[1]}
    drops[(zid, n)] = (o[0], o[1] + [x for x in dl if x[0] not in have], o[2], o[3])
    for i, _ in dl: used_items[i] = 1
# names
IN = {v: k for k, v in ITEM.items()}
KN = {v: k for k, v in KI.items()}
out = ['-- AutoAttack: NM pops and drops -- built by tools/build_pops.py from the LandSandBoat',
       '-- server project data (zones/*/npcs ???, mobs.yaml loot, globals/abyssea.lua). Read for one',
       '-- command and dropped -- nothing kept in memory. Lines:',
       '-- N name zone qm_ids x,y,z;... trade_items key_items script     (an NM and how it pops)',
       '-- D name zone nm item:chance,... ki,... atma_ki,...           (what a mob drops; KI base 20%, red proc: always)',
       '-- R ws skill element level jobs                                 (red proc weapon skills)',
       '-- I id key / K id key                                           (item / key item names)',
       'return [==[']
for mob, zid, qids, pos, items, kis, base in sorted(nms, key=lambda r: (r[1], r[0])):
    out.append('N\t%s\t%d\t%s\t%s\t%s\t%s\t%s' % (mob, zid, ','.join(map(str, qids)),
        ';'.join('%.0f,%.0f,%.0f' % tuple(p) for p in pos), ','.join(map(str, items)), ','.join(map(str, kis)), base))
for (zid, n), (is_nm, dl, k1, k2) in sorted(drops.items(), key=lambda r: (r[0][0], r[0][1])):
    out.append('D\t%s\t%d\t%d\t%s\t%s\t%s' % (n, zid, 1 if is_nm else 0, ','.join('%d:%s' % x for x in dl), ','.join(map(str, k1)), ','.join(map(str, k2))))
for w in red:
    d = WS.get(w) or {}
    out.append('R\t%s\t%s\t%s\t%s\t%s' % (w, d.get('skill', ''), d.get('element', ''), d.get('level', ''), ','.join(d.get('jobs') or [])))
for i in sorted(used_items): out.append('I\t%d\t%s' % (i, IN.get(i, '').lower()))
for k in sorted(used_kis): out.append('K\t%d\t%s' % (k, KN.get(k, '').lower()))
out.append(']==]')
open(OUT, 'w', encoding='utf-8', newline='\n').write('\n'.join(out) + '\n')
print('NMs %d, drop lines %d, red WS %d, items %d, key items %d, %d bytes' % (len(nms), len(drops), len(red), len(used_items), len(used_kis), os.path.getsize(OUT)))
