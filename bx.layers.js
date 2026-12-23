// bx.layers.js  -  prepares places, takes and recordings, one step at a time, so that the sound does not stop while it works.
// in:   place <p> <text>    p: a number, or "try" for the window PLACES (it goes first).   text: the settings of a place, as JSON: its room goes to buffer~ bx.h<p>, its ambient sound to bx.p<p>
//       sound <k> <text>    text: { path, from, to, p, shots, parts }: a take or a recording goes to buffer~ bx.r<k>, in the room of place p (0: as it is). No shots: it is measured first. uncut: it has no slices yet
//       free <k>: its slices leave bx.frag     clear     arrived_ (from buffer~ bx.load)     measured_ (from [bx.measure bx.cut])
// out 1:  learned <k> <fingerprint>     sound <k>     slices <k> <list>     placed <p>     failed <k> <reason>            out 2: to [bx.measure bx.cut]
// The calculation of the rooms is in bx.space.js.
inlets = 1; outlets = 2;
const MOST = 900, LONGEST = 120, space = require("bx.space.js"), slices = require("bx.slices.js"), ear = require("bx.listen.js"), dyads = require("bx.dyads.js"), tones = require("bx.tones.js"), step_ = new Task(next, this), load = "bx.load", rooms = {};
let line = [], work = null, here_ = 0, done_ = 0, used = [];          // used: which seconds of buffer~ bx.frag belong to which sound: { k, from, to }
function* arrived(path, from, to) {                                                              // load a part of a file (seconds) and wait until buffer~ says that it is there
    try { const f = new File(path, "read"), ok = f.isopen; f.close(); if (!ok) throw 0; } catch (e) { throw "file not found: " + path.split("/").pop(); }
    let b = new Buffer(load); here_ = 0;
    if (to > from) { b.send("sizeinsamps", Math.ceil((to - from) * 96000) + 100, 2); yield 60; here_ = 0; b.send("read", path, Math.round(from * 1000)); }          // read fills only the space there is; replace would take the whole file
    else b.send("replace", path);
    for (let i = 0; i < 800 && !here_; i++) yield 25; if (!here_) throw "could not be read: " + path.split("/").pop(); yield 20; b = new Buffer(load);
    const sr = b.framecount() / b.length() * 1000, n = Math.min(b.framecount(), Math.ceil((to > from ? to - from : 12) * sr)), out = []; for (let c = 1; c <= Math.min(2, b.channelcount()); c++) { const x = new Float32Array(n); for (let i = 0; i < n; i += 8192) { const m = Math.min(8192, n - i); let d = b.peek(c, i, m); if (typeof d === "number") d = [d]; x.set(d, i); if (i % 262144 === 0) yield 2; } out.push(x); }
    if (out.length > 1) { let s = 0; for (let i = 0; i < n && !s; i += 7) if (out[1][i]) s = 1; if (!s) out.pop(); }          // a mono file in a buffer for two
    return { x: out, rate: Math.round(sr) };
}
function* give(name, x) { const n = x[0].length; new Buffer(name).send("sizeinsamps", n, 2); yield 20; const b = new Buffer(name); for (let c = 0; c < 2; c++) for (let i = 0; i < n; i += 8192) { b.poke(c + 1, i, Array.from((x[c] || x[0]).subarray(i, Math.min(n, i + 8192)))); if (i % 131072 === 0) yield 2; } }
function own() { const b = new Buffer("bx.live"); return Math.round(b.framecount() / b.length() * 1000) || 48000; }                      // the rate of the sound in Max
function* placeOf(p, s) {
    const rate = own(); let h; if (s.ir) { const f = yield* arrived(s.ir, 0, 0); h = space.cleaned(f.x, f.rate, rate); } else h = space.response(s, rate); yield 5; rooms[p] = { s: s, h: h }; yield* give("bx.h" + p, h);
    if (s.amb) { const a = yield* arrived(s.amb, s.ambfrom, Math.min(s.ambto > s.ambfrom ? s.ambto : s.ambfrom + 60, s.ambfrom + 60)); yield* give("bx.p" + p, yield* space.place(a.x, a.rate, rate, s, h)); } else new Buffer("bx.p" + p).send("sizeinsamps", 16, 2);
    outlet(0, "placed", p);
}
function trimmed(e, least) {                                                                              // where the playing begins and ends, and its fingerprint
    const k = Math.max(1, Math.round(e.rate / 12000)), n = Math.floor(e.x[0].length / k), r = e.rate / k, x = new Float32Array(n), two = e.x.length > 1; for (let i = 0; i < n; i++) { let v = 0; for (let j = 0; j < k; j++) v += e.x[0][i * k + j] + (two ? e.x[1][i * k + j] : 0); x[i] = v / k / (two ? 2 : 1); }
    const db = ear.loudness(x, r, 0.05).map(v => Math.max(-120, v)), s = db.filter(v => v > -119).sort((a, b) => a - b), top = s[Math.floor(s.length * 0.98)] || -120, low = s[Math.floor(s.length * 0.1)] || -120, line_ = Math.max(top - 32, Math.min(low + 8, top - 12));
    let a = db.findIndex((v, i) => v > line_ && db[i + 1] > line_), b = db.length - 1; while (b > a && !(db[b] > line_ && db[b - 1] > line_)) b--; if (a < 0 || top < least || (b - a) * 0.05 < 1.5) throw "nothing was heard in it"; a = Math.max(0, a * 0.05 - 0.05); b = (b + 1) * 0.05;
    return { from: a, to: b, shots: ear.fingerprint(x, r, a, b).map(q => Array.from(q.v, v => Math.min(35, Math.round(v * 60)).toString(36)).join("")) };
}
function* soundOf(k, d) {
    let e, f = null, m = [0, 0]; if (d.shots) e = yield* arrived(d.path, d.from, d.to);
    else { e = yield* arrived(d.path, 0, Math.min(LONGEST, d.long || LONGEST)); f = trimmed(e, d.least || -54); yield 5; outlet(0, "learned", k, ...f.shots.map(s => "_" + s)); m = [Math.floor(f.from * e.rate), Math.min(e.x[0].length, Math.ceil((f.to + 1.5) * e.rate))]; e.x = e.x.map(c => c.slice(m[0], m[1])); }
    const rate = own(), h = d.p ? rooms[d.p] : null; if (h) yield* give("bx.r" + k, yield* space.recorded(e.x.map(c => c.slice()), e.rate, rate, Object.assign({}, h.s, d.shots ? {} : { tune: 0 }), h.h));
    else { const x = e.x.map(c => c.slice()), n = x[0].length, i0 = Math.min(0.03 * e.rate, n / 2), o0 = Math.min(1.2 * e.rate, n / 2), F = e.rate / rate; x.forEach(c => { for (let i = 0; i < n; i++) c[i] *= Math.min(1, i / i0, (n - i) / o0); }); yield; yield* give("bx.r" + k, x.map(c => fit(c, F))); }
    outlet(0, "sound", k); yield 10; yield* dyadsOf(k, e, d.shots && h && h.s.tune ? Math.pow(2, h.s.tune / 1200) : 1); yield 5; if (!d.shots && !d.uncut) return; const parts = d.shots ? d.parts : [null], list = []; letGo(k);
    for (const p of parts) { if (p) e = yield* arrived(p[2] || d.path, p[0], p[1]); const r = yield* cut(e, k); if (!r) break; list.push(...r); }
    outlet(0, "slices", k, ...list.map(s => "_" + s.map(v => Math.round(v * 1000) / 1000).join("/")));
}
function* dyadsOf(k, e, move) {                                                                    // where every dyad of a recording begins, and its twelve strongest partials
    const q = Math.max(1, Math.round(e.rate / 12000)), n = Math.floor(e.x[0].length / q), r = e.rate / q, x = new Float32Array(n), two = e.x.length > 1; for (let i = 0; i < n; i++) { let v = 0; for (let j = 0; j < q; j++) v += e.x[0][i * q + j] + (two ? e.x[1][i * q + j] : 0); x[i] = v / q / (two ? 2 : 1); } yield 2;
    let t = 0; const at = [], out = [], ear_ = dyads.make(() => at.push(Math.max(0, t - 0.35))); for (let i = 0; i < n; i += 6000) { t = i / r; ear_.hear(x.subarray(i, Math.min(n, i + 6000)), r); yield 2; } if (!at.length) at.push(0); at[0] = 0;
    for (let i = 0; i < at.length; i++) { const g = tones.partials(x.subarray(Math.floor(at[i] * r), Math.floor(Math.min(i + 1 < at.length ? at[i + 1] : n / r, at[i] + 5) * r)), r, 140, 12, 0.002); let s, c = 0; do { s = g.next(); if (++c % 4 === 0) yield 2; } while (!s.done); if (s.value.length) out.push([at[i] / move, ...s.value.slice(0, 12).map(o => o[0] * move).sort((a, b) => a - b)]); }
    outlet(0, "dyads", k, ...out.map(l => "_" + l.map(v => Math.round(v * 100) / 100).join("/")));
}
function fit(x, F) { if (F === 1) return x; const len = Math.floor(x.length / F), y = new Float32Array(len); for (let i = 0; i < len; i++) { const t = i * F, j = Math.floor(t); y[i] = x[j] + ((x[j + 1] || 0) - x[j]) * (t - j); } return y; }
function letGo(k) { used = used.filter(u => u.k !== k); }
function gapFor(len) { let at = 0; for (const u of used.slice().sort((a, b) => a.from - b.from)) { if (u.from - at >= len) return at; at = Math.max(at, u.to); } return at + len > MOST ? -1 : at; }          // the first free seconds
function* cut(e, k) {                                                                              // one phrase to the end of buffer~ bx.frag, cut and measured by FluCoMa
    let b = new Buffer("bx.frag"); if (b.framecount() < MOST * own() * 0.99) { b.send("sizeinsamps", MOST * own(), 2); yield 80; b = new Buffer("bx.frag"); } const fr = b.framecount() / b.length() * 1000, F = e.rate / fr, L = fit(e.x[0], F), R = e.x[1] ? fit(e.x[1], F) : L, n = L.length; const at = gapFor(n / fr); if (at < 0) return null; used.push({ k: k, from: at, to: at + n / fr });
    const k0 = Math.round(at * fr), m = new Float32Array(n); for (let i = 0; i < n; i++) m[i] = (L[i] + R[i]) / 2; yield 2;
    for (let c = 0; c < 2; c++) for (let i = 0; i < n; i += 8192) { b.poke(c + 1, k0 + i, Array.from((c ? R : L).subarray(i, Math.min(n, i + 8192)))); if (i % 131072 === 0) yield 2; }
    slices.write("cut", m, fr); yield 20; done_ = 0; outlet(1, "bang"); for (let i = 0; i < 800 && !done_; i++) yield 15; if (!done_) throw "FluCoMa did not answer"; return slices.measured("cut", n / fr).map(s => [at + s.at, n / fr - s.at, s.loud, s.pitch, s.bright]);
}
function next() {
    if (!work) { if (!line.length) { outlet(0, "idle"); return; } const w = line.shift(); work = { k: w[1], what: w[0], g: w[0] === "place" ? placeOf(w[1], w[2]) : soundOf(w[1], w[2]) }; }
    try { const r = work.g.next(); if (r.done) { work = null; step_.schedule(10); } else step_.schedule(r.value || 5); } catch (e) { const w = work; work = null; outlet(0, w.what === "place" ? "noplace" : "failed", w.k, String(e)); step_.schedule(10); }
}
function anything(...a) {
    if (messagename === "place" || messagename === "sound") { if (a[0] === "try") { line = line.filter(w => w[1] !== "try"); if (work && work.k === "try") work = null; } line[a[0] === "try" ? "unshift" : "push"]([messagename, a[0], JSON.parse(String(a[1]))]); if (!work) { step_.cancel(); step_.schedule(5); } } else if (messagename === "arrived_") here_ = 1; else if (messagename === "measured_") done_ = 1;
    else if (messagename === "drop") { line = line.filter(w => w[0] !== "sound" || w[1] !== a[0]); if (work && work.what === "sound" && work.k === a[0]) { work = null; step_.cancel(); step_.schedule(10); } }
    else if (messagename === "free") letGo(a[0]);
    else if (messagename === "clear") { line = []; work = null; used = []; step_.cancel(); }
}
function notifydeleted() { step_.cancel(); }
