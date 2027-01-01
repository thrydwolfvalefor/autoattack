#!/usr/bin/env python3
# v9.96 (Mark, 01-01 11:25: "I would like somehow to get a summary of all the learning this far from Bugzi, Vayne,
# Myth data. Then I would like a summary each time a release is built"): reads the sync folder (every PC's
# learning: mobs_<char>_<zone>.lua, npcs_<char>_<zone>.txt, navlearn_<char>.lua, nav_<char>.lua, routes_<char>.lua,
# nm_log/nmlog_<PC>_<zone>.txt) and, with --prev / --new, compares two release zips. Data only: read with regexes,
# never run. Writes plain text (Discord-friendly, under 1900 chars per part with --parts).
#   python3 tools/learn_summary.py [--sync DIR] [--zones ../../res/zones.lua] [--skip Shadowhammer]
#   python3 tools/learn_summary.py --prev "realeases/autoattack v9.94.zip" --new "realeases/autoattack v9.95.zip"
import os, re, sys, glob, zipfile, argparse, collections

KIND = {
    'wl': 'ways walked (mesh links)', 'npc': 'NPC warp / menu choices', 'resp': 'NM respawn times',
    'aggro': 'mobs that aggro', 'link': 'mobs that link', 'itemget': 'where items come from (NPCs)',
    'wedge': 'tight corners (turn wider)', 'mapseq': 'warp menu answers', 'unlocked': 'warps unlocked',
    'path': 'walks to NPCs / doors', 'open': 'doors / gates opened', 'rtdet': 'detours round stuck spots',
    'kibuy': 'key items bought', 'esc': 'ways out of stuck spots', 'absorb': 'moves a mob absorbs',
    'landz': 'where warps land', 'rpwk': 'red proc weapon skills', 'nomount': 'no-mount zones',
    'mhwalkout': 'Mog House exits', 'camp': 'camps', 'escha': 'Escha / Abyssea ways', 'abyssea': 'Abyssea ways',
    'nmkill': 'NM kill times',
}
SKIP_KEYS = ('respn', 'resppos', '@')

def zone_names(path):
    Z = {}
    try:
        t = open(path, encoding='utf-8', errors='replace').read()
        for i, en in re.findall(r'\[(\d+)\]\s*=\s*\{id=\d+,\s*en="([^"]+)"', t):
            Z[int(i)] = en
    except Exception:
        pass
    return Z

def lua_keys(text):
    return re.findall(r'^\s*\["([^"]+)"\]\s*=', text, re.M)

def kind_of(k):
    if k.startswith(SKIP_KEYS): return None
    return k.split(':', 1)[0]

def read(p, cap=4 << 20):
    try:
        if os.path.getsize(p) > cap: return ''
        return open(p, encoding='utf-8', errors='replace').read()
    except Exception:
        return ''

