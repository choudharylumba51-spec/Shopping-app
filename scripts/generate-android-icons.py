from PIL import Image, ImageDraw
from pathlib import Path
import sys
source=Path(sys.argv[1])/'dks-logo.png'
android=Path(sys.argv[2])/'app/src/main/res'
im=Image.open(source).convert('RGBA').resize((512,512),Image.Resampling.LANCZOS)
# Preserve the complete badge: family, large DKS lettering, and HANDLOOM ribbon.
mask=Image.new('L',(512,512),0)
ImageDraw.Draw(mask).ellipse((2,2,510,510),fill=255)
im.putalpha(mask)
# Adaptive launcher icons crop their foreground; keep the complete logo inside its safe area.
foreground=Image.new('RGBA',(512,512),(0,0,0,0))
badge=im.resize((320,320),Image.Resampling.LANCZOS)
foreground.alpha_composite(badge,((512-320)//2,(512-320)//2))
for density,size in [('mdpi',48),('hdpi',72),('xhdpi',96),('xxhdpi',144),('xxxhdpi',192)]:
    folder=android/f'mipmap-{density}'
    folder.mkdir(parents=True,exist_ok=True)
    icon=im.resize((size,size),Image.Resampling.LANCZOS)
    fg=foreground.resize((size,size),Image.Resampling.LANCZOS)
    icon.save(folder/'ic_launcher.png',optimize=True)
    icon.save(folder/'ic_launcher_round.png',optimize=True)
    fg.save(folder/'ic_launcher_foreground.png',optimize=True)
print('Full DKS Handloom badge launcher icons generated')
