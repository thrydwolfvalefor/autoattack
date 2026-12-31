# AutoAttack data audit (v9.77): pops / spawns / drops gaps of aa_pops.lua, aa_mobs.lua, aa_nms.lua.
# Usage: audit_data.py <autoattack dir> <LandSandBoat server dir>   (writes audit.json, set OUT=... to change)
import re, os, glob, yaml, json, collections
import sys
AA = sys.argv[1] if len(sys.argv) > 1 else '.'; LSB = sys.argv[2] if len(sys.argv) > 2 else '../landsandboat/server'
def norm(s): return re.sub(r'[^a-z0-9]','',s.lower())
# aa_pops
N={}; D={}; W={}; I={}; K={}
for l in open(AA+'/aa_pops.lua',encoding='utf-8'):
    f=l.rstrip('\n').split('\t')
    if f[0]=='N': N.setdefault((int(f[2]),norm(f[1])),[]).append(f)
    elif f[0]=='D': D[(int(f[2]),norm(f[1]))]=f
    elif f[0]=='W': W[(int(f[2]),norm(f[1]))]=f
    elif f[0]=='I': I[int(f[1])]=f[2]
    elif f[0]=='K': K[int(f[1])]=f[2]
# aa_mobs: zone -> name -> flags, spots
mobs=collections.defaultdict(dict); z=None
for l in open(AA+'/aa_mobs.lua',encoding='utf-8'):
    if l.startswith('#') and l[1:].strip().isdigit(): z=int(l[1:]); continue
    f=l.rstrip('\n').split('\t')
    if z is not None and len(f)>=5: mobs[z][norm(f[0])]=(f[0],f[2],f[5] if len(f)>5 else '')
nmsf=collections.defaultdict(dict)
for l in open(AA+'/aa_nms.lua',encoding='utf-8'):
    m=re.match(r'^"([^\t]+)\t(\d+)\t([^\t]*)\t',l)
    if m: nmsf[int(m.group(2))][norm(m.group(1))]=m.group(3)
ZONE=yaml.safe_load(open(LSB+'/data/enums/zone.yaml'))['values']; ZN={v:k for k,v in ZONE.items()}
# 1) zones whose ??? scripts are stubs
stub=collections.defaultdict(list)
for zd in glob.glob(LSB+'/scripts/zones/*'):
    zid=ZONE.get(re.sub(r'[^A-Z0-9]','_',os.path.basename(zd).upper()).replace('__','_'))
    for sf in glob.glob(zd+'/npcs/qm*.lua'):
        s=open(sf,encoding='utf-8',errors='replace').read()
        sp=re.search(r'-- Spawns (.+)',s)
        body=re.sub(r'--[^\n]*','',s)
        if sp and not re.search(r'popFromQM|qmOnTrade|qmOnTrigger|SpawnMob|npcUtil|trade', body):
            stub[os.path.basename(zd)].append((os.path.basename(sf)[:-4], sp.group(1).strip()))
# 2) NMs in aa_mobs (flag N) lacking: N line, spawn spots, drops
gap=collections.defaultdict(lambda: collections.defaultdict(list))
for z,ms in mobs.items():
    for k,(name,flags,spots) in ms.items():
        if 'N' not in flags: continue
        has_pop=(z,k) in N; has_spot=bool(spots) or bool(nmsf[z].get(k)); has_drop=(z,k) in D or (z,k) in W
        if not has_drop: gap[z]['nodrop'].append(name)
        if not has_spot and not has_pop: gap[z]['nospawn'].append(name)
# 3) pop chain: N trade items / kis with no drop source
src_item=collections.defaultdict(set); src_ki=collections.defaultdict(set)
for (z,k),f in list(D.items())+list(W.items()):
    for x in (f[4] if len(f)>4 else '').split(','):
        if ':' in x: src_item[int(x.split(':')[0])].add((z,f[1]))
    if f[0]=='D' and len(f)>5:
        for x in f[5].split(','):
            if x.isdigit(): src_ki[int(x)].add((z,f[1]))
broken=collections.defaultdict(list)
for (z,k),lst in N.items():
    for f in lst:
        for x in f[5].split(','):
            if x.isdigit() and int(x) not in src_item: broken[z].append((f[1],'item',int(x),I.get(int(x),'?')))
        for x in f[6].split(','):
            if x.isdigit() and int(x) not in src_ki: broken[z].append((f[1],'ki',int(x),K.get(int(x),'?')))
json.dump({'stub':stub,'gap':{z:dict(v) for z,v in gap.items()},'broken':broken,'ZN':ZN},open(os.environ.get('OUT','/tmp/audit.json'),'w'),default=list)
print('stub zones:'); [print(' ',z,len(v)) for z,v in sorted(stub.items())]
tot_nd=sum(len(v.get('nodrop',[])) for v in gap.values()); tot_ns=sum(len(v.get('nospawn',[])) for v in gap.values())
print('NMs without drops:',tot_nd,' NMs without spawn/pop:',tot_ns)
print('broken pop chains:',sum(len(v) for v in broken.values()))
for z,v in sorted(broken.items()):
    for x in v: print('  ',z,ZN.get(z),x)
