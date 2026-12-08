from PIL import Image, ImageDraw
from pathlib import Path
import sys
source=Path(sys.argv[1])/'dks-logo.png'
android=Path(sys.argv[2])/'app/src/main/res'
im=Image.open(source).convert('RGBA').resize((512,512),Image.Resampling.LANCZOS)
# Keep the supplied circular badge and make the outside transparent.
mask=Image.new('L',(512,512),0); ImageDraw.Draw(mask).ellipse((2,2,510,510),fill=255)
im.putalpha(mask)
for density,size in [('mdpi',48),('hdpi',72),('xhdpi',96),('xxhdpi',144),('xxxhdpi',192)]:
    folder=android/f'mipmap-{density}'; folder.mkdir(parents=True,exist_ok=True)
    icon=im.resize((size,size),Image.Resampling.LANCZOS)
    for name in ['ic_launcher.png','ic_launcher_round.png','ic_launcher_foreground.png']:
        icon.save(folder/name,optimize=True)
print('DKS launcher icons generated')
