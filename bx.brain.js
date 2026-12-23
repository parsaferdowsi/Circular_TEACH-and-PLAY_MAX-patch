// bx.brain.js  -  the brain of teach_and_play: boxes, teaching, playing, screen. Which box you play is decided in bx.mind.js.
// Every control sends its name and value here. Messages go out through [forward], to [r name].
inlets = 1; outlets = 1;
const MOST = 50, BOXES = 12, ROOMS = 16, me = this, mind = require("bx.mind.js"), ear = require("bx.listen.js"), sl = require("bx.slices.js"), tones = require("bx.tones.js"), dyads = require("bx.dyads.js");
const START = { boxes: 8, input: 0, pedal1: 64, pedal2: 67, threshold: -45, alike: 95.5, stays: 4, fades: 2.5, reclevel: 0, placelevel: 0, praclevel: 0, dronelevel: 0, dronetones: 2, dronemost: 16, droneenter: 9, droneend: 60, loop: 0, knowbox: 1, mapx: 0, mapy: 1,
    slicelevel: 0, gap: 14, wait: 0.3, goon: 12, whole: 0, relloud: 1, relpitch: 1, relbright: 0, relspeed: 1,                                        // the slices: 0 free, 1 the same, 2 the reverse
    insrc: 1, indir: 1, inlo: 0.005, inhi: 0.2, lensrc: 4, lendir: 1, lenlo: 0.2, lenhi: 1.5, outsrc: 1, outdir: 0, outlo: 0.1, outhi: 0.8 };          // their envelope: what it follows, 0 the same 1 the reverse, from, to (seconds)
const set = Object.assign({}, START), m = mind.make(set, happens), slot = Array.from({ length: BOXES + 1 }, () => ({ place: "" }));
let sounds = [], cur = 1, song = "", drawn = "", length = 0, phrases = [], mode = "", audio = 0, loudNow = -120, from = 0, till = 0, began = 0, turnR = 0, turnP = 0, turn = 0, words = "", ready = 0, places = {}, roomKeys = [], rec = null, pause = 0;
let now = { p: -1, v: 0, r: -1, s: null };          // what sounds: room and voice of the place, voice of the recording, and the sound itself
const first = new Task(wake, this), leave = new Task(() => { env("p", now.v, 0, 3000); now.p = -1; }, this), show_ = new Task(screen, this), keep_ = new Task(keep, this), go = new Task(practise, this), closed = new Task(takeDone, this);

function here() { const f = me.patcher.filepath; return f ? f.substring(0, f.lastIndexOf("/") + 1) : ""; }
function nameOf(p) { return p ? p.substring(p.lastIndexOf("/") + 1).replace(/\.[^.]*$/, "") : ""; }
function dB(v) { return v <= -69 ? 0 : Math.pow(10, v / 20); }
function clock() { return Date.now() / 1000; }
function send(to, ...a) { outlet(0, "send", to); outlet(0, ...a); }
function show(n, ...v) { const c = me.patcher.getnamed(n); if (c) c.message("set", ...v); }
function say(t) { show("status", t); }
function big(t) { if (t !== words) { words = t; show("state", t); } }
function read(p) { let t = ""; try { const f = new File(p, "read"); if (!f.isopen) return null; while (f.position < f.eof) t += f.readstring(8000); f.close(); return JSON.parse(t); } catch (e) { return null; } }
function exists(p) { const f = new File(p, "read"), ok = f.isopen; f.close(); return ok; }
function later() { keep_.cancel(); keep_.schedule(800); }
function keep() { const f = new File(here() + "teach and play settings.json", "write", "TEXT"); if (!f.isopen) return; const t = JSON.stringify(Object.assign({ song: song, places: slot.map(b => b.place), areas: areas, sounds: sounds.map(s => ({ box: s.box, kind: s.kind, path: s.path })) }, set), null, 1); f.eof = 0; for (let i = 0; i < t.length; i += 4000) f.writestring(t.slice(i, i + 4000)); f.close(); }

// ---- places: made in the window PLACES (bx.places.js), one for every box if you like ---------------------------------------------------------------------------------
function full(p, base) { return p && p.startsWith("./") ? (base !== here() && exists(base + p.slice(2)) ? base : here()) + p.slice(2) : p || ""; }
function readPlaces() { places = read(here() + "places.json") || {}; const c = me.patcher.getnamed("place"); if (!c) return; c.message("clear"); c.message("append", "no place"); Object.keys(places).forEach(n => c.message("append", n)); }
function roomFor(settings, base) {                                                                    // the number of the room buffers for these settings
    const s = Object.assign({}, settings, settings.room === "none" ? { amount: 0, ambroom: 0 } : {}, { ir: full(settings.ir, base), amb: full(settings.amb, base) }), k = JSON.stringify(s); let i = roomKeys.indexOf(k); if (i > 0) return i;
    for (i = 1; i <= ROOMS; i++) if (!roomKeys[i] || !sounds.some(o => o.p === i)) break; if (i > ROOMS) return 0; roomKeys[i] = k; send("bx.layers", "place", i, k); return i;
}
// ---- sounds: takes from the stage, and recordings that you load ------------------------------------------------------------------------------------
function add(b, kind, path, long) {
    if (sounds.length >= MOST) { say("There is room for " + MOST + " takes and recordings. Clear some first."); return null; }
    let k = 1; while (sounds.some(s => s.k === k)) k++; const s = { k: k, box: b, kind: kind, path: path, name: nameOf(path), shots: null, ready: 0, p: 0, cuts: [], last: 0, long: long || 0 };
    const d = kind === "file" ? read(path.replace(/\.[^.]*$/, "") + ".json") : null;                    // a sound with such a text file beside it brings its own place and the phrases that are the same
    if (d && d.fingerprint && d.settings && d.source) { s.base = path.substring(0, path.lastIndexOf("/") + 1) + "../"; s.data = d; s.name = d.place || s.name; s.shots = [].concat(d.fingerprint); }
    sounds.push(s); prepare(s); told(); return s;
}
function prepare(s) {
    s.ready = 0; const d = s.data, place = d ? d.settings : s.kind === "take" && places[slot[s.box].place]; s.p = place ? roomFor(place, d ? s.base : here()) : 0;
    if (d) { const src = full(d.source, s.base), mine = sounds.filter(o => o !== s && o.box === s.box && o.parts).reduce((a, o) => a.concat(o.parts), []); s.parts = [[d.from, d.to]].concat((d.sameAs || []).map(o => [o.from, o.to])).filter(q => !mine.some(o => o[2] === src && Math.abs(o[0] - q[0]) < 1.5)).map(q => [q[0], q[1], src]); send("bx.layers", "sound", s.k, JSON.stringify({ path: src, from: d.from, to: d.to, p: s.p, shots: 1, parts: s.parts })); }
    else send("bx.layers", "sound", s.k, JSON.stringify({ path: s.path, p: s.p, long: s.long, least: set.threshold - 6, uncut: s.cuts.length ? 0 : 1 }));
}
function remove(s) { if (heard === s) hush_(); send("bx.layers", "drop", s.k); send("bx.layers", "free", s.k); sounds = sounds.filter(o => o !== s); if (now.s === s) now.s = null; if (!sounds.length) send("bx.layers", "clear"), roomKeys = []; told(); }
function told() { learn(); cutsOf(); table(); later(); }
function learn() {                                                                                 // every box is known by its takes; without takes, by its recordings
    const l = []; for (let b = 1; b <= set.boxes; b++) { const t = sounds.filter(s => s.box === b && s.shots), k = t.filter(s => s.kind === "take"); (k.length ? k : t).forEach(s => l.push({ box: b, shots: s.shots })); } m.takes(l); return l.length;
}
function choose(b) { const l = sounds.filter(s => s.box === b && s.ready > 0).sort((a, c) => a.last - c.last); if (l.length) l[0].last = ++turn; return l[0] || null; }          // the one that has waited longest
function find(k) { return sounds.find(s => s.k === k); }
function doing() { const n = sounds.filter(s => !s.ready).length, bad = sounds.find(s => s.ready < 0); return n ? "Preparing: " + n + " to go. You can go on." : bad ? "Ready, but not \"" + bad.name + "\": " + bad.why : sounds.length ? "Ready. " + sounds.length + (sounds.length === 1 ? " sound." : " sounds.") : "Nothing is taught yet. Press TEACH, or load a recording for a box."; }
function table() {
    const l = []; for (let b = 1; b <= set.boxes; b++) { const t = sounds.filter(s => s.box === b); l.push({ takes: t.filter(s => s.kind === "take").map(s => s.ready).join(" "), files: t.filter(s => s.kind === "file").map(s => s.name + (s.ready < 0 ? " (cannot be used)" : "")).join(", "), place: slot[b].place }); }
    new Dict("bx.table").parse(JSON.stringify({ boxes: l })); send("bx.slots", "boxes"); send("bx.slots", "current", cur, rec ? 1 : 0); show("boxname", "BOX " + cur); takeList(); const c = me.patcher.getnamed("place"), i = Object.keys(places).indexOf(slot[cur].place); if (c) c.message("set", i + 1); show("record", rec ? 1 : 0);
}

