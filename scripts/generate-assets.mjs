import {mkdir,readFile} from 'node:fs/promises';
import sharp from 'sharp';
await mkdir('resources',{recursive:true});
const logo=await readFile('assets/easy-note-logo.svg');
await sharp(logo).resize(1024,1024).png().toFile('resources/icon.png');
const splashBg=Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" width="2732" height="2732"><rect width="2732" height="2732" fill="#123b70"/></svg>');
const mark=await sharp(logo).resize(620,620).png().toBuffer();
await sharp(splashBg).composite([{input:mark,left:1056,top:1056}]).png().toFile('resources/splash.png');
