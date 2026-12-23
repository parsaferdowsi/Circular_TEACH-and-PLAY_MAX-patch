// bx.sound.js  -  shapes the sounds: partials, reverb, stretch, speed, pitch for you (live), the boxes, the fragments and the drone.
// All of this is kept in STEPS. When the steps move, every dyad that you play goes one step on:  1 2 3 4 5 1 2 ...
// The shimmer is not in the steps: you set it by hand.
// in:   the controls of the window     dyad     nowplaying <0 1>     quiet <0 1>     input <0 1>     parts <live boxes> <Hz ...> the partials that sound now, from low to high
// out:  through [forward], to [r name]. The brain gets  fx <who> ...
inlets = 1; outlets = 1;
const me = this, BARS = 12, MOST = 8, SIZE = 2048, WHO = ["live", "boxes", "fragments", "drone"], OFF = -36;
const HAS = { live: ["bars", "reverb"], boxes: ["bars", "reverb", "stretch", "speed", "pitch"], fragments: ["reverb", "stretch", "speed", "pitch"], drone: ["bars", "reverb", "stretch", "speed", "pitch"] };
const PLAIN = { reverb: 0, stretch: 1, speed: 1, pitch: 0 }, ALL = { moving: 0, count: 5, glide: 1, differ: 62, live_length: 3, boxes_length: 3, fragments_length: 3, drone_length: 6, miclevel: -70, clicks: 0, layers: 1, apart: 80, detune: 12, overtones: 0, live_shimmer: 0, boxes_shimmer: 0, twinkling: 50, interval: 12, fine: 0, lasts: 3.5 };
const PARTS = { live: ["bars", "reverb", "shimmer"], boxes: ["bars", "reverb", "time", "shimmer", "prints"], fragments: ["reverb", "time", "clicks"], drone: ["bars", "reverb", "time", "overtones"] };          // what can be switched off: sw_<who> for a whole sound, sw_<who>_<part>
WHO.forEach(w => { ALL["sw_" + w] = 1; PARTS[w].forEach(q => { ALL["sw_" + w + "_" + q] = 1; }); });
const SHAPES = [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [3, 3, 0, -6, -12, -18, -24, -30, -36, -36, -36, -36], [3, -36, 3, -36, 3, -36, 3, -36, 3, -36, 3, -36], [-30, -24, -18, -12, -6, 0, 6, 6, 9, 9, 9, 9], [-24, -12, 3, 6, 6, 3, -12, -24, -36, -36, -36, -36]];
function plain(i) { const s = {}; WHO.forEach(w => { s[w] = {}; HAS[w].forEach(p => { s[w][p] = p === "bars" ? (w === "drone" ? SHAPES[0] : SHAPES[i] || SHAPES[0]).slice() : PLAIN[p]; }); }); return s; }
const set = Object.assign({}, ALL), steps = Array.from({ length: MOST }, (_, i) => plain(i)), parts = { live: [], boxes: [] }, curve = { live: new Float32Array(SIZE).fill(1), boxes: new Float32Array(SIZE).fill(1) }, roomOf = {}, on = {};
let edit = 0, at = 0, now = copy(steps[0]), from = null, began = 0, ready = 0, playing = 0, input = 0, heard = 0, told = {};
const first = new Task(wake, this), tick_ = new Task(tick, this), keep_ = new Task(keep, this), rooms_ = new Task(rooms, this);
function copy(o) { return JSON.parse(JSON.stringify(o)); }
function here() { const f = me.patcher.filepath; return f ? f.substring(0, f.lastIndexOf("/") + 1) : ""; }
function send(name, ...a) { outlet(0, "send", name); outlet(0, ...a); }
function show(n, ...v) { const c = me.patcher.getnamed(n); if (c) c.message(...v); }
function to(w) { return w === "live" ? "bx.you" : "bx." + w; }          // bx.live belongs to FluCoMa
function dB(v) { return v <= OFF ? 0 : Math.pow(10, v / 20); }
function read(p) { let t = ""; try { const f = new File(p, "read"); if (!f.isopen) return null; while (f.position < f.eof) t += f.readstring(8000); f.close(); return JSON.parse(t); } catch (e) { return null; } }
function keep() { const f = new File(here() + "teach and play sounds.json", "write", "TEXT"); if (!f.isopen) return; const t = JSON.stringify(Object.assign({ steps: steps }, set)); f.eof = 0; for (let i = 0; i < t.length; i += 4000) f.writestring(t.slice(i, i + 4000)); f.close(); }
function later() { if (ready) { keep_.cancel(); keep_.schedule(800); } }