// ---- teaching --------------------------------------------------------------------------------------------------------------------------------------
function two(n) { return (n < 10 ? "0" : "") + n; }
function lesson(t) { big(t || (rec ? "BOX " + cur + "   recording" : "BOX " + cur + "   " + takesOf(cur).length + (takesOf(cur).length === 1 ? " take" : " takes"))); }
function takesOf(b) { return sounds.filter(s => s.box === b && s.kind === "take"); }
function teachNow() { if (rec) return; stopAll(); mode = "teach"; show("teach", 1); enter(0); opened(); lesson(); }
function recordNow(v) {
    if (v && !rec && sounds.length + waiting_.length >= MOST) { noRoom(); return; }
    if (v && !rec) { hush_(); if (mode !== "teach") teachNow(); if (closed.running) { closed.cancel(); takeDone(); } const d = new Date(); rec = { box: cur, path: here() + "takes/" + d.getFullYear() + "-" + two(d.getMonth() + 1) + "-" + two(d.getDate()) + " " + two(d.getHours()) + "." + two(d.getMinutes()) + "." + two(d.getSeconds()) + " box " + cur + ".wav", t: clock() }; send("bx.record", "samptype", "int24"); send("bx.record", "open", rec.path, "wave"); send("bx.record", 1); lesson(); table(); }
    else if (!v && rec) { send("bx.record", 0); const r = rec; rec = null; r.long = clock() - r.t; if (r.long > 1.5) { waiting_.push(r); closed.cancel(); closed.schedule(400); } else say("That take was too short. It is not used."); lesson(); table(); }
}
let waiting_ = [];
function noRoom() { say("There is room for " + MOST + " takes and recordings. Delete some first: this was not recorded."); big("NO ROOM   " + MOST + " takes"); show("record", 0); }

// ---- the list of takes: hear one, delete one -------------------------------------------------------------------------------------------------------
let heard = null, bin = [], nodeUp = 0;
const quiet_ = new Task(() => send("bx.hear.play", "stop"), this), look3_ = new Task(lookInFolder, this), noNode = new Task(() => { say("Not deleted: \"" + bin.join("\", \"") + "\". Please delete it in the folder \"takes\"."); bin = []; stopNode(); }, this), nodeOff = new Task(() => { if (!bin.length) stopNode(); }, this);
function stopNode() { nodeUp = 0; send("bx.node", "script", "stop"); }
function lengthOf(s) { if (s.ready <= 0) return 0; const b = new Buffer("bx.r" + s.k); return Math.max(1, Math.round(b.length() / 1000)); }
function whenOf(s) { const t = s.name.match(/^(\d+)-(\d+)-(\d+) (\d+\.\d+)\.(\d+) box/), d = new Date(); if (s.kind !== "take" || !t) return s.name; return +t[1] === d.getFullYear() && +t[2] === d.getMonth() + 1 && +t[3] === d.getDate() ? t[4] + "." + t[5] : t[3] + "/" + t[2] + "  " + t[4]; }          // today: the time; before: day / month, time
function takeList() { const l = sounds.filter(s => s.box === cur); l.sort((a, c) => (a.kind === "file") - (c.kind === "file")); new Dict("bx.list").parse(JSON.stringify({ takes: l.map(s => ({ k: s.k, name: whenOf(s), long: lengthOf(s), ready: s.ready, file: s.kind === "file" ? 1 : 0 })) })); send("bx.list", "takes"); show("listname", "TAKES OF BOX " + cur); }
function hush_() { if (!heard) return; heard = null; send("bx.hear.env", 0, 60); quiet_.schedule(80); send("bx.list", "hearing", 0); }
function hearTake(s) {                                                                              // as it sounds in the piece: in its place, at the level of the takes
    if (!s) return; if (heard === s) { hush_(); return; } if (rec || mode === "play") { say("Press STOP first."); return; } if (s.ready <= 0) { say(s.ready ? "This one cannot be used: " + s.why : "It is still being prepared."); return; }
    if (!audio) send("bx.audio", 1); send("bx.places", "tryoff"); quiet_.cancel(); heard = null; send("bx.hear.play", "stop"); send("bx.hear.play", "set", "bx.r" + s.k); send("bx.hear.env", 1, 10); send("bx.hear.play", "start", 0); heard = s; heardAt = Date.now(); send("bx.list", "hearing", s.k);
}
let heardAt = 0;
function heardOut() { if (heard && Date.now() - heardAt > 300) { heard = null; send("bx.list", "hearing", 0); } }
function mine(s) { const t = here() + "takes/"; return s.kind === "take" && s.path.startsWith(t) && s.path.indexOf("/", t.length) < 0 ? s.path.slice(t.length) : ""; }          // its name in the folder "takes" of this patch
function eraseTake(s) {                                                                              // a take: its file too, for good. A recording that you loaded: only taken out
    if (!s) return; const f = mine(s); remove(s); if (mode === "teach") lesson(); if (!f) { say("\"" + s.name + "\" is taken out. Its file stays where it is."); return; }
    bin.push(f); nodeOff.cancel(); noNode.cancel(); noNode.schedule(15000); if (nodeUp) send("bx.node", "deletefile", f); else if (bin.length === 1) send("bx.node", "script", "start"); say("Deleting ...");
}
function erased(f, why) { if (!bin.includes(f)) return; bin = bin.filter(o => o !== f); if (!bin.length) { noNode.cancel(); nodeOff.schedule(3000); } say(why ? "\"" + f + "\" could not be deleted (" + why + "). It is not used any more." : "Deleted: " + f); }
function lookInFolder() {                                                                            // a take whose file you deleted in the Finder leaves its box
    look3_.schedule(2000); if (!ready || rec || mode === "play") return; const l = sounds.filter(s => mine(s) && s.ready && !exists(s.path)); if (!l.length) return; const d = new Folder(here() + "takes"), there = d.pathname; d.close(); if (!there) return;
    l.forEach(remove); if (mode === "teach") lesson(); say(l.length + (l.length === 1 ? " take is" : " takes are") + " no longer in the folder \"takes\", and left the boxes.");
}
function takeDone() { const l = waiting_; waiting_ = []; l.forEach(r => add(r.box, "take", r.path, r.long + 1)); if (mode === "teach") lesson(); if (l.length) say(doing()); }
function throwAway() {                                                                             // the last take. The file stays in the folder "takes"
    if (rec) { send("bx.record", 0); rec = null; } if (waiting_.length) { waiting_.pop(); say("The last take is not used."); } else { const t = sounds.filter(s => s.kind === "take").pop(); if (t) { remove(t); say("The last take of box " + t.box + " is not used."); } else say("There is no take."); } if (mode === "teach") lesson(); table();
}
function turnTo(b) { if (rec) recordNow(0); hush_(); cur = Math.max(1, Math.min(set.boxes, b)); table(); if (mode === "teach") lesson(); }
function nextBox() { if (rec) recordNow(0); if (mode === "teach" && cur >= set.boxes) { turnTo(1); playNow(); } else turnTo(cur >= set.boxes ? 1 : cur + 1); }

