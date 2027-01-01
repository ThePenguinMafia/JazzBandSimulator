const fs = require("fs");
const path = require("path");
const dir = path.join(__dirname, "..", "dump", "improv");
const files = fs.readdirSync(dir).filter((f) => f.endsWith(".json"));
const counts = { songs: 0, withPractice: 0, withWindows: 0, chairs: 0, windows: 0, statuses: {}, error: 0 };
for (const f of files) {
  let j;
  try { j = JSON.parse(fs.readFileSync(path.join(dir, f), "utf8")); } catch (e) { counts.error++; continue; }
  counts.songs++;
  counts.statuses[j.status] = (counts.statuses[j.status] || 0) + 1;
  for (const c of Object.values(j.chairs || {})) {
    counts.chairs++;
    if (c.practice) counts.withPractice++;
    if (c.windows && c.windows.length) { counts.withWindows++; counts.windows += c.windows.length; }
  }
}
console.log("COUNTS", JSON.stringify(counts));
for (const id of ["NightInTunisia", "AllTheThingsYouAre"]) {
  const j = JSON.parse(fs.readFileSync(path.join(dir, id + ".json"), "utf8"));
  console.log("==", id, j.title, j.status, j.bpm, j.key, j.meter, j.feel, "scaleByKind", JSON.stringify(j.scaleByKind));
  console.log("sections", j.sections.map((s) => `${s.Id}:${s.Label} ${s.Bars} slot=${s.Slot}`).join(" | "));
  console.log("slots", j.slots.map((s) => `${s.index}:${s.kind} bars ${s.startBar}-${s.endBar} orig=${JSON.stringify(s.originalChairs)}`).join(" | "));
  for (const cid of ["ALTO_LEAD", "DRUMS", "PIANO", "TENOR_1"]) {
    const c = j.chairs[cid];
    if (!c) continue;
    console.log("CHAIR", cid, c.inst, "pick", c.practice && JSON.stringify(c.practice), "windows", (c.windows || []).map((w) => `slot${w.slot} bars ${w.startBar}-${w.endBar} role=${w.role} fmt=${w.format}`).join("; "));
  }
  const m = j.maps["pick:" + (j.chairs.DRUMS.practice ? j.chairs.DRUMS.practice.fromQ + ":" + j.chairs.DRUMS.practice.toQ : "")];
  console.log("drumPickMap", m && m.Drums ? JSON.stringify(m.Drums.lanes) : m ? Object.keys(m).join(",") : "none");
  const m2 = j.chairs.ALTO_LEAD.practice ? j.maps["pick:" + j.chairs.ALTO_LEAD.practice.fromQ + ":" + j.chairs.ALTO_LEAD.practice.toQ] : null;
  const alto = m2 && (m2.AltoSax || Object.values(m2)[0]);
  if (alto && alto.segs && alto.segs[0]) console.log("altoPickMapFirst", JSON.stringify(alto.segs[0]));
  const sm = j.maps["slot:1"] && (j.maps["slot:1"].AltoSax || Object.values(j.maps["slot:1"])[0]);
  if (sm && sm.segs) console.log("altoSlot1segs", sm.segs.length, sm.segs.map((s) => s.chord + ":" + s.deg.join("/") + ":" + s.names.join("/")).slice(0, 3).join(" | "));
}
