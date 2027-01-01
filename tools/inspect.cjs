const fs = require("fs");
const path = require("path");
const root = path.join(__dirname, "..", "dump", "data");
const rd = (f) => JSON.parse(fs.readFileSync(path.join(root, f), "utf8"));
const pl = rd("Songs_call_PublicList.json");
console.log("PUBLIC", pl.length);
const night = pl.find((s) => s.Id === "NightInTunisia");
for (const k of ["Id", "Title", "BPM", "Key", "Meter", "Feel", "Genre", "Difficulty", "Form", "ScaleByKind", "Variants", "Swing", "Status", "Featured", "Source", "Data"]) {
  const v = night[k];
  console.log("NIGHT_" + k, v === undefined ? "undefined" : JSON.stringify(k === "Data" ? { BPM: v.BPM, Bars: v.Bars, chords: (v.Chords || []).length, sections: (v.Sections || []).length } : v).slice(0, 800));
}
console.log("NIGHT_DATAKEYS", Object.keys(night.Data || {}));
console.log("NIGHT_SECTIONS", JSON.stringify(night.Data && night.Data.Sections).slice(0, 900));
const ata = rd("SongData/AllTheThingsYouAre.json");
console.log("ATTAY keys", Object.keys(ata));
console.log("ATTAY Sections", JSON.stringify(ata.Sections).slice(0, 1200));
console.log("ATTAY Meta", JSON.stringify(ata.Meta).slice(0, 800));
const songs = rd("Shared_Songs.json");
console.log("SONGS_All type", Array.isArray(songs.All) ? "array" : typeof songs.All, songs.All && songs.All.length, "ById", Object.keys(songs.ById || {}).length, "Active", Object.keys(songs.Active || {}).length, "List", Array.isArray(songs.List) ? songs.List.length : typeof songs.List);
console.log("SONGS_List sample", JSON.stringify(Array.isArray(songs.List) ? songs.List.slice(0, 5) : Object.keys(songs.List || {}).slice(0, 5)));
const prods = rd("Shared_Products.json");
console.log("PRODUCTS keys", Object.keys(prods));
try {
  console.log("PRODUCTS list", JSON.stringify((prods.List || prods.Kits || prods.ById || {})).slice(0, 1500));
} catch {}