def sync_summary(sync, zn, skip):
    chars = collections.defaultdict(lambda: {'zones': set(), 'mobs': 0, 'spots': 0, 'ids': 0, 'npcs': 0, 'learn': collections.Counter(), 'resp': 0, 'routes': 0})
    for p in glob.glob(os.path.join(sync, 'mobs_*_*.lua')):
        m = re.match(r'mobs_(.*)_(\d+)\.lua$', os.path.basename(p))
        if not m or m.group(1) in skip: continue
        c, z = m.group(1) or '(no name)', int(m.group(2))
        t = read(p)
        C = chars[c]; C['zones'].add(z)
        C['mobs'] += len(re.findall(r'^\s*\["[^"]+"\]\s*=\s*\{', t, re.M))
        C['spots'] += sum(len([s for s in v.split(';') if s]) for v in re.findall(r'spots = "([^"]*)"', t))
        C['ids'] += sum(len([s for s in v.split(',') if s]) for v in re.findall(r'ids = "([^"]*)"', t))
    for p in glob.glob(os.path.join(sync, 'npcs_*_*.txt')):
        m = re.match(r'npcs_(.*)_(\d+)\.txt$', os.path.basename(p))
        if not m or m.group(1) in skip: continue
        C = chars[m.group(1) or '(no name)']; C['zones'].add(int(m.group(2)))
        C['npcs'] += sum(1 for l in read(p).splitlines() if l.strip() and not l.startswith('#'))
    for p in glob.glob(os.path.join(sync, 'navlearn_*.lua')):
        c = os.path.basename(p)[9:-4]
        if c in skip: continue
        C = chars[c or '(no name)']
        for k in lua_keys(read(p)):
            kd = kind_of(k)
            if kd: C['learn'][kd] += 1
    for p in glob.glob(os.path.join(sync, 'nav_*.lua')):
        c = os.path.basename(p)[4:-4]
        if c in skip: continue
        chars[c or '(no name)']['resp'] += sum(1 for k in lua_keys(read(p)) if k.startswith('resp:'))
    for p in glob.glob(os.path.join(sync, 'routes_*.lua')):
        c = os.path.basename(p)[7:-4]
        if c in skip: continue
        chars[c or '(no name)']['routes'] += len(re.findall(r'^\s{4}\["[^"]+"\]\s*=\s*\{', read(p), re.M))
    nm = collections.defaultdict(collections.Counter)
    for p in glob.glob(os.path.join(sync, 'nm_log', 'nmlog_*_*.txt')):
        m = re.match(r'nmlog_(.*)_(\d+)\.txt$', os.path.basename(p))
        if not m: continue
        for l in read(p).splitlines():
            f = l.split('\t')
            if len(f) >= 4 and f[3] in ('up', 'killed'): nm[m.group(1)][(f[1], f[3])] += 1
    out = ['**AutoAttack learning from the other PCs** (sync folder)']
    for c in sorted(chars, key=lambda x: x.lower()):
        C = chars[c]
        zl = sorted(C['zones'])
        zs = ', '.join(zn.get(z, str(z)) for z in zl[:12]) + (' +%d more' % (len(zl) - 12) if len(zl) > 12 else '')
        out.append('')
        lbl = c if c != '(no name)' else '(a PC that saved without a character name)'
        out.append('__%s__ -- %d zone%s: %s' % (lbl, len(zl), '' if len(zl) == 1 else 's', zs or '-'))
        bits = []
        if C['mobs']: bits.append('%d mobs (%d spots, %d IDs)' % (C['mobs'], C['spots'], C['ids']))
        if C['npcs']: bits.append('%d NPCs / objects placed' % C['npcs'])
        if C['resp']: bits.append('%d NM respawn timers' % C['resp'])
        if C['routes']: bits.append('%d routes' % C['routes'])
        if bits: out.append('- ' + '; '.join(bits))
        if C['learn']:
            out.append('- nav: ' + ', '.join('%d %s' % (n, KIND.get(k, k)) for k, n in C['learn'].most_common(10)))
    if nm:
        out.append('')
        out.append('__NM watch logs (by PC)__')
        for pc in sorted(nm):
            ups = collections.Counter()
            kills = collections.Counter()
            for (name, ev), n in nm[pc].items():
                (ups if ev == 'up' else kills)[name] += n
            top = ', '.join('%s %d up / %d killed' % (n, ups[n], kills[n]) for n, _ in (ups + kills).most_common(6))
            out.append('- %s: %s' % (pc, top))
    return '\n'.join(out)

def zip_texts(zp, names):
    T = {}
    try:
        with zipfile.ZipFile(zp) as z:
            for n in z.namelist():
                b = os.path.basename(n)
                if b in names: T[b] = z.read(n).decode('utf-8', 'replace')
    except Exception as e:
        T['_err'] = str(e)
    return T

def mobs_table(t):
    R, z = {}, None
    for l in t.splitlines():
        if l.startswith('#') and l[1:].strip().isdigit(): z = int(l[1:]); continue
        if not l or l.startswith('#') or z is None: continue
        f = l.split('\t')
        if len(f) >= 6:
            ids = set(x for x in re.split(r'[,\s]+', f[4]) if x)
            spots = set(x for x in f[5].split(';') if x)
            R[(z, f[0])] = (ids, spots, f[3])
    return R

