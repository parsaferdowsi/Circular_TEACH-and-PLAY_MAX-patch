// bx.mind.js  -  hears which box you play. Pure logic: no Max objects in here.
//     const m = require("bx.mind.js").make(settings, event);      m.takes([{ box, shots }])     shots: the fingerprint of a take (lines of text)
//     m.loud(time, dB)      ten times a second           m.hear(time, sound, rate)      five times a second, the last third of a second as a mono Float32Array
// event(what, box, seconds) is called with:   phrase   maybe   sure   lost   end
// What you have played so far is compared with every take. A box is sure when it is alike enough, and clearly more alike than every other box.
const N = 4096, LOW = 65, PER = 36, BINS = 5 * PER, COS = new Float64Array(N), SIN = new Float64Array(N);          // the same pitch steps as in bx.listen.js: thirds of a semitone
for (let i = 0; i < N; i++) { COS[i] = Math.cos(2 * Math.PI * i / N); SIN[i] = Math.sin(2 * Math.PI * i / N); }
function moment(x, rate) {                                                                             // how strong every pitch is, now
    const re = new Float64Array(N), im = new Float64Array(N), b = new Float64Array(BINS + 2), v = new Float64Array(BINS), o = x.length - N; for (let i = 0; i < N; i++) re[i] = (x[o + i] || 0) * (0.5 - 0.5 * COS[i]);
    for (let i = 1, j = 0; i < N; i++) { let k = N >> 1; for (; j & k; k >>= 1) j ^= k; j ^= k; if (i < j) { const t = re[i]; re[i] = re[j]; re[j] = t; } }
    for (let l = 2; l <= N; l <<= 1) { const h = l >> 1, s = N / l; for (let i = 0; i < N; i += l) for (let k = 0; k < h; k++) { const c = COS[k * s], d = -SIN[k * s], a = i + k, e = a + h, p = re[e] * c - im[e] * d, q = re[e] * d + im[e] * c; re[e] = re[a] - p; im[e] = im[a] - q; re[a] += p; im[a] += q; } }
    for (let j = Math.ceil(LOW * N / rate); j < N / 2; j++) { const q = Math.log2(j * rate / N / LOW) * PER, i = Math.floor(q), w = q - i, m = Math.hypot(re[j], im[j]); if (i >= BINS) break; b[i + 1] += m * (1 - w); if (i + 2 < BINS + 2) b[i + 2] += m * w; }
    let e = 0; for (let i = 0; i < BINS; i++) { v[i] = Math.sqrt((b[i] + 2 * b[i + 1] + (b[i + 2] || 0)) / 4); e += v[i] * v[i]; } e = Math.sqrt(e) + 1e-9; for (let i = 0; i < BINS; i++) v[i] /= e; return { v: v, l: e };
}
function unpack(lines, cents) {                                                                        // fingerprint text to numbers, moved by some cents
    const k = cents / 1200 * PER; return lines.map(t => { const a = Array.from(t, c => parseInt(c, 36)), v = a.map((_, i) => { const p = i - k, j = Math.floor(p), f = p - j; return (a[j] || 0) * (1 - f) + (a[j + 1] || 0) * f; }), e = Math.hypot(...v) || 1; return v.map(z => z / e); });
}
function make(set, event) {
    // set: threshold (dB), alike (%), stays (s), fades (s)
    const CLEAR = 1.6;                                                                                 // the second best box has to be this much worse
    let list = [], on = 0, over = 0, start = 0, top = -200, quiet = 0, loudest = 0, open = -1, sound = -1, who = -1, held = 0, first = -1, early = 0, wrong = 0, now = 0, low = -200, costs = {};
    const limit = () => (100 - set.alike) / 100 + 0.0005;
    function takes(l) { list = l.map(s => ({ box: s.box, shots: unpack(s.shots, 0), path: null, best: 9, at: 0, late: on })); }          // a take that arrives while you play waits for the next phrase
    function begin(t) { on = 1; start = t; top = -200; quiet = 0; loudest = 0; wrong = held = early = 0; open = sound = who = first = -1; costs = {}; list.forEach(s => { s.path = null; s.best = 9; s.at = 0; s.late = 0; }); event("phrase", -1, 0); }
    function finish() { on = 0; event("end", sound >= 0 ? sound : open, 0); open = sound = -1; over = 0; }
    function loud(t, d) {
        now = t; low = on ? d : Math.min(low + 0.3, d); over = d > set.threshold && d > low + 9 || over && d > set.threshold ? over + 1 : 0;              // a new phrase has to rise out of the last one
        if (!on) { if (over >= 3) begin(t); return; }
        top = Math.max(top - 0.05, d); quiet = d < Math.max(set.threshold - 6, top - 26) ? quiet + 1 : 0; if (quiet >= 8) finish();                                    // 0.8 s much softer than the loudest moment: you have stopped
    }
    function follow(s, f) {                                                                            // the best way through the take so far
        const M = s.shots.length, w = Math.sqrt(f.l / loudest), o = s.path, p = new Float64Array(M), q = new Float64Array(M); let b = 0;
        for (let j = 0; j < M; j++) {
            let c = 0, a = 1e9, n = 1; const v = s.shots[j]; for (let k = 0; k < BINS; k++) c += f.v[k] * v[k]; c = 1 - c;
            if (!o) { if (j < 2) { a = 0; n = 0; } } else { let r = 1e9; for (let u = 0; u <= 2 && u <= j; u++) { const e = o.p[j - u] / Math.max(o.q[j - u], 1e-6); if (e < r) { r = e; a = o.p[j - u]; n = o.q[j - u]; } } }
            p[j] = a * 0.97 + c * w; q[j] = n * 0.97 + w; if (p[j] / q[j] < p[b] / q[b]) b = j;
        }
        s.path = { p: p, q: q }; s.best = p[b] / q[b]; s.at = b / (M - 1);
    }
    function hear(t, x, rate) {
        if (!on || t - start < 0.15) return; const f = moment(x, rate); loudest = Math.max(loudest, f.l); costs = {};
        list.forEach(s => { if (s.late) return; follow(s, f); const c = costs[s.box]; if (!c || s.best < c.best) costs[s.box] = { best: s.best, at: s.at }; }); if (t - start < 0.7) return;
        const o = Object.keys(costs).map(Number).sort((a, b) => costs[a].best - costs[b].best); if (!o.length) return; const b = o[0], c = costs[b], next = o.length > 1 ? costs[o[1]].best / Math.max(c.best, 1e-6) : 9;
        if (sound < 0) {
            held = c.best < limit() && next >= CLEAR && c.at > 0.2 ? (who === b ? held + 1 : 1) : 0; who = b; if (held >= 3) { sound = open = b; wrong = 0; event("sure", b, 1.5); return; }
            early = c.best < limit() * 1.35 && next >= 1.25 && c.at > 0.1 ? (first === b ? early + 1 : 1) : 0; first = b; if (early >= 3 && open !== b) { open = b; event("maybe", b, 2.5); }
        } else { wrong = costs[sound] && costs[sound].best < Math.max(limit() * 1.75, 0.06) ? 0 : wrong + 1; if (wrong >= 6) { event("lost", sound, 2); open = sound = -1; wrong = held = early = 0; } }
    }
    function stop() { if (on) finish(); over = 0; }
    return { takes: takes, loud: loud, hear: hear, stop: stop, state: () => ({ on: on, open: open, sound: sound, since: on ? now - start : 0, costs: costs }) };
}
exports.make = make; exports.moment = moment; exports.unpack = unpack;