// ---- pedals and keys ----------------------------------------------------------------------------------------------------------------------------------
let down = {}, pressed = -9;
function press(k) {                                                                                // 1 record, or silence the electronics     2 next box; while playing: the drone, then the fragments, then both leave
    if (k === 2) { if (mode === "teach") nextBox(); else if (mode === "play") { if (!droning) droneOn(); else if (!section) enter(1); else { enter(0); droneLeaves(); } } else teachNow(); return; }
    if (mode === "teach") { const t = clock(), twice = t - pressed < 0.6; pressed = twice ? -9 : t; if (!twice) recordNow(!rec); else if (rec || waiting_.length) throwAway(); else say("That take is not used."); }
    else if (mode === "play") { pause = pause ? 0 : 1; send("bx.sound", "quiet", pause); send("bx.dronegate", pause ? 0 : 1, 3000); if (pause) { silent(1500); big("the electronics are silent"); } else big("listening"); } else teachNow();
}
function pedalMoved(v, n) { const k = n === set.pedal1 ? 1 : n === set.pedal2 ? 2 : 0; show("lastpedal", "last pedal: " + n); if (!k) return; if (v > 63) { if (!down[k]) { down[k] = 1; press(k); } } else down[k] = 0; }
function keyMoved(c, on) { const k = c === 114 || c === 82 ? 1 : c === 110 || c === 78 ? 2 : 0; if (!k) return; if (!on) { down["k" + k] = 0; return; } if (!down["k" + k]) { down["k" + k] = 1; press(k); } }

// ---- playing ---------------------------------------------------------------------------------------------------------------------------------------------
function env(kind, v, to, ms) { if (kind === "r") { boxEnv(v, to, ms); return; } send("bx." + kind + v + ".env", to, Math.max(20, ms)); }
function room(s) { const p = s ? s.p : 0; if (!p) { send("bx.dry", 1, 200); send("bx.wet", 0, 200); return; } const o = JSON.parse(roomKeys[p]), a = o.amount / 100 * Math.PI / 2, g = dB(o.exclevel || 0); send("bx.room", "set", 1, "bx.h" + p, 1); send("bx.room", "set", 2, "bx.h" + p, 2); send("bx.dry", Math.cos(a) * g, 200); send("bx.wet", Math.sin(a) * g, 200); }
function opens(b) {
    const s = choose(b); now.s = s; if (!s) return; room(s); if (s.p && s.p === now.p) { leave.cancel(); until = 0; return; } leave.cancel(); until = 0; if (now.p >= 0) { env("p", now.v, 0, 2500); now.p = -1; }
    const n = s.p ? new Buffer("bx.p" + s.p).length() : 0; if (n < 100) return; now.v = turnP = 1 - turnP; now.p = s.p; send("bx.p" + now.v + ".play", "set", "bx.p" + s.p); send("bx.p" + now.v + ".play", Math.random() * n * 0.8); env("p", now.v, 1, 2500);
}
function happens(what, b, secs) {
    if (what === "phrase") { deaf = 0; heardFrom = clock() - 0.4; half = 0; sure = 0; past = []; now.s = null; hush(300); big("you are playing"); }
    else if (what === "maybe") { if (now.s && now.s.box !== b && now.r >= 0) return; opens(b); big("box " + b + " ?"); }
    else if (what === "sure") {
        if (!now.s || now.s.box !== b) opens(b); sure = b; const s = now.s; big("BOX " + b + (s ? "" : ": nothing is ready to sound") + (section && !set.whole ? "    slices in your silences" : s ? "    " + (s.kind === "take" ? "a take from the stage" : s.name) : "")); if (!s || section && !set.whole) return;
        playBox(s);
    } else if (what === "lost") { stopRecorded(2); closePlace(0); forget(); big("another box"); }
    else if (what === "end") { gather(1); stopRecorded(set.fades); closePlace(set.stays); if (!line.length && !waiting) big(mode === "play" ? "listening" : ""); }
}
function stopRecorded(secs) { if (now.r >= 0) env("r", now.r, 0, secs * 1000); now.r = -1; }
function closePlace(secs) { leave.cancel(); until = clock() + secs; if (now.p >= 0) leave.schedule(Math.max(1, secs ? Math.max(secs, ends - clock() + 0.5) * 1000 : 1)); }
function silent(ms) { heardFrom = 0; m.stop(); forget(); talk = 0; floor = 0; until = 0; leave.cancel(); [0, 1].forEach(v => { env("p", v, 0, ms); env("r", v, 0, ms); }); now = { p: -1, v: now.v, r: -1, s: null }; }
function stopAll() { hush_(); send("bx.places", "tryoff"); if (rec) recordNow(0); mode = ""; send("bx.sound", "nowplaying", 0); pause = 0; go.cancel(); silent(400); droneOff(2); send("bx.practice", 0); send("bx.gate", 0, 0); show("teach", 0); show("play", 0); big(""); began = 0; send("bx.strip", "head", -1); }
function practise() { began = Date.now(); if (till) send("bx.practice", "seek", from * 1000, till * 1000); else send("bx.practice", "seek", from * 1000); }          // till: the end of the highlighted part, 0: no part is highlighted
function again() { began = 0; heardFrom = 0; m.stop(); go.cancel(); go.schedule(20); }          // LOOP: once more; what was heard before does not count for the new round
function opened() {                                                                                // your sound comes in: the microphone, or a file that plays instead of you
    if (!audio) send("bx.audio", 1); if (!set.input) { send("bx.gate", 1, 0); return; } if (!song) { say("Open a file first, or choose the microphone."); return; } send("bx.gate", 0, 1); send("bx.practice", "open", song); go.schedule(audio ? 250 : 900);
}
function playNow() {
    if (rec) recordNow(0); if (closed.running) { closed.cancel(); takeDone(); } if (!learn() && !sounds.length && set.knowbox) { say("Nothing is taught yet. Press TEACH, or load a recording for a box."); show("play", 0); return; }
    if (mode === "teach") { mode = "play"; send("bx.sound", "nowplaying", 1); show("teach", 0); show("play", 1); big("listening"); return; }          // on the stage: straight on
    stopAll(); mode = "play"; send("bx.sound", "nowplaying", 1); show("play", 1); opened(); big("listening");
}
function loud(v) { loudNow = 20 * Math.log10(v + 1e-9); if (mode === "play" && !pause) { m.loud(clock(), loudNow); silence(loudNow); if (droning && !half && heardFrom && m.state().on && clock() - heardFrom > 6) { half = 1; gather(0); } } }
let deaf = 0;                                                                                       // BOXES was switched while you played: the next phrase is the first one that counts
function boxesOn() {                                                                               // off: nothing is compared, no take and no place sounds
    deaf = m.state().on ? 1 : 0; hush(400); sure = 0; past = []; used = []; if (!set.knowbox) { stopRecorded(set.fades); closePlace(0); now.s = null; room(null); } if (mode === "play" && !pause) big(m.state().on ? "you are playing" : "listening");
}
function listen(p) { at_ = p; atTime = clock(); count(p);                                                                               // p: where the recording of your sound is now, 0 ... 1
    if (!set.knowbox || deaf || mode !== "play" || pause || !m.state().on) return; const b = new Buffer("bx.ear"), n = b.framecount(), sr = n / b.length() * 1000, k = Math.max(1, Math.round(sr / 12000)), len = 4096 * k; if (n < len * 2) return;
    let a = Math.floor(p * n) - len - 64; if (a < 0) a += n; const x = new Float32Array(len); for (let i = 0; i < len;) { const at = (a + i) % n, c = Math.min(4096, len - i, n - at); let d = b.peek(1, at, c); if (typeof d === "number") d = [d]; x.set(d, i); i += c; }
    const y = new Float32Array(4096); for (let i = 0; i < 4096; i++) { let v = 0; for (let j = 0; j < k; j++) v += x[i * k + j]; y[i] = v / k; } m.hear(clock(), y, sr / k);
}
function screen() {                                                                                // the picture, seven times a second
    const s = m.state(), know = set.knowbox && !deaf, l = []; for (let b = 1; b <= set.boxes; b++) { const c = know && s.on && s.since > 0.7 ? s.costs[b] : null; l.push(c ? Math.max(0, Math.round(1000 - c.best * 1000)) / 10 : 0, c ? Math.round(c.at * 100) : 0); } send("bx.slots", "now", know ? s.open : -1, know ? s.sound : -1, ...l);
    follow(); show("loudness", mode ? Math.round(loudNow) + " dB" + (rec ? "    " + Math.floor(clock() - rec.t) + " s" : "") : ""); if (mode && set.input && began) send("bx.strip", "head", from + (Date.now() - began) / 1000); if (ready) show_.schedule(140);
}

