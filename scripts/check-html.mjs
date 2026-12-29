import {readFile} from 'node:fs/promises';
for (const path of ['app/index.html','admin/index.html']) {
  const html=await readFile(path,'utf8');
  const scripts=[...html.matchAll(/<script(?:\\s[^>]*)?>([\\s\\S]*?)<\\/script>/gi)];
  for (let i=0;i<scripts.length;i++) {
    try { new Function(scripts[i][1]); }
    catch (error) { console.error(path+' inline script '+(i+1)+': '+error.message); process.exitCode=1; }
  }
  if (!scripts.length) { console.error(path+': no inline script found'); process.exitCode=1; }
}
if (process.exitCode) process.exit(process.exitCode);
console.log('Customer and Admin inline JavaScript syntax OK');
