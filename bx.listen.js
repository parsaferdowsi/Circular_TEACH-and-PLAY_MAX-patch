// bx.listen.js  -  finds the phrases in a recording and says which of them are the same.
// Pure calculation: no Max objects in here, so any patch can use it.      const ear = require("bx.listen.js");
// A sound is a mono Float32Array at a low rate (about 12000 samples a second; more is not needed).
// It knows nothing about the piece: no scale, no tuning, no list of notes.
const N = 4096, SIN = new Float64Array(N), COS = new Float64Array(N), LOW = 65, PER = 36, BINS = 5 * PER, SHOTS = 24;      // pitch is measured in thirds of a semitone, five octaves from 65 Hz
for (let i = 0; i < N; i++) { SIN[i] = Math.sin(2 * Math.PI * i / N); COS[i] = Math.cos(2 * Math.PI * i / N); }
const NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];

function spectrum(x, rate, t) {
    const re = new Float64Array(N), im = new Float64Array(N), o = Math.round(t * rate) - N / 2, m = new Float64Array(N / 2); for (let i = 0; i < N; i++) re[i] = (x[o + i] || 0) * (0.5 - 0.5 * COS[i]);
    for (let i = 1, j = 0; i < N; i++) { let b = N >> 1; for (; j & b; b >>= 1) j ^= b; j ^= b; if (i < j) { const v = re[i]; re[i] = re[j]; re[j] = v; } }
    for (let l = 2; l <= N; l <<= 1) { const h = l >> 1, s = N / l; for (let i = 0; i < N; i += l) for (let k = 0; k < h; k++) { const c = COS[k * s], d = -SIN[k * s], a = i + k, e = a + h, u = re[e] * c - im[e] * d, v = re[e] * d + im[e] * c; re[e] = re[a] - u; im[e] = im[a] - v; re[a] += u; im[a] += v; } }
    for (let i = 0; i < N / 2; i++) m[i] = Math.hypot(re[i], im[i]); return m;
}
// how loud, every step seconds, in dB
function loudness(x, rate, step) { const h = Math.round(step * rate), out = []; for (let i = 0; i + h <= x.length; i += h) { let e = 0; for (let k = 0; k < h; k++) e += x[i + k] * x[i + k]; out.push(10 * Math.log10(e / h + 1e-12)); } return out; }
// phrases: sound between silences. db: loudness every step seconds
function phrases(db, step, gap = 1.5) {
    const s = db.slice().sort((a, b) => a - b), floor = s[Math.floor(s.length * 0.1)], top = s[Math.floor(s.length * 0.98)], open = floor + (top - floor) * 0.45, close = floor + (top - floor) * 0.22, out = []; let on = -1, last = 0;
    for (let i = 0; i <= db.length; i++) {
        const v = i < db.length ? db[i] : -200;
        if (on < 0) { if (v > open) { on = i; while (on > 0 && db[on - 1] > close && i - on < 4 / step) on--; last = i; } }
        else if (v > close) last = i; else if ((i - last) * step >= gap || i === db.length) { out.push([on * step, (last + 1) * step]); on = -1; }
    }
    return out.filter(p => p[1] - p[0] > 1);
}
// the fingerprint of a phrase: SHOTS moments, spread over its length; v: how strong every pitch is, l: how loud
function fingerprint(x, rate, from, to) {
    const out = []; for (let k = 0; k < SHOTS; k++) {
        const m = spectrum(x, rate, from + (to - from) * (k + 0.5) / SHOTS), b = new Float64Array(BINS + 2), v = new Float64Array(BINS); let e = 0;
        for (let j = Math.ceil(LOW * N / rate); j < N / 2; j++) { const q = Math.log2(j * rate / N / LOW) * PER, i = Math.floor(q), w = q - i; if (i >= BINS) break; b[i + 1] += m[j] * (1 - w); if (i + 2 < BINS + 2) b[i + 2] += m[j] * w; }
        for (let i = 0; i < BINS; i++) { v[i] = Math.sqrt((b[i] + 2 * b[i + 1] + (b[i + 2] || 0)) / 4); e += v[i] * v[i]; } e = Math.sqrt(e) + 1e-9; for (let i = 0; i < BINS; i++) v[i] /= e; out.push({ v: v, l: e });
    } return out;
}
// how different two phrases are: 0 the same, 1 nothing in common. One may be faster or slower than the other
function difference(A, B) {
    const n = SHOTS, free = 7, sum = [], many = []; for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) {
        const at = i * n + j; if (Math.abs(i - j) > free) { sum[at] = 1e9; many[at] = 1; continue; }
        const a = A[i].v, b = B[j].v, w = Math.sqrt(A[i].l * B[j].l); let s = 0; for (let k = 0; k < BINS; k++) s += a[k] * b[k];
        let p = -1; if (i && j) p = at - n - 1; if (i && (p < 0 || sum[at - n] < sum[p])) p = at - n; if (j && (p < 0 || sum[at - 1] < sum[p])) p = at - 1;
        sum[at] = (p < 0 ? 0 : sum[p]) + (1 - s) * w; many[at] = (p < 0 ? 0 : many[p]) + w;
    } return Math.max(0, Math.min(1, sum[n * n - 1] / many[n * n - 1]));
}
// groups of phrases that are the same. far[i][j]: difference; limit: largest difference inside a group. Gives a group number for every phrase
function groups(far, limit) {
    let g = far.map((_, i) => [i]); const between = (a, b) => { let s = 0; a.forEach(i => b.forEach(j => { s += i > j ? far[i][j] : far[j][i]; })); return s / a.length / b.length; };
    const d = g.map((a, i) => g.map((b, j) => j < i ? between(a, b) : 9));
    for (;;) { let best = limit, p = -1, q = -1; for (let i = 0; i < g.length; i++) if (g[i]) for (let j = 0; j < i; j++) if (g[j] && d[i][j] < best) { best = d[i][j]; p = i; q = j; } if (p < 0) break;
        const a = g[q].length, b = g[p].length; for (let k = 0; k < g.length; k++) if (g[k] && k !== p && k !== q) { const u = d[Math.max(k, q)][Math.min(k, q)], v = d[Math.max(k, p)][Math.min(k, p)]; d[Math.max(k, q)][Math.min(k, q)] = (u * a + v * b) / (a + b); } g[q] = g[q].concat(g[p]); g[p] = null; }
    const out = []; g.filter(a => a).sort((a, b) => Math.min(...a) - Math.min(...b)).forEach((a, k) => a.forEach(i => { out[i] = k; })); return out;
}
// the strongest notes, low to high (a note an octave above another counts as its overtone), as names with their distance from the piano note in cents
function notes(x, rate, from, to) {
    const all = [], n = Math.min(60, Math.max(4, Math.round((to - from) / 0.25))); let top = 0, sum = 0;
    for (let k = 0; k < n; k++) { const m = spectrum(x, rate, from + (to - from) * (k + 0.5) / n), pk = []; let big = 0; for (let j = Math.ceil(60 * N / rate); j < Math.min(N / 2 - 1, 2100 * N / rate); j++) { if (m[j] > big) big = m[j]; if (m[j] > m[j - 1] && m[j] >= m[j + 1]) { const a = Math.log(m[j - 1] + 1e-12), b = Math.log(m[j] + 1e-12), c = Math.log(m[j + 1] + 1e-12); pk.push([(j + 0.5 * (a - c) / (a - 2 * b + c - 1e-12)) * rate / N, m[j]]); } }
        const yes = []; pk.filter(p => p[1] > big * 0.2).forEach(p => { if (!yes.some(q => { const r = p[0] / q[0], h = Math.round(r); return h > 1 && Math.abs(1200 * Math.log2(r / h)) < 40; })) yes.push(p); }); top = Math.max(top, big); all.push([big, yes]); }
    const list = []; all.forEach(([big, yes]) => { if (big < top * 0.1) return; const w = Math.sqrt(big / top); sum += w; yes.forEach(p => { const c = 6900 + 1200 * Math.log2(p[0] / 440), o = list.find(q => Math.abs(q.c / q.w - c) < 45); const v = w * p[1] / big; if (o) { o.c += c * v; o.w += v; } else list.push({ c: c * v, w: v }); }); });
    const most = Math.max(...list.map(e => e.w)), strong = list.filter(q => q.w > most * 0.13).map(q => ({ c: q.c / q.w, w: q.w })).sort((a, b) => a.c - b.c), over = [1200, 1902, 2400, 2786, 3102];
    return strong.filter((q, i) => !strong.slice(0, i).some(o => o.w > q.w * 0.25 && over.some(v => Math.abs(q.c - o.c - v) < 50))).map(q => q.c).map(c => { const m = Math.round(c / 100), r = Math.round(c - m * 100); return NAMES[m % 12] + (Math.floor(m / 12) - 1) + (Math.abs(r) < 15 ? "" : r > 0 ? "+" + r : "" + r); });
}
// where the weight of the sound lies, in Hz
function brightness(x, rate, from, to) { let a = 0, b = 0; for (let i = Math.max(1, Math.round(from * rate)); i < Math.min(x.length, to * rate); i++) { const d = x[i] - x[i - 1]; a += d * d; b += x[i] * x[i]; } return rate / Math.PI * Math.asin(Math.min(1, Math.sqrt(a / (b + 1e-20)) / 2)); }
exports.loudness = loudness; exports.phrases = phrases; exports.fingerprint = fingerprint; exports.difference = difference; exports.groups = groups; exports.notes = notes; exports.brightness = brightness;