// ---- the recordings of a box: one, or several takes drawn over each other ------------------------------------------------------------------------------
const fx = { boxes: { stretch: 1, speed: 1, pitch: 0, any: 0 }, fragments: { stretch: 1, speed: 1, pitch: 0, any: 0 }, drone: { stretch: 1, speed: 1, pitch: 0, any: 0 }, bars: [], clicks: 0, layers: 1, apart: 80, detune: 12, differ: 62 }, LAYERS = 4, SIDE = [0, 1, -1, 0.5];
const late_ = [1, 2, 3].map(i => new Task(() => begin(i), this)); let over = [], runs = null;
function voiceOf(g, i) { return g * LAYERS + i + 1; }
function boxSend(v, ...a) { send("bx.boxes", "target", v); send("bx.boxes", ...a); }
function boxEnv(g, to, ms) { if (to === 0 && g === turnR) { late_.forEach(t => t.cancel()); } for (let i = 0; i < LAYERS; i++) boxSend(voiceOf(g, i), "env", to, Math.max(20, ms)); }
function turnedBy(i) { const f = fx.boxes, c = Math.pow(2, SIDE[i] * fx.detune / 1200); return f.any ? [f.speed / f.stretch, f.speed * Math.pow(2, f.pitch / 12) * c] : [f.speed * c, 1]; }
function tuned(g, i) { const r = turnedBy(i), v = voiceOf(g, i); boxSend(v, "stretch", fx.boxes.any); boxSend(v, "pitch", r[1]); boxSend(v, "rate", r[0]); }
function begin(i) { const s = over[i]; if (!s || now.r < 0) return; const v = voiceOf(now.r, i); boxSend(v, "buf", "bx.r" + s.k); tuned(now.r, i); boxSend(v, "env", 0, 0, 1 / Math.sqrt(over.length), 1500); boxSend(v, "go"); }
function playBox(s) {
    late_.forEach(t => t.cancel()); turnR = 1 - turnR; now.r = turnR; const others = sounds.filter(o => o.box === s.box && o !== s && o.ready > 0).sort((a, c) => a.last - c.last); over = [s]; for (let i = 1; i < Math.min(LAYERS, Math.round(fx.layers)); i++) over.push(others.length ? others[(i - 1) % others.length] : s);
    begin(0); for (let i = 1; i < over.length; i++) late_[i - 1].schedule(Math.max(1, fx.apart * i * (0.6 + Math.random() * 0.8))); runs = { s: s, at: 0, t: clock(), k: -1 };
}
function follow() {                                                                                // which partials does the recording have now?
    if (!runs || now.r < 0) return; const t = clock(), f = fx.boxes; runs.at += (t - runs.t) * f.speed / (f.any ? f.stretch : 1); runs.t = t; const l = runs.s.dyads || []; let k = -1; while (k + 1 < l.length && l[k + 1][0] <= runs.at) k++; const r = turnedBy(0), p = r[1] * (f.any ? 1 : r[0]); if (k < 0 || k === runs.k && Math.abs(p / runs.p - 1) < 0.01) return; runs.k = k; runs.p = p; send("bx.sound", "parts", "boxes", ...l[k].slice(1).map(v => v * p));
}
// ---- every dyad that you play is one step of the sounds ------------------------------------------------------------------------------------------------
const dyad_ = dyads.make(newDyad), look_ = new Task(partsNow, this), look2_ = new Task(partsNow, this); let readTo = -1;
function newDyad() { send("bx.sound", "dyad"); look_.cancel(); look2_.cancel(); look_.schedule(250); look2_.schedule(1100); }
function piece(end, len, k) {                                                                      // the last len samples of your sound, at a lower rate (every k samples become one)
    const b = new Buffer("bx.ear"), n = b.framecount(), m = Math.floor(len / k), y = new Float32Array(m); let a = ((end - m * k) % n + n) % n;
    for (let i = 0; i < m;) { const c = Math.min(1024, m - i, Math.floor((n - a) / k)); if (c < 1) { a = 0; y[i++] = 0; continue; } const d = b.peek(1, a, c * k); for (let j = 0; j < c; j++) { let v = 0; for (let q = 0; q < k; q++) v += d[j * k + q]; y[i + j] = v / k; } i += c; a = (a + c * k) % n; } return y;
}
function partsNow() {
    if (mode !== "play") return; const b = new Buffer("bx.ear"), n = b.framecount(), sr = n / b.length() * 1000, k = Math.max(1, Math.round(sr / 12000)), g = tones.partials(piece(Math.floor(at_ * n), Math.floor(0.75 * sr), k), sr / k, 140, 12, 0.002); let r; do r = g.next(); while (!r.done); if (r.value.length) send("bx.sound", "parts", "live", ...r.value.slice(0, 12).map(o => o[0]).sort((a, c) => a - c));
}
function count(p) {                                                                                // the new part of your sound goes to the ear for dyads
    const b = new Buffer("bx.ear"), n = b.framecount(), sr = n / b.length() * 1000, k = Math.max(1, Math.round(sr / 12000)), end = Math.floor(p * n); if (mode !== "play" || pause || !m.state().on) { if (readTo >= 0) { readTo = -1; dyad_.stop(); } return; }
    if (readTo < 0) readTo = ((end - Math.floor(0.4 * sr)) % n + n) % n; const len = ((end - readTo) % n + n) % n; if (len > sr * 3) { readTo = end; return; } const whole = Math.floor(len / k) * k; if (whole < k * 64) return; readTo = (readTo + whole) % n; dyad_.hear(piece(readTo, whole, k), sr / k);
}
function turnFx(who, a) {
    if (who === "bars") { fx.bars = a; colour(); } else if (fx[who] && typeof fx[who] === "object") { fx[who] = { stretch: a[0], speed: a[1], pitch: a[2], any: a[3] }; if (who === "boxes" && now.r >= 0) over.forEach((_, i) => tuned(now.r, i)); if (who === "drone") colour(); } else { fx[who] = a[0]; if (who === "differ") dyad_.limit(a[0] / 100); }
}
// ---- FRAGMENTS: slices answer in the silences. The choice is made in bx.slices.js -----------------------------------------------------------
let section = 0, sure = 0, cuts = {}, talk = 0, top = -200, floor = 0, softer = 0, began_ = 0, at_ = 0, atTime = 0, past = [], used = [], line = [], voice = 0, waiting = 0, ends = 0, until = 0, endAt = 0, moved = 0, back = 0;
const say_ = new Task(speak, this), VOICES = 12;
function pool() { if (set.knowbox) return sure ? cuts[sure] : null; if (!cuts[0]) { const l = sounds.reduce((a, s) => s.box <= set.boxes ? a.concat(s.cuts.filter(marked)) : a, []); if (l.length > (areas.length ? 0 : 1)) cuts[0] = sl.corpus(l.map(o => Object.assign({}, o))); } return cuts[0]; }          // the slices to choose from: those of the box; with BOXES off, all. Areas on the map leave only the marked ones
function hush(ms) { line = []; say_.cancel(); waiting = 0; if (ends > clock()) { send("bx.slices", "target", 0); send("bx.slices", "stop", 0, ms); } ends = 0; }
function forget() { sure = 0; past = []; hush(400); }
function silence(d) {                                                                              // ten times a second: are you playing, or is this a silence?
    const t = clock(); if (talk) { top = Math.max(top - 0.1, d); softer = d < Math.max(top - set.gap, set.threshold - 20) || d < set.threshold - 20 ? softer + 0.1 : 0; if (softer >= set.wait - 0.001) { talk = 0; floor = d; if (section && (sure || !set.knowbox)) look(); } }
    else { floor = Math.min(floor, d); const deep = floor < set.threshold; back = d > floor + (deep ? 9 : 6) && d > set.threshold - (deep ? 0 : 6) ? back + 1 : 0; if (back > (deep ? 2 : 1)) { talk = 1; back = 0; top = d; softer = 0; began_ = t - 0.35; hush(300); } }
}
function look() {                                                                                  // what you have just played goes to FluCoMa
    const b = new Buffer("bx.ear"), n = b.framecount(), sr = n / b.length() * 1000, secs = Math.min(8, clock() - began_), len = Math.floor(secs * sr), end = Math.floor((at_ + (clock() - atTime) / (n / sr)) * n); if (secs < 0.1) return;
    let a = ((end - len) % n + n) % n; const x = new Float32Array(len);
    for (let i = 0; i < len;) { const m = Math.min(8192, len - i, n - a); let d = b.peek(1, a, m); if (typeof d === "number") d = [d]; x.set(d, i); i += m; a = (a + m) % n; }
    sl.write("live", x, sr); waiting = secs; send("bx.measure", "bang");
}
function answer() {
    if (!waiting || talk || !section || !pool()) return; const mine = sl.measured("live", waiting); waiting = 0; if (!mine.length) return; const move = now.s && now.s.data ? (now.s.data.settings.tune || 0) / 100 : 0, t = clock();
    past = past.concat(mine).slice(-60); endAt = t + set.goon; line = []; wave(mine.length > 5 ? mine.slice(-16) : past.slice(-12), t, move); if (!line.length) return;
    ends = endAt + 1.5; big("silence:  slices answer"); if (until) { leave.cancel(); leave.schedule(Math.max(until - t, endAt - t + 0.5) * 1000); } speak();
}
function wave(mine, from_, move) {                                                                 // one group of slices, like one wave of your phrase
    moved = move; const c = pool(); if (!mine.length || !c) return; line = sl.answer(mine, past, c, Object.assign({}, set, { most: mine.length }), move, used).map(o => Object.assign(o, { time: o.time + from_, speed: Math.pow(2, move / 12) })).filter(o => o.time < endAt); line.forEach(o => { o.cut = c.list[o.slice]; });
}
function speak() {                                                                                 // goes on until you play again, or until the time is over
    const t = clock(), c = pool(); if (!c) { line = []; return; } let last = 0;
    while (line.length && line[0].time <= t + 0.004) { const o = line.shift(), s = o.cut; last = o.length; cutTo(s, o); }
    if (!line.length) { const next_ = t + last * 0.6 + 0.2 + Math.random() * 0.9, n = Math.min(past.length, 5 + Math.floor(Math.random() * 8)), a = Math.floor(Math.random() * (past.length - n + 1)); wave(past.slice(a, a + n), next_, moved); }          // the next wave: another part of what you have played in this phrase
    if (line.length) say_.schedule(Math.max(1, (line[0].time - t) * 1000));
}
function cutTo(s, o, soft) {                                                                             // one slice. Its player goes on a little under the closed envelope (more), so that a fade never meets the end. A hard cut has no fades and chops off the slice before it: it clicks, like the mouse on the plotter
    const f = fx.fragments, speed = o.speed * f.speed, ratio = speed * Math.pow(2, f.pitch / 12), hard = !soft && Math.random() * 100 < fx.clicks, miss = hard ? Math.min(0.03, s.left / 4) * Math.random() : 0, run = f.stretch === 1 ? ratio : speed / f.stretch, long = Math.min(o.length * f.stretch / f.speed, (s.left - miss) / run), k = long / o.length, a = hard ? 0 : o.in * k, z = hard ? 0 : o.out * k;
    if (hard) { send("bx.slices", "target", voice || 1); send("bx.slices", "stop", 0, 0); } voice = voice % VOICES + 1; send("bx.slices", "target", voice); const more = Math.max(0, Math.min(0.45, (s.left - miss) / run - long)), e = [(long + more) * 1000, o.gain, a * 1000, Math.max(0, long - a - z) * 1000, z * 1000];
    if (f.stretch === 1) send("bx.slices", "play", (s.at + miss) * 1000, (s.at + miss + (long + more) * run) * 1000, ...e); else send("bx.slices", "grain", (s.at + miss) * 1000, run, ratio, ...e.slice(1));
}
function cutsOf() { cuts = {}; used = []; bare = []; all_ = 0; chosen = 0; const few = areas.length ? 0 : 1; for (let b = 1; b <= set.boxes; b++) { const w = sounds.filter(s => s.box === b).reduce((a, s) => a.concat(s.cuts), []), l = w.filter(marked); if (w.length) all_ += w.length; if (l.length > few) { cuts[b] = sl.corpus(l.map(o => Object.assign({}, o))); chosen += l.length; } else if (w.length) bare.push(b); }
    show("slicesready", !all_ ? "no slices yet" : areas.length ? chosen + " of " + all_ + " slices" : all_ + " slices"); mapSoon();
}
// ---- THE MAP of the slices (bx.map.js draws it). An area belongs to its two axes, in real units: slices of later takes that fall into it are marked too ---
const AXES = ["pitch", "bright", "loud"], map_ = new Task(mapOut, this), dotlist = new Dict("bx.dotlist"); let areas = [], bare = [], all_ = 0, chosen = 0;
function inside(a, o) { const x = o[a.x], y = o[a.y], p = a.p; let z = false; for (let i = 0, j = p.length - 2; i < p.length; j = i, i += 2) if (p[i + 1] > y !== p[j + 1] > y && x < (p[j] - p[i]) * (y - p[i + 1]) / (p[j + 1] - p[i + 1]) + p[i]) z = !z; return z; }
function marked(o) { return !areas.length || areas.some(a => inside(a, o)); }
function mapSoon() { map_.cancel(); map_.schedule(250); }
function mapAxes() { send("bx.dots", "axes", set.mapx, set.mapy); }
function mapOut() {
    const o = { k: [], i: [], b: [], pitch: [], bright: [], loud: [], on: [], areas: areas, boxes: set.boxes }, r = v => Math.round(v * 100) / 100; sounds.forEach(s => { if (s.box <= set.boxes) s.cuts.forEach((c, i) => { o.k.push(s.k); o.i.push(i); o.b.push(s.box); AXES.forEach(n => o[n].push(r(c[n]))); o.on.push(marked(c) ? 1 : 0); }); });
    dotlist.parse(JSON.stringify(o)); send("bx.dots", "all"); const other = areas.filter(a => a.x !== AXES[set.mapx] || a.y !== AXES[set.mapy]).length;
    send("bx.dots", "said", !areas.length ? (all_ ? all_ + " slices. Nothing is marked: FRAGMENTS uses all of them." : "") : chosen + " of " + all_ + " slices are marked. FRAGMENTS uses only these." + (set.knowbox && bare.length ? " Nothing is marked in box " + bare.join(", ") + ": FRAGMENTS is silent there." : "") + (other ? " " + other + (other === 1 ? " area belongs" : " areas belong") + " to other axes." : ""));
}
function newAreas(l) { areas = l; cutsOf(); map_.cancel(); mapOut(); later(); }
function addArea(p) { const a = { x: AXES[set.mapx], y: AXES[set.mapy], p: p }; if (!sounds.some(s => s.box <= set.boxes && s.cuts.some(c => inside(a, c)))) { send("bx.dots", "said", "There is no dot in that area. Draw around some dots."); return; } newAreas(areas.concat(a)); }
let lastDot = 0, dotVoice = 0;
function playCut(s, i) {                                                                              // one dot of the map, as FRAGMENTS sounds
    const c = s && s.cuts[i]; if (!c) return; if (rec) { send("bx.dots", "said", "A take is being recorded. Stop it first."); return; } if (!audio) send("bx.audio", 1); if (!mode) { send("bx.dry", 1, 5); send("bx.wet", 0, 5); }
    const t = clock(); if (t - lastDot < 0.04) return; if (dotVoice && t - lastDot < 2) { send("bx.slices", "target", dotVoice); send("bx.slices", "stop", 0, 120); } lastDot = t;          // the dot before fades out under the new one. No hard cuts here
    const next_ = s.cuts.reduce((m, o) => o.at > c.at + 0.02 ? Math.min(m, o.at) : m, 1e9), long = Math.max(0.05, Math.min(1.5, c.left, next_ - c.at)); cutTo(c, { speed: 1, length: long, gain: 1, in: Math.min(0.012, long / 4), out: Math.min(0.15, long / 2) }, 1); dotVoice = voice;
}
function enter(v) { if (v && mode === "teach") return; section = v ? 1 : 0; show("section", section); if (!section) hush(600); else if (!set.whole && now.r >= 0) stopRecorded(1.5); }

