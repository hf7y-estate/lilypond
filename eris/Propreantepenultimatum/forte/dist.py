# Trichord census of the current MIDI (concert): every sonority of 3+ pitch classes, weighted
# by its duration (quarters); a sonority of n>3 pcs counts each of its 3-note subsets,
# sharing its duration among them. Flute out of A3-A4 (quarters 120-240). Drums out.
import sys, itertools, collections
sys.path.insert(0, sys.argv[1]); from midi import parse
TRI={(0,1,2):'3-1',(0,1,3):'3-2',(0,1,4):'3-3',(0,1,5):'3-4',(0,1,6):'3-5',(0,2,4):'3-6',(0,2,5):'3-7',(0,2,6):'3-8',(0,2,7):'3-9',(0,3,6):'3-10',(0,3,7):'3-11',(0,4,8):'3-12'}
def prime(s):
    s=sorted(set(s)); best=None
    for inv in (0,1):
        t=sorted({(-x)%12 for x in s}) if inv else s
        for i in range(len(t)):
            r=t[i:]+[x+12 for x in t[:i]]; r=tuple(x-r[0] for x in r); k=(r[-1],)+r
            if best is None or k<best[0]: best=(k,r)
    return best[1]
KEEP={'Ww 1:','Ww 2:','Ww 3:','Trumpet 1:','Trumpet 2:','Trombone:','Tuba:'}
notes=[]
for n,l in parse(sys.argv[2]):
    if n in KEEP:
        for s,e,p in l:
            if n=='Ww 3:' and 120-1e-6<=s<240-1e-6: continue
            notes.append((s,e,p))
pts=sorted({x for s,e,p in notes for x in (s,e)})
sec=lambda q: 'A' if q<300 else ('B' if q<358 else 'C')
cnt=collections.defaultdict(float)
for a,b in zip(pts,pts[1:]):
    pcs={p%12 for s,e,p in notes if s<=a+1e-9 and e>=b-1e-9}
    if len(pcs)<3: continue
    subs=list(itertools.combinations(sorted(pcs),3))
    for c in subs: cnt[(sec(a),TRI[prime(c)])]+=(b-a)/len(subs)
print('class\tsection\tquarters')
for (s,c),v in sorted(cnt.items()): print(f'{c}\t{s}\t{v:.1f}')
# melodic: each part's consecutive 3 distinct-pc attacks, weighted by the window's span
mel=collections.defaultdict(float)
for n,l in parse(sys.argv[2]):
    if n not in KEEP: continue
    l=[(s,e,p) for s,e,p in l if not (n=='Ww 3:' and 120-1e-6<=s<240-1e-6)]
    by=collections.defaultdict(list)
    for s,e,p in l: by[s].append(p)
    line=[(s,max(ps)) for s,ps in sorted(by.items())]  # top note of each attack
    for i in range(len(line)-2):
        w=line[i:i+3]; pcs={p%12 for s,p in w}
        if len(pcs)==3: mel[(sec(w[0][0]),TRI[prime(pcs)])]+=1
print('MEL class\tsection\twindows')
for (s,c),v in sorted(mel.items()): print(f'{c}\t{s}\t{v:.0f}')
