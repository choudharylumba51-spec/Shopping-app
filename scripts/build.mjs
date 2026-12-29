import { mkdir, copyFile } from 'node:fs/promises';
await mkdir('dist', { recursive: true });
await copyFile('app/index.html', 'dist/index.html');
await copyFile('app/manifest.webmanifest', 'dist/manifest.webmanifest');
