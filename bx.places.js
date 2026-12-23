// bx.places.js  -  the window PLACES: make a place, try it, save it. The places are kept in places.json, next to the patch.
// Every control of the window sends its name and value here. Messages go out through [forward], to [r name].
// A place: ir (impulse response), amb (ambient sound), amount (how much room, %), amblevel (dB). Files that you load are copied to this folder.
// Older places can also have a calculated room (width, length, height, echo ...); it stays as it is until you load an impulse response.
inlets = 1; outlets = 1;
const me = this, NEW = { exclevel: 0, tune: 0, width: 4, length: 5, height: 3, echo: 0.2, tone: 0, distance: 1.5, amount: 55, room: "none", ir: "", amb: "", ambfrom: 0, ambto: 0, amblevel: -18, ambroom: 20, ambhigh: 12000 };
const LARGEST = 300e6, IR = "impulse responses/", AMB = "ambient sounds/", KINDS = { take: "trytake", ambient: "tryambient", live: "trylive" };
let places = {}, name = "", s = Object.assign({}, NEW), kind = "", began = 0, mix = [1, 1], fresh = 0, copying = null;
const first = new Task(wake, this), copy_ = new Task(copyOn, this), again_ = new Task(playSource, this), over = new Task(() => { send("bx.try.file", 0); send("bx.try.mic", 0, 20); send("bx.try.room", "clear"); }, this);

function here() { const f = me.patcher.filepath; return f ? f.substring(0, f.lastIndexOf("/") + 1) : ""; }
function send(to, ...a) { outlet(0, "send", to); outlet(0, ...a); }
function show(n, ...v) { const c = me.patcher.getnamed(n); if (c) c.message("set", ...v); }
function say(t) { show("status", t); }
function nameOf(p) { return p ? p.substring(p.lastIndexOf("/") + 1).replace(/\.[^.]*$/, "") : ""; }
function dB(v) { return v <= -69 ? 0 : Math.pow(10, v / 20); }
function read(p) { let t = ""; try { const f = new File(p, "read"); if (!f.isopen) return null; while (f.position < f.eof) t += f.readstring(8000); f.close(); return JSON.parse(t); } catch (e) { return null; } }
function write(n, o) { const f = new File(here() + n, "write", "TEXT"); if (!f.isopen) { say("\"" + n + "\" could not be written."); return 0; } const t = JSON.stringify(o, null, 1); f.eof = 0; for (let i = 0; i < t.length; i += 4000) f.writestring(t.slice(i, i + 4000)); f.close(); return 1; }
function sizeOf(p) { const f = new File(p, "read"), n = f.isopen ? f.eof : -1; f.close(); return n; }
function full(p) { return p && p.startsWith("./") ? here() + p.slice(2) : p; }

// ---- the window ----------------------------------------------------------------------------------------------------------------------------------------
function menu() { const c = me.patcher.getnamed("places"); if (!c) return; c.message("clear"); ["a new place"].concat(Object.keys(places)).forEach(n => c.message("append", n)); c.message("set", Object.keys(places).indexOf(name) + 1); }
function display() {
    show("irname", s.ir ? nameOf(s.ir) : s.room === "none" ? "none: no room" : "a calculated room, echo " + (+s.echo).toFixed(1) + " s"); show("ambname", s.amb ? nameOf(s.amb) : "none"); show("amount", s.amount); show("amblevel", s.amblevel);
}
function pick(n) { name = places[n] ? n : ""; s = Object.assign({}, NEW, name ? places[name] : {}); if (name && !places[name].room) delete s.room; show("placename", name); display(); say(name ? "" : "Load an impulse response, an ambient sound, or both."); changed(); }