def release_diff(prev, new, zn):
    names = ('aa_mobs.lua', 'aa_navdata.lua', 'aa_routes.lua', 'aa_nms.lua', 'aa_pops.lua', 'manifest.txt')
    A, B = zip_texts(prev, names), zip_texts(new, names)
    def ver(T, zp):
        m = re.search(r'version=(\S+)', T.get('manifest.txt', '')) or re.search(r'v(\d+\.\d+)', os.path.basename(zp or ''))
        return m and m.group(1) or '?'
    out = ['**AutoAttack v%s -- what it learned since v%s**' % (ver(B, new), ver(A, prev))]
    ma, mb = mobs_table(A.get('aa_mobs.lua', '')), mobs_table(B.get('aa_mobs.lua', ''))
    newmobs, newids, newspots, resp = collections.Counter(), collections.Counter(), collections.Counter(), collections.Counter()
    for k, (ids, spots, rs) in mb.items():
        if k not in ma: newmobs[k[0]] += 1; newids[k[0]] += len(ids); newspots[k[0]] += len(spots); continue
        oi, os_, ors = ma[k]
        if ids - oi: newids[k[0]] += len(ids - oi)
        if spots - os_: newspots[k[0]] += len(spots - os_)
        if rs != ors and rs: resp[k[0]] += 1
    zs = set(newmobs) | set(newids) | set(newspots) | set(resp)
    if zs:
        out.append('Mobs:')
        for z in sorted(zs, key=lambda z: -(newmobs[z] + newids[z] + newspots[z] + resp[z]))[:12]:
            bits = []
            if newmobs[z]: bits.append('%d new mobs' % newmobs[z])
            if newids[z]: bits.append('%d new IDs' % newids[z])
            if newspots[z]: bits.append('%d new spots' % newspots[z])
            if resp[z]: bits.append('%d respawn times' % resp[z])
            out.append('- %s: %s' % (zn.get(z, str(z)), ', '.join(bits)))
        if len(zs) > 12: out.append('- ... %d more zones' % (len(zs) - 12))
    ka, kb = set(lua_keys(A.get('aa_navdata.lua', ''))), set(lua_keys(B.get('aa_navdata.lua', '')))
    nk = collections.Counter(kind_of(k) for k in kb - ka if kind_of(k))
    if nk: out.append('Nav: ' + ', '.join('%d %s' % (n, KIND.get(k, k)) for k, n in nk.most_common(12)))
    ra, rb = set(re.findall(r'^\s{4}\["([^"]+)"\]\s*=\s*\{', A.get('aa_routes.lua', ''), re.M)), set(re.findall(r'^\s{4}\["([^"]+)"\]\s*=\s*\{', B.get('aa_routes.lua', ''), re.M))
    if rb - ra: out.append('Routes: ' + ', '.join(sorted(rb - ra)[:15]))
    pa, pb = set(A.get('aa_pops.lua', '').splitlines()), set(B.get('aa_pops.lua', '').splitlines())
    pn = collections.Counter(l.split('\t', 1)[0] for l in pb - pa if '\t' in l)
    if pn:
        lab = {'N': 'NM pops', 'D': 'drop lists', 'W': 'tracked drops (ffxidb)', 'I': 'item names', 'K': 'key item names', 'S': 'where-to-get notes'}
        out.append('Pop / drop data: ' + ', '.join('%d %s' % (n, lab.get(k, k)) for k, n in pn.most_common()))
    if len(out) == 1: out.append('(nothing new in the shipped data)')
    return '\n'.join(out)

def parts(text, n=1900):
    P, cur = [], ''
    for l in text.splitlines():
        if len(cur) + len(l) + 1 > n and cur: P.append(cur); cur = ''
        cur += l + '\n'
    if cur: P.append(cur)
    return P

def prev_zip(rel, ver):
    # the release zip just before <ver> in the releases folder
    def v(s):
        m = re.search(r'v(\d+)\.(\d+)\.zip$', s)
        return (int(m.group(1)), int(m.group(2))) if m else None
    cur = tuple(int(x) for x in str(ver).split('.')[:2])
    best = None
    for p in glob.glob(os.path.join(rel, 'autoattack v*.zip')):
        t = v(os.path.basename(p))
        if t and t < cur and (best is None or t > best[0]): best = (t, p)
    return best and best[1]

if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--sync', default=os.environ.get('AA_SYNC_DIR') or os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'data', 'sync'))
    ap.add_argument('--zones', default=os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'res', 'zones.lua'))
    ap.add_argument('--skip', default='Shadowhammer')
    ap.add_argument('--prev'); ap.add_argument('--new'); ap.add_argument('--out')
    a = ap.parse_args()
    zn = zone_names(a.zones)
    text = release_diff(a.prev, a.new, zn) if a.prev and a.new else sync_summary(a.sync, zn, set(x for x in a.skip.split(',') if x))
    if a.out:
        open(a.out, 'w', encoding='utf-8').write(text + '\n')
    print(text)
