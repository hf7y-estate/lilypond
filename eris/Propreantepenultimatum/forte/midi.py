import struct
def parse(p):
    d=open(p,'rb').read()
    fmt,n,div=struct.unpack('>HHH',d[8:14]);pos=14;tr=[]
    for _ in range(n):
        assert d[pos:pos+4]==b'MTrk';ln=struct.unpack('>I',d[pos+4:pos+8])[0];t=d[pos+8:pos+8+ln];pos+=8+ln
        i=0;tm=0;name='';notes=[];on={};rs=None
        while i<len(t):
            v=0
            while True:
                b=t[i];i+=1;v=(v<<7)|(b&127)
                if b<128:break
            tm+=v;b=t[i]
            if b==0xff:
                ty=t[i+1];l=t[i+2];data=t[i+3:i+3+l];i+=3+l
                if ty==3:name=data.decode('latin1')
                continue
            if b in(0xf0,0xf7):
                l=t[i+1];i+=2+l;continue
            if b>=128:rs=b;i+=1
            st=rs;k=st>>4
            if k in(8,9,10,11,14):
                a,c=t[i],t[i+1];i+=2
                if k==9 and c>0:on[a]=tm
                elif k in(8,9):
                    if a in on:notes.append((on.pop(a)/div,tm/div,a))
            else:
                i+=1 if k in(12,13) else 0
        tr.append((name,sorted(notes)))
    return tr
if __name__=='__main__':
    for n,no in parse('/home/zach/Documents/Projects/lilypond/eris/Propreantepenultimatum/Propreantepenultimatum_Spencer.midi'):
        print(repr(n),len(no),no[:3],no[-1:] )
