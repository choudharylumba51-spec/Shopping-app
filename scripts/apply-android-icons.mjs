import { mkdir, readFile, writeFile, rm } from "node:fs/promises";
import path from "node:path";
import sharp from "sharp";
const logo = await readFile("assets/easy-note-logo.svg");
const sizes = { mdpi: 48, hdpi: 72, xhdpi: 96, xxhdpi: 144, xxxhdpi: 192 };
const androidRes = path.join("android", "app", "src", "main", "res");
const base = await sharp(logo).resize(512, 512, { fit: "contain" }).png().toBuffer();
for (const [density, size] of Object.entries(sizes)) {
  const dir = path.join(androidRes, "mipmap-" + density);
  await mkdir(dir, { recursive: true });
  const png = await sharp(base).resize(size, size).png().toBuffer();
  await writeFile(path.join(dir, "ic_launcher.png"), png);
  await writeFile(path.join(dir, "ic_launcher_round.png"), png);
}
// Remove Capacitor's default adaptive icon XML so Android uses the branded PNGs above.
await rm(path.join(androidRes, "mipmap-anydpi-v26", "ic_launcher.xml"), { force: true });
await rm(path.join(androidRes, "mipmap-anydpi-v26", "ic_launcher_round.xml"), { force: true });
console.log("Applied EASY NOTE branded launcher icons to all Android densities.");
