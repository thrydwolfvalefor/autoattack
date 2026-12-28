#!/usr/bin/env python3
"""AutoAttack: merge what AA saw in game (NPCs / objects) into nav_npcs.lua.

  python tools/merge_npcs.py nav_npcs.lua <file or folder> [...]

Inputs: data/npcs/<zone>.txt, the sync folder's npcs_<name>_<zone>.txt, or an old
data/nav_npcs_seen.lua. Run it before each release (v7.61). Rules:
  * checked spots (with an index): the list's row for that NPC is corrected and gets
    its height; an NPC the list doesn't have is added.
  * old, unchecked spots (flag L / nav_npcs_seen.lua): only add missing names.
  * left out: things that walk around (r) when the list has them already, ???,
    names that are only digits, caskets / pyxides, monsters (aa_mobs.lua next to
    the list), and spots seen on one visit only that contradict another PC's.
"""
import sys, os, re, math, glob, collections

def main(path, sources):
    lines = open(path, encoding='utf-8', newline='').read().split('\n')
    unq = lambda s: re.sub(r'\\(.)', lambda m: '\t' if m[1] == 't' else m[1], s)
    quo = lambda s: s.replace('\\', '\\\\').replace('"', '\\"').replace('\t', '\\t')
    head, rows = [], []
    for l in lines:
        m = re.match(r'^"(.*)",?\s*$', l)
        if m:
            f = unq(m[1]).split('\t') + ['', '']
            rows.append([f[0], int(f[1]), int(f[2]), int(f[3]), f[4], f[5]])
        elif not rows: head.append(l)
    mobs = collections.defaultdict(set)
    mp = os.path.join(os.path.dirname(os.path.abspath(path)), 'aa_mobs.lua')
    if os.path.exists(mp):
        z = None
        for l in open(mp, encoding='utf-8', errors='replace'):
            m = re.match(r'^#(\d+)\s*$', l)
            if m: z = int(m[1])
            elif z and '\t' in l: mobs[z].add(l.split('\t')[0])
    seen, old = {}, {}
    def one(p):
        txt = open(p, encoding='utf-8', errors='replace').read()
        if p.endswith('.lua') or p.endswith('.old'):
            for k, x, y in re.findall(r'\["((?:[^"\\]|\\.)*)"\] = \{(-?\d+), (-?\d+)\}', txt):
                n = re.split(r'\t|\\t|\\9', k)
                if len(n) == 2: old.setdefault((n[0].replace('\\"', '"'), int(n[1])), (int(x), int(y)))
            return
        z = int(re.search(r'(\d+)\.txt$', p)[1])
        for l in txt.split('\n'):
            f = l.split('\t')
            if len(f) < 9: continue
            i, n, x, y, h, fl, last, k = int(f[0]), f[1], float(f[2]), float(f[3]), f[4], f[5], int(f[6]), int(f[7])
            if i == 0: old.setdefault((n, z), (round(x), round(y))); continue
            r = seen.get((z, i))
            if not r or (k > 1, last) > (r[5] > 1, r[6]): seen[(z, i)] = (n, x, y, h, fl, k, last)
    for s in sources:
        if os.path.isdir(s):
            for p in sorted(glob.glob(os.path.join(s, '*.txt'))):
                if re.match(r'^(npcs_.*_)?\d+\.txt$', os.path.basename(p)): one(p)
        elif os.path.exists(s): one(s)
    junk = lambda n, z: (n == '???' or re.match(r'^\W*\d+\W*$', n) or n in ('Treasure Casket', 'Sturdy Pyxis', 'Riftworn Pyxis')
                         or n in mobs[z] or n.startswith('Breeding Monster'))
    by = collections.defaultdict(list)
    for r in rows: by[(r[0], r[1])].append(r)
    got = collections.defaultdict(list)
    for (z, i), (n, x, y, h, fl, k, last) in seen.items():
        if not junk(n, z): got[(n, z)].append((x, y, h, fl))
    c = collections.Counter()
    for (n, z), L in got.items():
        free = list(by[(n, z)])
        L.sort(key=lambda s: min([math.hypot(s[0] - r[2], s[1] - r[3]) for r in free] or [0]))
        for x, y, h, fl in L:
            hs = str(round(float(h))) if h else ''
            r = min(free, key=lambda r: math.hypot(x - r[2], y - r[3])) if free else None
            d = math.hypot(x - r[2], y - r[3]) if r else None
            if r and 'r' in fl: free.remove(r); continue
            if r and (d <= 10 or (len(by[(n, z)]) == 1 and len(L) == 1)):
                free.remove(r)
                c['corrected' if d > 3 else 'confirmed'] += 1
                r[2], r[3] = round(x), round(y)
                if hs: r[5] = hs
            else:
                nr = [n, z, round(x), round(y), by[(n, z)][0][4] if by[(n, z)] else '', hs]
                rows.append(nr); by[(n, z)].append(nr); c['added'] += 1
    for (n, z), (x, y) in old.items():
        if not by[(n, z)] and not junk(n, z):
            nr = [n, z, x, y, '', '']
            rows.append(nr); by[(n, z)].append(nr); c['added (old)'] += 1
    rows.sort(key=lambda r: (r[0], r[1]))
    out = []
    for r in rows:
        s = '\t'.join([r[0], str(r[1]), str(r[2]), str(r[3])])
        if r[4] or r[5]: s += '\t' + r[4]
        if r[5]: s += '\t' + r[5]
        out.append('"%s",' % quo(s))
    open(path, 'w', encoding='utf-8', newline='').write('\n'.join(head + out + ['}', '']))
    print('nav_npcs: %d rows; %s' % (len(rows), ', '.join('%s %d' % x for x in sorted(c.items())) or 'nothing new'))

if __name__ == '__main__':
    if len(sys.argv) < 3: sys.exit(__doc__)
    main(sys.argv[1], sys.argv[2:])
