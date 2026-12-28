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