// ---- the steps -------------------------------------------------------------------------------------------------------------------------------------
function open_(w, q) { return set["sw_" + w] && set["sw_" + w + "_" + q]; }
function heardIn(s) { const o = {}; WHO.forEach(w => { o[w] = {}; HAS[w].forEach(p => { o[w][p] = open_(w, p === "bars" || p === "reverb" ? p : "time") ? s[w][p] : p === "bars" ? SHAPES[0] : PLAIN[p]; }); }); return o; }          // a step without everything that is switched off
function goal() { return heardIn(steps[set.moving && playing ? at : edit]); }
function glideTo(secs) { from = copy(now); began = Date.now(); glide_ = Math.max(0.03, secs) * 1000; tick_.cancel(); tick(); }
let glide_ = 30;
function between(p, a, b, x) { return p === "stretch" || p === "speed" ? a * Math.pow(b / a, x) : a + (b - a) * x; }
function tick() {                                                                                  // twenty times a second, until everything has arrived
    let more = 0; if (from) { const x = Math.min(1, (Date.now() - began) / glide_), g = goal(); WHO.forEach(w => HAS[w].forEach(p => { now[w][p] = p === "bars" ? g[w].bars.map((v, i) => between(p, from[w].bars[i], v, x)) : between(p, from[w][p], g[w][p], x); })); if (x < 1) more = 1; else from = null; tell(); }
    ["live", "boxes"].forEach(w => { if (shape(w)) more = 1; }); if (more) tick_.schedule(50);
}
function moveOn() { if (!set.moving || !playing) return; at = (at + 1) % set.count; pictures(); glideTo(set.glide); }
function used() { return (set.moving ? steps.slice(0, set.count) : [steps[edit]]).map(heardIn); }

// ---- partials: one gain for every bin of [pfft~]. A bar belongs to one partial; between two partials the gain goes from one to the other -------------
function shape(w) {
    const flat = now[w].bars.every(v => Math.abs(v) < 0.05) && !used().some(s => s[w].bars.some(v => v)), yes = flat ? 0 : 1; if (on[w] !== yes) { on[w] = yes; if (yes) send(to(w) + ".mute", 0); send(to(w) + ".on", yes, 120); } if (flat) return 0;
    const hz = (new Buffer(to(w) + ".curve").framecount() ? rate() : 48000) / 4096, f = parts[w].length ? parts[w] : Array.from({ length: BARS }, (_, i) => 200 * Math.pow(16, i / (BARS - 1))), g = f.map((_, i) => dB(now[w].bars[i])), c = curve[w]; let k = 0, far = 0;
    for (let i = 0; i < SIZE; i++) {
        const q = Math.max(1, i * hz); while (k < f.length - 1 && q > f[k + 1]) k++; let v = g[k]; if (q > f[k] && k < f.length - 1) { const x = Math.max(0, Math.min(1, (Math.log(q / f[k]) / Math.log(f[k + 1] / f[k]) - 0.5) * 3 + 0.5)); v = g[k] + (g[k + 1] - g[k]) * x; }
        const d = v - c[i]; c[i] += d * 0.45; far = Math.max(far, Math.abs(d));
    }
    new Buffer(to(w) + ".curve").poke(1, 0, Array.from(c)); return far > 0.004;
}
let rate_ = 0; function rate() { if (!rate_) { const b = new Buffer("bx.you.curve"); rate_ = b.framecount() / b.length() * 1000 || 48000; } return rate_; }

