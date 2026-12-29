import {mkdir} from 'node:fs/promises';
import sharp from 'sharp';
await mkdir('resources',{recursive:true});
const logo=Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 128 128"><rect width="128" height="128" rx="28" fill="#fff"/><path d="M31 18h54a8 8 0 0 1 8 8v76a8 8 0 0 1-8 8H31a8 8 0 0 1-8-8V26a8 8 0 0 1 8-8Z" fill="#eaf4ff" stroke="#1769a6" stroke-width="6"/><path d="M40 43h37M40 59h37M40 75h27" stroke="#1769a6" stroke-width="6" stroke-linecap="round"/><path d="m82 88 22-22 9 9-22 22-13 4Z" fill="#1769a6"/><path d="m104 66 5-5a6 6 0 0 1 9 9l-5 5Z" fill="#78b7eb"/></svg>');
await sharp(logo).resize(1024,1024).png().toFile('resources/icon.png');
const splashBg=Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" width="2732" height="2732"><rect width="2732" height="2732" fill="#123b70"/></svg>');
const mark=await sharp(logo).resize(620,620).png().toBuffer();
await sharp(splashBg).composite([{input:mark,left:1056,top:1056}]).png().toFile('resources/splash.png');