// ---- DRONE: every phrase leaves some of its tones behind. The choice is made in bx.tones.js ------------------------------------------------------------
const drone = tones.pool(32), work_ = new Task(analyse, this), fall_ = new Task(fall, this); let droning = 0, heardFrom = 0, half = 0, jobs = [], given = 0;
function gather(end) {                                                                             // in the middle of a long phrase some tones enter, the others when it ends: the drone grows out of the sound
    const secs = clock() - heardFrom - (end ? 0.8 : 0); if (!heardFrom || !droning || mode !== "play" || pause) return; if (end) heardFrom = 0; if (secs < 2.5) return; const n = Math.round(set.dronetones), first_ = end && half ? 0 : 1; if (first_) given = 0;
    const b = new Buffer("bx.ear"), N = b.framecount(), sr = N / b.length() * 1000; jobs.push({ g: found(Math.min(27, secs), Math.floor((at_ + (clock() - atTime - (end ? 0.8 : 0)) / (N / sr)) * N), N, sr), n: end ? n : Math.floor(n / 2), first: first_ }); if (jobs.length === 1) work_.schedule(5);
}
function* found(secs, last, N, sr) {                                                               // your phrase, at a lower rate, one step at a time
    const b = new Buffer("bx.ear"), k = Math.max(1, Math.round(sr / 12000)), n = Math.floor(secs * sr / k), x = new Float32Array(n), a = ((last - n * k) % N + N) % N;
    for (let i = 0; i < n;) { const at = (a + i * k) % N, c = Math.min(2048, n - i, Math.floor((N - at) / k)); if (c < 1) { i++; continue; } const d = b.peek(1, at, c * k); for (let j = 0; j < c; j++) { let v = 0; for (let q = 0; q < k; q++) v += d[j * k + q]; x[i + j] = v / k; } i += c; yield; }
    return yield* tones.partials(x, sr / k);
}
function analyse() {
    const j = jobs[0]; if (!j) return; const r = j.g.next(); if (!r.done) { work_.schedule(3); return; } jobs.shift(); if (droning) { const before = drone.count(), out = drone.grow(r.value, Math.max(0, j.n - (j.first ? 0 : given)), Math.round(set.dronemost), clock(), set.droneenter, j.first); given = (j.first ? 0 : given) + drone.count() - before + out.length; out.forEach(o => tone(o, 0, 0, set.droneenter)); droneSounds(set.droneenter); } if (jobs.length) work_.schedule(5);
}
function tone(o, l, r, secs) { const f = fx.drone; send("bx.tone", "target", o.v); send("bx.tone", "tone", o.f, l, r, secs * 1000 * Math.min(8, f.stretch / f.speed)); if (!drawn_[o.v]) { drawn_[o.v] = 1; tint(o, 0); } if (!l && !r) drawn_[o.v] = 0; }
let drawn_ = {}; function tint(o, ms) { const f = fx.drone, x = Math.max(0, Math.min(11, Math.log2(o.f / 180) / 4 * 11)), i = Math.floor(x), g = fx.bars.length ? fx.bars[i] + ((fx.bars[i + 1] === undefined ? fx.bars[i] : fx.bars[i + 1]) - fx.bars[i]) * (x - i) : 1; send("bx.tone", "target", o.v); send("bx.tone", "turn", f.speed * Math.pow(2, f.pitch / 12), g, ms); }
function colour() { drone.levels(16).forEach(o => tint(o, 80)); }          // the bars of the drone go from 180 Hz to 3000 Hz
function droneSounds(secs) { drone.levels(Math.round(set.dronemost)).forEach(o => tone(o, o.left, o.right, secs)); const n = drone.count(); show("dronecount", n ? n + (n === 1 ? " tone" : " tones") + (droning ? "" : ", leaving") : droning ? "grows from your next phrase" : ""); }
function droneOn() { if (mode === "teach") { show("dronebutton", 0); return; } fall_.cancel(); falling = 0; droning = 1; show("dronebutton", 1); send("bx.dronegate", pause ? 0 : 1, 1000); droneSounds(set.droneenter); }
function droneLeaves() { if (!droning) return; droning = 0; show("dronebutton", 0); jobs = []; work_.cancel(); fall_.cancel(); if (drone.count()) { droneSounds(set.droneenter); fall_.schedule(500); } else droneSounds(1); }
function fall() {                                                                                  // the ending: the youngest tone first; the first two stay until the end
    const n = drone.count(); if (!n || droning) return; if (!falling) falling = set.droneend / Math.max(1, n - 1); const secs = Math.max(2, Math.min(set.droneenter, falling * 2)); if (n <= 2) { falling = 0; drone.clear(clock(), set.droneenter).forEach(o => tone(o, 0, 0, set.droneenter)); droneSounds(1); return; }
    tone(drone.shrink(clock(), secs), 0, 0, secs); droneSounds(secs); fall_.schedule(falling * 1000);
}
let falling = 0;
function droneOff(secs) { droning = 0; falling = 0; show("dronebutton", 0); jobs = []; work_.cancel(); fall_.cancel(); drone.clear(clock(), secs).forEach(o => tone(o, 0, 0, secs)); droneSounds(secs); }

