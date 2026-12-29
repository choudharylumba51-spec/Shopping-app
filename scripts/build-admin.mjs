import {mkdir,copyFile} from 'node:fs/promises';
await mkdir('admin/dist',{recursive:true});
await copyFile('admin/index.html','admin/dist/index.html');
await copyFile('admin/manifest.webmanifest','admin/dist/manifest.webmanifest');\nawait mkdir('admin/dist/assets',{recursive:true});\nawait copyFile('assets/easy-note-logo.svg','admin/dist/assets/easy-note-logo.svg');