// ---- files: copied to this folder, a little at a time, so that the sound does not stop --------------------------------------------------------------------
function take(path, what) {
    const size = sizeOf(path); if (size < 0) { say("This file could not be opened."); return; } if (copying) { say("Wait a moment: \"" + nameOf(copying.path) + "\" is still being copied."); return; }
    const dir = what === "ir" ? IR : AMB, plain = path.replace(/^[^\/]*:/, ""), home = here().replace(/^[^\/]*:/, "") + dir; if (plain.startsWith(home)) { use(what, "./" + dir + plain.slice(home.length)); return; }
    if (size > LARGEST) { use(what, path); say("This file is very large. It is not copied; leave it where it is."); return; }
    const file = path.substring(path.lastIndexOf("/") + 1), dot = file.lastIndexOf(".") < 0 ? file.length : file.lastIndexOf("."); let to = file; for (let i = 2; sizeOf(here() + dir + to) >= 0; i++) { if (sizeOf(here() + dir + to) === size && same(path, here() + dir + to, size)) { use(what, "./" + dir + to); return; } to = file.slice(0, dot) + " " + i + file.slice(dot); }
    const a = new File(path, "read"), b = new File(here() + dir + to, "write"); if (!b.isopen) { a.close(); use(what, path); say("The file could not be copied to this folder. Leave it where it is."); return; }
    copying = { a: a, b: b, path: path, size: size, what: what, to: "./" + dir + to }; copy_.schedule(1);
}
function same(p, q, size) { const a = new File(p, "read"), b = new File(q, "read"); let ok = 1; for (let i = 0; i < 12 && ok; i++) { a.position = b.position = Math.floor(size * i / 12); const x = a.readbytes(512), y = b.readbytes(512); ok = x && y && x.length === y.length && x.every((v, j) => v === y[j]) ? 1 : 0; } a.close(); b.close(); return ok; }
function copyOn() {
    const c = copying; if (!c) return; const t = Date.now(); while (c.a.position < c.size && Date.now() - t < 12) { const x = c.a.readbytes(Math.min(4096, c.size - c.a.position)); if (!x || !x.length) break; c.b.writebytes(x); }
    const at = c.a.position; if (at < c.size && at !== c.last) { c.last = at; say("Copying the file to this folder ... " + Math.floor(100 * at / c.size) + " %"); copy_.schedule(4); return; }
    c.a.close(); c.b.close(); copying = null; const ok = sizeOf(full(c.to)) === c.size; use(c.what, ok ? c.to : c.path); say(ok ? "Copied to this folder: " + nameOf(c.to) : "The file could not be copied. Leave it where it is.");
}
function use(what, path) { if (what === "ir") { s.ir = path; delete s.room; } else { s.amb = path; s.ambfrom = 0; s.ambto = 0; } say("Loaded: " + nameOf(path)); display(); changed(); }

// ---- keep it ----------------------------------------------------------------------------------------------------------------------------------------------
function keep(n) {
    n = String(n === undefined ? "" : n).trim(); if (!n) { say("Type a name for the place first."); return; } if (n === "a new place" || n === "no place") { say("Please choose another name."); return; } if (copying) { say("Wait a moment: the file is still being copied."); return; }
    if (!s.ir && !s.amb && s.room === "none") { say("Load an impulse response or an ambient sound first."); return; } const old = places[n], before = places; places = Object.assign({}, places, { [n]: Object.assign({}, s) }); if (!write("places.json", places)) { places = before; return; }
    name = n; menu(); show("placename", name); send("bx.set", "newplaces", n); say((old ? "Changed: " : "Saved: ") + n + ". It is in the list of places.");
}
function throwOut() { if (!name) { say("Choose a place first."); return; } if (!write("places before the last delete.json", places)) return; const n = name; delete places[n]; write("places.json", places); pick(""); menu(); send("bx.set", "newplaces", n); say("Deleted: " + n + ". The old list is in \"places before the last delete.json\"."); }

