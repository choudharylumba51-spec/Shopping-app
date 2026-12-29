import {mkdir,copyFile} from 'node:fs/promises';
await mkdir('dist',{recursive:true});
await copyFile('app/index.html','dist/index.html');
await copyFile('app/manifest.webmanifest','dist/manifest.webmanifest');\nawait mkdir('dist/assets',{recursive:true});\nawait copyFile('assets/easy-note-logo.svg','dist/assets/easy-note-logo.svg');