// ---- the file that plays instead of you -------------------------------------------------------------------------------------------------------------
function letterOf(k) { return k < 26 ? String.fromCharCode(65 + k) : letterOf(Math.floor(k / 26) - 1) + letterOf(k % 26); }
function phraseFile() { return here() + "analysis/" + nameOf(song).replace(/[:"]/g, "-") + ".json"; }
function findPhrases() { if (!song) { say("Open a file first."); return; } send("bx.phrases", "find", song); say("Listening to the file ..."); }
function phrasesFound(n) {                                                                          // kept in the folder "analysis", so that they come back with the file
    const d = JSON.parse(new Dict("bx.found").stringify()), t = JSON.stringify(Object.assign({ sound: nameOf(song) }, d, { phrases: [].concat(d.phrases) }), null, 1), f = new File(phraseFile(), "write", "TEXT"); if (!f.isopen) { say("The phrases could not be kept: the folder \"analysis\" is missing."); return; }
    f.eof = 0; for (let i = 0; i < t.length; i += 4000) f.writestring(t.slice(i, i + 4000)); f.close(); const at = from, to = till; chooseSong(song); from = at; till = to; send("bx.strip", "start", from, till); say(n + (n === 1 ? " phrase" : " phrases") + " found. The same letter: the same phrase.");
}
// ---- the window PLACES -----------------------------------------------------------------------------------------------------------------------------
let chans = 2;
function tryPlace(k) {                                                                              // what sounds while you make a place
    const no = t => send("bx.places", "trynot", t), yes = (path, at, secs, mono, t) => { hush_(); if (!audio) send("bx.audio", 1); send("bx.places", "trythis", k, path, at, secs, mono, t); }; if (mode) { no("Press STOP first."); return; }
    if (k !== "take") { yes("", 0, 0, 0, k === "live" ? "Play. Use headphones, or it can feed back." : "Only the ambient sound."); return; } const s = takesOf(cur).pop();
    if (s) yes(s.path, 0, 0, 1, "Box " + cur + ", the last take, in this place."); else if (song) yes(song, from, till ? till - from : 20, chans === 1 ? 1 : 0, "Box " + cur + " has no take yet. A part of the file plays."); else no("Box " + cur + " has no take, and no file is open.");
}
function newPlaces(n) { readPlaces(); slot.forEach((b, i) => { if (b.place !== n) return; if (!places[n]) b.place = ""; if (i) takesOf(i).forEach(o => { send("bx.layers", "drop", o.k); prepare(o); }); }); told(); }          // n: the place that was saved or deleted
function chooseSong(p) { song = p && exists(p) ? p : ""; send("bx.phrases", "stop"); length = 0; from = 0; till = 0; if (song) send("bx.info", "open", song); if (song !== drawn) { drawn = song; send("bx.strip", "nowave"); if (song) send("bx.picture", "look", song); }
    phrases = []; const d = song ? read(phraseFile()) : null; show("songname", song ? nameOf(song) : "no file");
    if (d && d.phrases) { const g = ear.groups(d.phrases.map(p => String(p.far).split(" ").map(v => v / 1000)), (100 - d.alike) / 100 + 0.0005), seen = []; d.phrases.forEach((p, i) => { let n = -1; if (g.filter(o => o === g[i]).length > 1) { n = seen.indexOf(g[i]); if (n < 0) n = seen.push(g[i]) - 1; } phrases.push({ from: p.from, to: p.to, group: n, letter: n < 0 ? "" : letterOf(n), known: 1 }); }); }
    new Dict("bx.song").parse(JSON.stringify({ seconds: d ? d.seconds : length, phrases: phrases })); send("bx.strip", "song"); send("bx.strip", "start", from, till);
}
// ---- messages ------------------------------------------------------------------------------------------------------------------------------------------
function levels() { ["reclevel", "placelevel", "praclevel", "slicelevel", "dronelevel"].forEach(n => send("bx." + n, dB(set[n]), 80)); send("bx.places", "levels", dB(set.reclevel), dB(set.placelevel)); }
function wake() {
    readPlaces(); const k = read(here() + "teach and play settings.json"); if (k) { Object.keys(START).forEach(n => { if (typeof k[n] === "number") set[n] = k[n]; }); [].concat(k.places || []).forEach((p, i) => { if (slot[i]) slot[i].place = String(p); }); areas = [].concat(k.areas || []).filter(a => a && AXES.includes(a.x) && AXES.includes(a.y) && Array.isArray(a.p) && a.p.length > 5); }
    Object.keys(START).forEach(n => show(n, set[n])); levels(); send("bx.layers", "clear"); if (k) { [].concat(k.sounds || []).forEach(s => { if (exists(s.path)) add(s.box, s.kind, s.path, 0); }); } ready = 1; send("bx.sound", "input", set.input); chooseSong(k && k.song || ""); mapAxes(); mapSoon(); room(null); table(); show("audio", audio); say(doing()); screen(); look3_.schedule(2000);
}
function loadbang() { first.schedule(500); }
function anything(...a) {
    const w = messagename, v = a[0], s = find(v);
    if (w === "peak") loud(v); else if (w === "where") listen(v);
    else if (START[w] !== undefined) { const old = set[w]; set[w] = v; levels(); if (w === "boxes") { set.boxes = Math.max(1, Math.min(BOXES, v)); if (cur > set.boxes) cur = set.boxes; told(); } if (w === "knowbox") { boxesOn(); mapSoon(); } if (w === "mapx" || w === "mapy") { const e = w === "mapx" ? "mapy" : "mapx"; if (set[e] === v) set[e] = old === v ? (v + 1) % 3 : old; mapAxes(); mapSoon(); } if (w === "input") { send("bx.sound", "input", v); if (v !== old && ready && mode) stopAll(); } if (ready) later(); }
    else if (w === "teach") { if (v) teachNow(); else stopAll(); } else if (w === "play") { if (v) playNow(); else stopAll(); } else if (w === "halt") stopAll();
    else if (w === "record") recordNow(v); else if (w === "next") nextBox(); else if (w === "away") throwAway(); else if (w === "turnto") turnTo(v);
    else if (w === "place") { slot[cur].place = v ? Object.keys(places)[v - 1] || "" : ""; const t = takesOf(cur); t.forEach(o => { send("bx.layers", "drop", o.k); prepare(o); }); told(); say(doing()); }
    else if (w === "load") { const p = String(v); if (!exists(p)) { say("This file could not be opened."); return; } add(cur, "file", p); say(doing()); }
    else if (w === "heartake") hearTake(s); else if (w === "erasetake") eraseTake(s); else if (w === "heardout") heardOut(); else if (w === "deleter") { nodeUp = 1; bin.forEach(f => send("bx.node", "deletefile", f)); } else if (w === "gone") erased(String(v)); else if (w === "notgone") erased(String(v), a.slice(1).join(" "));
    else if (w === "clearbox") { sounds.filter(o => o.box === cur).forEach(remove); say("Box " + cur + " is empty. The files are still in their folders."); if (mode === "teach") lesson(); }
    else if (w === "cleartakes") { if (rec) recordNow(0); waiting_ = []; sounds.filter(o => o.kind === "take").forEach(remove); turnTo(1); say("All takes are cleared; recordings that you loaded stay. The files are still in the folder \"takes\"."); }
    else if (w === "learned") { if (!s) return; s.shots = a.slice(1).map(t => String(t).slice(1)); learn(); table(); }
    else if (w === "dyads") { if (s) s.dyads = a.slice(1).map(t => String(t).slice(1).split("/").map(Number)); } else if (w === "fx") turnFx(v, a.slice(1)); else if (w === "sound" && a.length === 1 && s) { s.ready = 1; table(); say(doing()); }
    else if (w === "slices") { if (!s) return; s.cuts = a.slice(1).map(t => String(t).slice(1).split("/").map(Number)).map(q => ({ at: q[0], left: q[1], loud: q[2], pitch: q[3], bright: q[4] })); cutsOf(); if (!s.cuts.length) say("There is no more room for slices; \"" + s.name + "\" has none."); }
    else if (w === "failed") { if (!s) return; if (s.ready) { say("No slices from \"" + s.name + "\": " + a.slice(1).join(" ")); return; } s.ready = -1; s.why = a.slice(1).join(" "); table(); say(s.kind === "take" ? "Box " + s.box + ": " + s.why + ". Play it once more." : doing()); }
    else if (w === "playcut") playCut(s, a[1]); else if (w === "area") addArea(a.map(Number)); else if (w === "lastarea") newAreas(areas.slice(0, -1)); else if (w === "noareas") newAreas([]);
    else if (w === "newplaces") newPlaces(String(v)); else if (w === "wanttry") tryPlace(v); else if (w === "findphrases") findPhrases(); else if (w === "hearing") say("Listening to the file ... " + v + " %"); else if (w === "phrases") phrasesFound(v); else if (w === "nophrases") say("No phrases were found in this file.");
    else if (w === "placed") { if (v === "try") send("bx.places", "prepared_"); }
    else if (w === "noplace" && v === "try") send("bx.places", "unusable", a.slice(1).join(" "));
    else if (w === "noplace") { sounds.filter(o => o.p === v).forEach(o => { o.p = 0; }); roomKeys[v] = ""; say("A place cannot be used: " + a.slice(1).join(" ")); }
    else if (w === "dronebutton") { if (v) droneOn(); else droneLeaves(); } else if (w === "section") enter(v); else if (w === "measured") answer(); else if (w === "pedal") pedalMoved(v, a[1]); else if (w === "key") keyMoved(v, 1); else if (w === "keyup") keyMoved(v, 0);
    else if (w === "ended") { if (mode && set.input && began && Date.now() - began > 1500) { if (set.loop) again(); else stopAll(); } }
    else if (w === "from") { from = Math.max(0, v); till = a[1] > from ? a[1] : 0; send("bx.strip", "start", from, till); if (mode && set.input) { go.cancel(); if (rec) recordNow(0); heardFrom = 0; m.stop(); practise(); } }
    else if (w === "file") { if (!exists(String(v))) { say("This file could not be opened."); return; } stopAll(); chooseSong(String(v)); set.input = 1; show("input", 1); send("bx.sound", "input", 1); later(); say("The file is loaded. It plays instead of you when you press TEACH or PLAY."); }
    else if (w === "filelength") { length = v / 1000; if (!phrases.length) { new Dict("bx.song").parse(JSON.stringify({ seconds: length, phrases: [] })); send("bx.strip", "song"); } }
    else if (w === "filechannels") { chans = v; send("bx.mono", v === 1 ? 1 : 0); } else if (w === "waveready") send("bx.strip", "wave"); else if (w === "sounding") { audio = v ? 1 : 0; show("audio", audio); }
}
function notifydeleted() { ready = 0; if (rec) send("bx.record", 0); [first, say_, leave, show_, keep_, go, closed, quiet_, map_, look3_, noNode, nodeOff, work_, fall_, look_, look2_, ...late_].forEach(t => t.cancel()); }
