import { readFile, writeFile } from "node:fs/promises";
const path = process.argv[2];
if (!path) throw new Error("Pass the Android app build.gradle path");
let source = await readFile(path, "utf8");
source = source.replace(/versionCode\\s+\\d+/, "versionCode 2");
source = source.replace(/versionName\\s+["'][^"']+["']/, 'versionName "1.1"');
if (!source.includes('versionName "1.1"')) throw new Error("Could not set Android versionName");
await writeFile(path, source);
