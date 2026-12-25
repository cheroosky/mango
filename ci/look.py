from PIL import Image
import glob,sys
for v in ('old','new'):
    for f in sorted(glob.glob(f'out/{v}-anim*/*.png')):
        im=Image.open(f).convert('RGB'); px=im.load(); w,h=im.size
        R=[(x,y) for y in range(h) for x in range(w) if px[x,y][0]>200 and px[x,y][1]<60 and px[x,y][2]<60]
        B=[(x,y) for y in range(h) for x in range(w) if px[x,y][2]>200 and px[x,y][1]<60 and px[x,y][0]<60]
        bb=lambda p:(min(a for a,_ in p),max(a for a,_ in p)) if p else None
        print(v,f,im.size,'focused',len(R),bb(R),'| unfocused',len(B),bb(B))