// ---- reverb: a tail of noise that dies away; the high sounds die first ------------------------------------------------------------------------------
function rooms() {                                                                                // one after the other, and only where it is needed
    const w = WHO.find(q => used().some(s => s[q].reverb > 0) && roomOf[q] !== set[q + "_length"]); if (!w) return; const secs = roomOf[w] = set[w + "_length"], sr = rate(), n = Math.round((secs * 1.1 + 0.05) * sr), b = new Buffer(to(w) + ".ir"), a = Math.round(0.012 * sr), up = 0.02 * sr, slow = Math.exp(-6.91 / (secs * sr)), fast = Math.exp(-6.91 / (secs * 0.45 * sr)), lp = 1 - Math.exp(-2 * Math.PI * 1800 / sr); b.send("sizeinsamps", n, 2);
    const x = [0, 1].map(() => { const y = new Float32Array(n); let low = 0, e = 1, h = 1; for (let i = a; i < n; i++) { const v = Math.random() + Math.random() - 1; low += (v - low) * lp; y[i] = (low * 1.6 * e + (v - low) * 0.6 * h) * Math.min(1, (i - a) / up); e *= slow; h *= fast; } return y; }); let s = 0; x.forEach(y => { for (let i = 0; i < n; i++) s += y[i] * y[i]; }); s = 1 / Math.sqrt(s / 2);
    const d = new Buffer(to(w) + ".ir"); x.forEach((y, c) => { for (let i = 0; i < n; i += 8192) d.poke(c + 1, i, Array.from(y.subarray(i, Math.min(n, i + 8192)), v => v * s)); }); send(to(w) + ".room", "set", 1, to(w) + ".ir", 1); send(to(w) + ".room", "set", 2, to(w) + ".ir", 2); rooms_.schedule(30);
}
// ---- shimmer: the halo is made by Ableton's object, the spectral flux is one tone for each strong partial, swelling at its own pace. A new dyad brings new tones; the old ones fade -----
const VOICES = 24, MANY = 8, tw = { live: [], boxes: [] }, next = { live: 0, boxes: 0 }; let silent = 0; const HALO = 1, TWINKLE = 1;
function turned() { return Math.max(-12, Math.min(12, set.interval + set.fine / 100)); }
function voice(w, v, ...a) { send(to(w) + ".twinkle", "target", v); send(to(w) + ".twinkle", ...a); }
function twinkle(w, list) {
    const like = (a, b) => Math.abs(1200 * Math.log2(a / b)) < 45, high = list.length > MANY ? list.slice(-MANY) : list, g = 1.5 / Math.sqrt(Math.max(1, high.length));
    tw[w] = tw[w].filter(o => { if (high.some(f => like(f, o.f))) return true; voice(w, o.v, "amp", 0, 0, 3500); return false; });
    high.forEach(f => {
        if (tw[w].some(o => like(f, o.f))) return; let v = 0; do { next[w] = next[w] % VOICES + 1; v = next[w]; } while (tw[w].some(o => o.v === v));          // the voice that has been free the longest
        const p = Math.random() * Math.PI / 2, l = g * Math.min(1, Math.pow(1500 / f, 0.4)); tw[w].push({ v: v, f: f }); voice(w, v, "hz", f * Math.pow(2, turned() / 12)); voice(w, v, "swell", 0.4 + Math.random() * 1.6); voice(w, v, "amp", r3(l * Math.cos(p)), r3(l * Math.sin(p)), 300 + Math.random() * 1500);
    });
}
let tuned_ = 0; function shimmer() {
    const x = set.twinkling / 100 * Math.PI / 2; ["live", "boxes"].forEach(w => { const a = silent || !open_(w, "shimmer") ? 0 : Math.pow(set[w + "_shimmer"] / 100, 1.5); once(w + "h", to(w) + ".halo", r3(a * Math.cos(x) * HALO), silent ? 1500 : 80); once(w + "t", to(w) + ".twinkling", r3(a * Math.sin(x) * TWINKLE), silent ? 1500 : 80); });
    once("pitchshift", "bx.halo", "pitchshift", turned()); once("decay", "bx.halo", "decay", set.lasts); if (tuned_ !== turned()) { tuned_ = turned(); ["live", "boxes"].forEach(w => tw[w].forEach(o => voice(w, o.v, "hz", o.f * Math.pow(2, tuned_ / 12)))); }
}

// ---- telling the others -----------------------------------------------------------------------------------------------------------------------------
function once(k, name, ...a) { const t = a.join(" "); if (told[k] === t) return; told[k] = t; send(name, ...a); }
function level(v) { return v <= -69 ? 0 : Math.pow(10, v / 20); }
function tell() {
    WHO.forEach(w => { const a = now[w].reverb / 100 * Math.PI / 2; once(w + "d", to(w) + ".dry", w === "live" && !input ? level(set.miclevel) : Math.cos(a), 60); once(w + "w", to(w) + ".wet", Math.sin(a), 60); });
    ["boxes", "fragments", "drone"].forEach(w => { const s = now[w], any = used().some(q => q[w].stretch !== 1 || q[w].pitch !== 0) || s.stretch !== 1 || s.pitch !== 0 ? 1 : 0; once("fx" + w, "bx.set", "fx", w, r3(s.stretch), r3(s.speed), r3(s.pitch), any); });
    once("bars", "bx.set", "fx", "bars", ...now.drone.bars.map(v => r3(dB(v)))); ["clicks", "layers", "apart", "detune", "differ"].forEach(k => once(k, "bx.set", "fx", k, k === "clicks" && !open_("fragments", "clicks") ? 0 : k === "layers" && !open_("boxes", "prints") ? 1 : set[k])); once("over", "bx.overtones", open_("drone", "overtones") ? set.overtones / 100 : 0, 200); shimmer();
}
function r3(v) { return Math.round(v * 1000) / 1000; }

