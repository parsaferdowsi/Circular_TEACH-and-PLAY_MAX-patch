// bx.phrases.js  -  finds the phrases of a file and compares them. The calculation is in bx.listen.js.
// in: find <file>   stop   arrived_ (from buffer~ bx.whole)       out 1: to buffer~ bx.whole     out 2: for the brain: hearing <percent>   phrases <n> (they are in dict bx.found)   nophrases
// The file is in memory only while the patch listens to it.
inlets = 1; outlets = 2;
const ear = require("bx.listen.js"), STEP = 0.05, step_ = new Task(next, this); let work = null, here_ = 0;
function* whole(path) {
    here_ = 0; outlet(0, "replace", path); for (let i = 0; i < 2400 && !here_; i++) yield 25; if (!here_) return 0; yield 20;
    const b = new Buffer("bx.whole"), N = b.framecount(); if (N < 1000) return 0; const sr = N / b.length() * 1000, k = Math.max(1, Math.round(sr / 12000)), r = sr / k, ch = Math.min(2, b.channelcount()), x = new Float32Array(Math.floor(N / k) + 1), n = 8160 - 8160 % k; let o = 0, t = Date.now();
    for (let at = 0; at < N; at += n) {                                                             // every k samples become one
        const m = Math.min(n, N - at), c = Math.floor(m / k); for (let q = 1; q <= ch; q++) { let d = b.peek(q, at, m); if (typeof d === "number") d = [d]; for (let i = 0; i < c; i++) { let v = 0; for (let j = 0; j < k; j++) v += d[i * k + j]; x[o + i] += v / k / ch; } } o += c;
        if (Date.now() - t > 25) { outlet(1, "hearing", Math.floor(80 * at / N)); yield 5; t = Date.now(); }
    }
    const secs = N / sr, spans = ear.phrases(ear.loudness(x, r, STEP), STEP), prints = [], list = []; b.send("sizeinsamps", 16, 2); yield 5;
    for (const s of spans) { const q = ear.fingerprint(x, r, s[0], s[1]); list.push({ from: +s[0].toFixed(2), to: +s[1].toFixed(2), far: prints.map(p => Math.round(1000 * ear.difference(q, p))).concat(0).join(" ") }); prints.push(q); outlet(1, "hearing", 80 + Math.floor(20 * list.length / spans.length)); yield 5; }          // far: how different from the phrases before it, in thousandths
    if (list.length) new Dict("bx.found").parse(JSON.stringify({ seconds: +secs.toFixed(2), alike: 95, phrases: list })); return list.length;
}
function next() { if (!work) return; const r = work.next(); if (!r.done) { step_.schedule(r.value); return; } work = null; if (r.value) outlet(1, "phrases", r.value); else outlet(1, "nophrases"); }
function anything(...a) { if (messagename === "find") { step_.cancel(); work = whole(String(a[0])); step_.schedule(5); } else if (messagename === "stop") { if (work) { work = null; step_.cancel(); outlet(0, "sizeinsamps", 16, 2); } } else if (messagename === "arrived_") here_ = 1; }
function notifydeleted() { step_.cancel(); }