// ---- try it: the brain says what sounds, and only when nothing is being taught or played -----------------------------------------------------------------------
function lamps() { Object.keys(KINDS).forEach(k => show(KINDS[k], k === kind ? 1 : 0)); }
function wanted(k, on) { if (!on) { stop(); return; } if (k === "ambient" && !s.amb) { say("This place has no ambient sound."); lamps(); return; } send("bx.set", "wanttry", k); }
function start(k, path, from, secs, mono, words) {
    const running = kind; again_.cancel(); over.cancel(); kind = k; src = { path: path, from: from, secs: secs }; began = 0; lamps(); send("bx.try.mic", k === "live" ? 1 : 0, 100); send("bx.try.file", 0); send("bx.try.mono", mono ? 1 : 0); send("bx.try.env", 1, 200); if (running) gains(50); else changed();
    if (k === "take") { send("bx.try.file", "open", path); again_.schedule(300); } say(words);
}
let src = null;
function playSource() { if (kind !== "take" || !src) return; began = Date.now(); if (src.secs) send("bx.try.file", "seek", src.from * 1000, (src.from + src.secs) * 1000); else send("bx.try.file", 1); }
function stop() { again_.cancel(); if (kind) { kind = ""; send("bx.try.env", 0, 300); over.schedule(400); say(""); } lamps(); }
function gains(ms) { const a = (s.room === "none" ? 0 : s.amount) / 100 * Math.PI / 2, b = (s.room === "none" ? 0 : s.ambroom) / 100 * Math.PI / 2, g = dB(s.exclevel || 0) * mix[0], h = fresh && s.amb ? dB(s.amblevel) * mix[1] : 0; send("bx.try.dry", kind === "ambient" ? 0 : Math.cos(a) * g, ms); send("bx.try.wet", kind === "ambient" ? 0 : Math.sin(a) * g, ms); send("bx.try.ambdry", Math.cos(b) * h, ms); send("bx.try.ambwet", Math.sin(b) * h, ms); }
function changed() { if (!kind) return; if (kind === "ambient" && !s.amb) { stop(); say("This place has no ambient sound."); return; } fresh = 0; gains(60); send("bx.layers", "place", "try", JSON.stringify(Object.assign({}, s, { ir: full(s.ir), amb: full(s.amb), amblevel: 0, ambroom: 0 }))); }      // the levels stay free, so that the sliders work at once
function prepared() { if (!kind) return; fresh = 1; send("bx.try.room", "set", 1, "bx.htry", 1); send("bx.try.room", "set", 2, "bx.htry", 2); if (s.amb) { send("bx.try.play", "set", "bx.ptry"); send("bx.try.play", 0); } gains(300); }

function wake() { places = read(here() + "places.json") || {}; menu(); pick(""); lamps(); }
function loadbang() { first.schedule(400); }
function anything(...a) {
    const w = messagename, v = a[0];
    if (w === "places") pick(v ? Object.keys(places)[v - 1] : ""); else if (w === "amount" || w === "amblevel") { s[w] = v; if (kind) gains(40); }
    else if (w === "irload") take(String(v), "ir"); else if (w === "irnone") { s.ir = ""; s.room = "none"; display(); changed(); }
    else if (w === "ambload") take(String(v), "amb"); else if (w === "ambnone") { s.amb = ""; display(); changed(); }
    else if (w === "savename") keep(v); else if (w === "erase") throwOut();
    else if (w === "trytake") wanted("take", v); else if (w === "tryambient") wanted("ambient", v); else if (w === "trylive") wanted("live", v);
    else if (w === "trythis") start(...a); else if (w === "trynot") { lamps(); say(String(v)); } else if (w === "tryoff") stop();
    else if (w === "ended") { if (kind === "take" && began && Date.now() - began > 800) again_.schedule(1200); }
    else if (w === "prepared_") prepared(); else if (w === "unusable") { say("This cannot be used: " + v); } else if (w === "levels") { mix = [a[0], a[1]]; if (kind) gains(40); }
}
function notifydeleted() { if (copying) { copying.a.close(); copying.b.close(); } [first, copy_, again_, over].forEach(t => t.cancel()); }