// ---- the window -------------------------------------------------------------------------------------------------------------------------------------
function pictures() { send("bx.steps", "steps", set.count, edit + 1, set.moving && playing ? at + 1 : 0); show("stepname", "set", "SOUND " + (edit + 1)); show("heard", "set", playing ? heard + (heard === 1 ? " dyad heard" : " dyads heard") : ""); }
const CORAL = [1, 0.55, 0.42, 1], PALE = [0.62, 0.45, 0.4, 1], TONES = Array.from({ length: BARS }, (_, i) => 180 * Math.pow(16, i / (BARS - 1)));          // the drone: from 180 to about 3000 Hz
function lamps() { WHO.forEach(w => PARTS[w].forEach(q => { const c = me.patcher.getnamed("sw_" + w + "_" + q); if (c) c.message("bgoncolor", ...(set["sw_" + w] ? CORAL : PALE)); if (q === "bars") show(w + "_bars", "on", open_(w, q) ? 1 : 0); })); }          // pale: the whole sound is off
function screen() { WHO.forEach(w => HAS[w].forEach(p => { if (p === "bars") show(w + "_bars", "setlist", ...steps[edit][w].bars); else show(w + "_" + p, "set", steps[edit][w][p]); })); Object.keys(ALL).forEach(k => show(k, "set", set[k])); show("drone_bars", "hz", ...TONES); lamps(); pictures(); }
function changed(secs) { glideTo(secs); rooms_.cancel(); rooms_.schedule(300); later(); }
function wake() {
    const k = read(here() + "teach and play sounds.json"); if (k) { Object.keys(ALL).forEach(n => { if (typeof k[n] === "number") set[n] = k[n]; }); [].concat(k.steps || []).slice(0, MOST).forEach((s, i) => WHO.forEach(w => HAS[w].forEach(p => { const v = s[w] && s[w][p]; if (p === "bars" ? Array.isArray(v) && v.length === BARS : typeof v === "number") steps[i][w][p] = v; }))); }
    ready = 1; now = copy(goal()); told = {}; screen(); changed(0.03);
}
function loadbang() { first.schedule(900); }
function anything(...a) {
    const w = messagename, v = a[0], i = w.indexOf("_"), who = w.slice(0, i), p = w.slice(i + 1);
    if (w === "dyad") { heard++; if (heard > 1) moveOn(); pictures(); }
    else if (w === "nowplaying") { playing = v; at = 0; heard = 0; silent = 0; if (!v) ["live", "boxes"].forEach(q => twinkle(q, [])); pictures(); glideTo(0.1); }
    else if (w === "quiet") { silent = v; shimmer(); }
    else if (w === "input") { input = v; tell(); }
    else if (w === "parts") { parts[v] = a.slice(1); show(v + "_bars", "hz", ...parts[v]); tick_.cancel(); tick(); twinkle(v, parts[v]); }
    else if (ALL[w] !== undefined) { set[w] = v; if (w === "count") { set.count = Math.max(1, Math.min(MOST, v)); at %= set.count; if (edit >= set.count) { edit = set.count - 1; screen(); } } if (w.startsWith("sw_")) lamps(); pictures(); changed(0.1); }
    else if (HAS[who] && HAS[who].includes(p)) { steps[edit][who][p] = p === "bars" ? a.slice(0, BARS) : v; if (!set.moving || !playing || at === edit) changed(0.06); else changed(0.1); }
    else if (w === "step") { edit = Math.max(0, Math.min(set.count, v) - 1); screen(); if (!set.moving || !playing) changed(set.glide); }
    else if (w === "plainstep") { steps[edit] = plain(0); screen(); changed(0.2); }
    else if (w === "toall") { for (let q = 0; q < MOST; q++) if (q !== edit) WHO.forEach(o => HAS[o].forEach(k => { if (k !== "bars") steps[q][o][k] = steps[edit][o][k]; })); later(); changed(0.2); }
}
function notifydeleted() { ready = 0; [first, tick_, keep_, rooms_].forEach(t => t.cancel()); }
