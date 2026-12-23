// bx.dyads.js  -  hears when you play new notes: every dyad (or note, or chord) is one step. Pure logic: no Max objects in here.
// It compares the notes that you STRIKE, not the notes that still ring. The same notes again and again (riz) are one dyad; after a silence the next stroke is a new one.
// const d = make(happens);   d.hear(x, rate)   the next piece of your sound, about 12000 samples a second     d.stop()     happens(number of the dyad since the beginning, seconds that it took to notice)
const N = 2048, HOP = 512, LOW = 180, PER = 24, BINS = 3 * PER, COS = new Float64Array(N), SIN = new Float64Array(N); for (let i = 0; i < N; i++) { COS[i] = Math.cos(2 * Math.PI * i / N); SIN[i] = Math.sin(2 * Math.PI * i / N); }
function spectrum(x) {
    const re = new Float64Array(N), im = new Float64Array(N); for (let i = 0; i < N; i++) re[i] = x[i] * (0.5 - 0.5 * COS[i]);
    for (let i = 1, j = 0; i < N; i++) { let b = N >> 1; for (; j & b; b >>= 1) j ^= b; j ^= b; if (i < j) { const v = re[i]; re[i] = re[j]; re[j] = v; } }
    for (let l = 2; l <= N; l <<= 1) { const h = l >> 1, s = N / l; for (let i = 0; i < N; i += l) for (let k = 0; k < h; k++) { const c = COS[k * s], d = -SIN[k * s], a = i + k, e = a + h, u = re[e] * c - im[e] * d, v = re[e] * d + im[e] * c; re[e] = re[a] - u; im[e] = im[a] - v; re[a] += u; im[a] += v; } }
    return re.map((v, i) => i < N / 2 ? Math.hypot(v, im[i]) : 0);
}
function alike(a, b) { let s = 0, p = 0, q = 0; for (let i = 0; i < BINS; i++) { s += a[i] * b[i]; p += a[i] * a[i]; q += b[i] * b[i]; } return p && q ? s / Math.sqrt(p * q) : 0; }
exports.make = function (happens, o = {}) {
    let LIMIT = o.limit || 0.62; const MANY = o.many || 7, WINDOW = o.window || 7, QUIET = o.quiet || 0.7, FLOOR = o.floor === undefined ? 0.1 : o.floor, POWER = o.power || 0.7, WEAK = o.weak || 0.15;          // weak: faint strokes at the end of a phrase are not a new dyad
   
    let rest = new Float32Array(0), old = [], struck = [], ref = null, odd = 0, quiet = 9, top = 0, n = 0, age = 0;
    function frame(m, rate) {
        const v = new Float64Array(BINS), h = HOP / rate; let e = 0;
        if (old.length > 1) for (let k = Math.ceil(LOW * N / rate); k < N / 2; k++) { const q = Math.log2(k * rate / N / LOW) * PER, i = Math.floor(q); if (i >= BINS - 1) break; const d = m[k] - old[0][k]; if (d > 0) { v[i] += d * (1 - q + i); v[i + 1] += d * (q - i); e += d; } }
        old.push(m); if (old.length > 2) old.shift(); struck.push(v); if (struck.length > WINDOW) struck.shift(); top = Math.max(top * Math.pow(0.5, h / (o.fade || 4)), e); age += h;
        const loud = e > top * 0.06 && e > (o.least || 0.4); if (!loud) { quiet += h; if (quiet < QUIET) return; ref = null; odd = 0; return; }
        const s = new Float64Array(BINS); struck.forEach(q => { for (let i = 0; i < BINS; i++) s[i] += q[i]; }); let big = 0; for (let i = 0; i < BINS; i++) big = Math.max(big, s[i]); for (let i = 0; i < BINS; i++) s[i] = Math.pow(Math.max(0, s[i] / big - FLOOR), POWER);          // only the notes that are clearly struck
        if (quiet >= QUIET || !ref) { ref = s; struck = [v]; quiet = 0; odd = 0; age = 0; n++; happens(n, h); return; } quiet = 0;
        if (age < 0.35) { ref = s; return; }                                                          // the first moments only teach what the dyad is
        if (alike(s, ref) < LIMIT) { if (e > top * WEAK) odd++; if (odd >= MANY && age > 0.6) { ref = s; struck = struck.slice(-2); odd = 0; age = 0; n++; happens(n, MANY * h); } }
        else { odd = 0; const w = Math.min(0.08, h / age); for (let i = 0; i < BINS; i++) ref[i] += (s[i] - ref[i]) * w; }
    }
    return {
        hear(x, rate) { const y = new Float32Array(rest.length + x.length); y.set(rest); y.set(x, rest.length); let a = 0; for (; a + N <= y.length; a += HOP) frame(spectrum(y.subarray(a, a + N)), rate); rest = y.slice(a); },
        stop() { rest = new Float32Array(0); old = []; struck = []; ref = null; odd = 0; quiet = 9; top = 0; }, limit: v => { LIMIT = v; }, count: () => n, frame: frame
    };
};
exports.alike = alike; exports.spectrum = spectrum; exports.N = N; exports.HOP = HOP;
