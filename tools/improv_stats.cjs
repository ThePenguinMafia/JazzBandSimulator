const fs = require("fs");
const path = require("path");
const dir = path.join(__dirname, "..", "dump", "improv");
const files = fs.readdirSync(dir).filter((f) => f.endsWith(".json"));
let noSolo = 0, noPick = 0, multiPickSongs = 0, multiWindow = 0, maxWindows = 0, maxWindowsSong = "";
let pickRanges = new Set(), totalChairs = 0, retiredPicks = 0;
for (const f of files) {
  const j = JSON.parse(fs.readFileSync(path.join(dir, f), "utf8"));
  const ranges = new Set();
  for (const c of Object.values(j.chairs || {})) {
    totalChairs++;
    if (!c.practice) { noPick++; continue; }
    if (c.practice.noSolo) { noSolo++; if (j.status === "Retired") retiredPicks++; }
    ranges.add(c.practice.fromQ + ":" + c.practice.toQ);
    pickRanges.add(c.practice.fromQ + ":" + c.practice.toQ);
    const n = (c.windows || []).length;
    if (n > 1) multiWindow++;
    if (n > maxWindows) { maxWindows = n; maxWindowsSong = j.id + ":" + c.id; }
  }
  if (ranges.size > 1) multiPickSongs++;
}
const inst = JSON.parse(fs.readFileSync(path.join(__dirname, "..", "dump", "improv_instruments.json"), "utf8"));
const chairs = JSON.parse(fs.readFileSync(path.join(__dirname, "..", "dump", "improv_chairs.json"), "utf8"));
console.log(JSON.stringify({
  songs: files.length, totalChairs, noPick, noSoloPicks: noSolo, retiredNoSolo: retiredPicks,
  songsWithDifferentPickByChair: multiPickSongs, chairsWithMultiWindows: multiWindow, maxWindows, maxWindowsSong,
  distinctPickRanges: pickRanges.size,
  instrumentVariants: Object.keys(inst).length, instruments: Object.keys(inst),
  chairCount: chairs.length, chairIds: chairs.map((c) => c.id),
  sections: [...new Set(chairs.map((c) => c.section))],
}, null, 1));
