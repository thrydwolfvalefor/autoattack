#!/usr/bin/env python3
"""AutoAttack release check (v9.31). Run it LAST, after every other change to the
release files and right before the commit:

  python tools/release_sizes.py           write the real sizes and check
  python tools/release_sizes.py --check   only check (exit code 1 when wrong)

manifest.txt: every "<key>=<file> <bytes>" line, whatever its key (file, extra, nav,
mesh, nms, mobs, pops, shops, routes, navdata), and version = _addon.version.
mesh/index.txt: every "<file> <bytes>" line. Every .lua must compile when a Lua is
available (lupa). A wrong size stops "aa update" on every PC (v9.20-v9.28, v9.30).
"""
import os, re, sys
root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
check, wrong = '--check' in sys.argv, []
rd = lambda p: open(os.path.join(root, p), encoding='utf-8', newline='').read()
def wr(p, t): open(os.path.join(root, p), 'w', encoding='utf-8', newline='').write(t)
def fix(text, pat, base):
    def one(m):
        p = os.path.join(root, base, m[2])
        if not os.path.exists(p): wrong.append('%s: listed but not there' % m[2]); return m[0]
        n = os.path.getsize(p)
        if n != int(m[4]): wrong.append('%s: %s -> %d' % (m[2], m[4], n))
        return m[1] + m[2] + m[3] + str(n)
    return re.sub(pat, one, text, flags=re.M)
man = rd('manifest.txt')
ver = re.search(r"(?m)^_addon\.version\s*=\s*'([^']+)'", rd('autoattack.lua'))[1]
new = fix(man, r'^(\w+\s*=\s*)([\w.\-]+)(\s+)(\d+)', '')
if re.search(r'(?m)^version\s*=\s*(\S+)', man)[1] != ver:
    wrong.append('version -> ' + ver); new = re.sub(r'(?m)^(version\s*=\s*)\S+', r'\g<1>' + ver, new)
idx = rd('mesh/index.txt') if os.path.exists(os.path.join(root, 'mesh/index.txt')) else None
nidx = idx and fix(idx, r'^()([\w./\-]+)(\s+)(\d+)', 'mesh')
missing = [w for w in wrong if 'not there' in w]
if not check:
    if new != man: wr('manifest.txt', new)
    if idx and nidx != idx: wr('mesh/index.txt', nidx)
bad = []
try:
    import lupa.lua51 as L
    f = L.LuaRuntime(encoding='latin-1').eval('function(s) local c, e = loadstring(s) return e end')
    for n in re.findall(r'(?m)^\w+\s*=\s*([\w.\-]+\.lua)\s', new):
        e = f(open(os.path.join(root, n), encoding='latin-1', newline='').read())
        if e: bad.append('%s does not compile: %s' % (n, e))
except ImportError: pass
print('v%s: %s' % (ver, 'sizes ok' if not wrong else ('WRONG: ' if check else 'corrected: ') + '; '.join(wrong)))
for b in bad: print(b)
sys.exit(1 if bad or missing or (check and wrong) else 0)
