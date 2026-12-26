# Where the outside-family trichords are: chords whose 3-subsets include a class outside
# F1 (3-7) and F2 (3-1..3-5), and melodic windows outside them. Bar numbers: written-out form.
import sys, itertools, collections
sys.path.insert(0, sys.argv[1]); from midi import parse
exec(open(sys.argv[1]+'/dist.py').read().split('KEEP=')[0].split('from midi import parse')[1])
FAM={'3-1','3-2','3-3','3-4','3-5','3-7'}
NM=['C','C#','D','Eb','E','F','F#','G','Ab','A','Bb','B']
SH={'Ww 1:':'Ww1','Ww 2:':'Ww2','Ww 3:':'Fl','Trumpet 1:':'Tp1','Trumpet 2:':'Tp2','Trombone:':'Tbn','Tuba:':'Tba'}
def bar(q):
    if q<300: return 1+int(q//4), q%4
    if q<312: return 76+int((q-300)//4), (q-300)%4
    if q<314: return 79, q-312
    if q<358: return 80+int((q-314)//4), (q-314)%4
    return 91+int((q-358)//4), (q-358)%4
notes=[]
for n,l in parse(sys.argv[2]):
    if n in SH:
        for s,e,p in l:
            if n=='Ww 3:' and 120-1e-6<=s<240-1e-6: continue
            notes.append((s,e,p,SH[n]))
pts=sorted({x for s,e,p,_ in notes for x in (s,e)})
rows=[]
for a,b in zip(pts,pts[1:]):
    snd=[(p,n) for s,e,p,n in notes if s<=a+1e-9 and e>=b-1e-9]
    pcs=sorted({p%12 for p,n in snd})
    if len(pcs)<3: continue
    subs=list(itertools.combinations(pcs,3))
    bad=[TRI[prime(c)] for c in subs if TRI[prime(c)] not in FAM]
    if bad:
        br,bt=bar(a)
        rows.append((br,round(bt,2),round((b-a)*len(bad)/len(subs),2),'{'+' '.join(NM[x] for x in pcs)+'}',','.join(sorted(set(bad))),' '.join(sorted({f'{n}:{NM[p%12]}{p//12-1}' for p,n in snd}))))
print('CHORDS bar beat q_out pcs outside_classes sounding')
for r in rows: print(*r, sep='\t')
print('MELODIC part bar notes class')
for n,l in parse(sys.argv[2]):
    if n not in SH: continue
    l=[(s,e,p) for s,e,p in l if not (n=='Ww 3:' and 120-1e-6<=s<240-1e-6)]
    by=collections.defaultdict(list)
    for s,e,p in l: by[s].append(p)
    line=[(s,max(ps)) for s,ps in sorted(by.items())]
    for i in range(len(line)-2):
        w=line[i:i+3]; pcs={p%12 for s,p in w}
        if len(pcs)==3 and TRI[prime(pcs)] not in FAM:
            print(SH[n], bar(w[0][0])[0], ' '.join(f'{NM[p%12]}{p//12-1}' for s,p in w), TRI[prime(pcs)], sep='\t')
