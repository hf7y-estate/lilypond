# For each anomalous vertical (from the sweep's anomalies.tsv brackets), try every
# one-semitone change of one sounding pitch class; keep the changes whose result is
# a trichord in F1 (3-7) or F2 (3-1..3-5).
PC={'C':0,'C#':1,'Db':1,'D':2,'Eb':3,'D#':3,'E':4,'F':5,'F#':6,'Gb':6,'G':7,'G#':8,'Ab':8,'A':9,'A#':10,'Bb':10,'B':11}
NAME=['C','C#','D','Eb','E','F','F#','G','Ab','A','Bb','B']
TRI={(0,1,2):'3-1',(0,1,3):'3-2',(0,1,4):'3-3',(0,1,5):'3-4',(0,1,6):'3-5',(0,2,4):'3-6',(0,2,5):'3-7',(0,2,6):'3-8',(0,2,7):'3-9',(0,3,6):'3-10',(0,3,7):'3-11',(0,4,8):'3-12'}
FAM={'3-1','3-2','3-3','3-4','3-5','3-7'}
def prime(s):
    s=sorted(set(s)); best=None
    for inv in (False,True):
        t=sorted({(-x)%12 for x in s}) if inv else s
        for i in range(len(t)):
            r=t[i:]+[x+12 for x in t[:i]]; r=tuple(x-r[0] for x in r)
            key=(r[-1],)+r
            if best is None or key<best[0]: best=(key,r)
    return best[1]
def cls(s):
    p=prime(s); return TRI.get(p, 'n=%d %s'%(len(p),p))
cases=[
 ('45/60 b3', {'Tbn':'G','Ww1':'A','Ww2':'B'}),
 ('74 b2', {'Tbn':'E','Tpt1':'Bb','Tpt2':'G','Ww1':'E','Ww2':'G','Ww3':'E'}),
 ('74 b2.67', {'Tbn':'E','Tpt1':'Bb','TptWw':'F#','Ww3':'F#'}),
 ('82 b3', {'Tbn':'Eb','TptWw':'A','Tuba':'C'}),
 ('84 b3', {'Tbn':'C','TptWw':'F','Tuba':'Ab'}),
 ('85 b0', {'Tbn':'D','TptWw':'G','Tuba':'A'}),
 ('87 b2', {'Tbn':'G','Tpt1':'Bb','TptWw':'C#'}),
 ('87 b3', {'Tbn':'G','Tpt1':'Bb','TptWw':'C#','Tuba':'Bb'}),
 ('88 b2', {'Tbn':'E','Tpt1':'Bb','TptWw':'C#','Tuba':'Ab'}),
 ('90 b0', {'Tbn':'A','TptWw':'D','Tuba':'G'}),
]
for name,v in cases:
    pcs={p:PC[n] for p,n in v.items()}
    print(name, sorted({NAME[x] for x in pcs.values()}), cls(pcs.values()))
    for part,x in pcs.items():
        for d in (-1,1):
            new=dict(pcs); new[part]=(x+d)%12
            c=cls(new.values())
            if c in FAM: print('   %-6s %s->%s  %s %s'%(part,NAME[x],NAME[(x+d)%12],c,sorted({NAME[y] for y in new.values()})))
