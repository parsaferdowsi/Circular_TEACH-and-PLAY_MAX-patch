// bx.space.js  -  the calculation of the rooms.
// Makes the two layers of a sample again from its settings: the recorded part in its room, and the ambient sound in that room.
//     const s = require("bx.space.js");   s.response(settings, rate)   s.cleaned(channels, from, rate)
//     s.recorded(channels, from, rate, settings, response)   s.place(channels, from, rate, settings, response)      both give a generator: call next() until it is done
const C = 343, BANDS = [125, 250, 500, 1000, 2000, 4000], LONG = 262144, MOST = 12;      // MOST: the longest echo, in seconds
let rate = 48000, room = [12, 20, 6, 1.8, 0, 4], grains = null, grainRate = 0;

let turns = [], turnsFor = 0;
function fft(re, im, back) {                              // it keeps its table: new memory for every block is too much for Max
    const n = re.length; if (turnsFor !== n) { turnsFor = n; turns = [new Float64Array(n / 2), new Float64Array(n / 2)]; for (let k = 0; k < n / 2; k++) { turns[0][k] = Math.cos(2 * Math.PI * k / n); turns[1][k] = Math.sin(2 * Math.PI * k / n); } }
    const C_ = turns[0], S_ = turns[1], sg = back ? 1 : -1; for (let i = 1, j = 0; i < n; i++) { let b = n >> 1; for (; j & b; b >>= 1) j ^= b; j ^= b; if (i < j) { let t = re[i]; re[i] = re[j]; re[j] = t; t = im[i]; im[i] = im[j]; im[j] = t; } }
    for (let s = 2; s <= n; s <<= 1) { const h = s >> 1, d = n / s; for (let i = 0; i < n; i += s) for (let k = 0; k < h; k++) { const p = i + k, q = p + h, wr = C_[k * d], wi = sg * S_[k * d], x = re[q] * wr - im[q] * wi, y = re[q] * wi + im[q] * wr; re[q] = re[p] - x; im[q] = im[p] - y; re[p] += x; im[p] += y; } }
    if (back) for (let i = 0; i < n; i++) { re[i] /= n; im[i] /= n; }
}
function dice(seed) { let s = seed * 7919 + 13; return () => { let a = 0; for (let i = 0; i < 4; i++) { s = (s * 16807) % 2147483647; a += s / 2147483647; } return (a - 2) * 1.732; }; }
function share(f, b) { const x = Math.log2(Math.max(f, 1) / BANDS[b]); if ((b === 0 && x < 0) || (b === 5 && x > 0)) return 1; return Math.abs(x) >= 1 ? 0 : Math.cos(x * Math.PI / 2); }
function noise() {                                       // noise in six bands, made once
    if (grains && grainRate === rate) return grains; grainRate = rate; grains = [];
    for (let b = 0; b < 6; b++) {
        const one = dice(31 + b), two = dice(531 + b), re = new Float64Array(LONG), im = new Float64Array(LONG); for (let i = 0; i < LONG; i++) { re[i] = one(); im[i] = two(); }
        fft(re, im); for (let i = 0; i < LONG; i++) { const w = share(Math.min(i, LONG - i) * rate / LONG, b); re[i] *= w; im[i] *= w; } fft(re, im, 1); grains.push([re, im]);
    }
    return grains;
}
// how long the echo is in every band: a dark room keeps the low sounds, a bright one the high sounds
function echoes() { return [1.1, 1.05, 1, 1, 0.9, 0.75].map((k, b) => Math.max(0.05, Math.min(MOST, room[3] * k * Math.pow(2, room[4] / 100 * (b - 2.5) / 2.5)))); }

function calculate() {
    const [W, L, H] = room, T = echoes(), V = W * L * H, S = 2 * (W * L + W * H + L * H), n = Math.round(Math.min(MOST, Math.max(...T) * 1.05 + 0.1) * rate), out = [new Float32Array(n), new Float32Array(n)], g = noise();
    // the reverberation: noise that dies away in every band with its own time
    const t0 = Math.round(Math.max(0.004, Math.min(0.05, 4 * V / S / C)) * rate), t1 = 3 * t0;                  // the first echoes need the time to the walls
    for (let b = 0; b < 6; b++) {
        const re = g[b][0], im = g[b][1], A = Math.sqrt(13.8 / (rate * 0.0032 * V * 2)), k = Math.exp(-6.91 / (T[b] * rate)); let env = A * Math.pow(k, t0);
        for (let i = t0; i < n; i++) { const c = (i + b * 1301) % LONG, w = env * (i < t1 ? (i - t0) / (t1 - t0) : 1) * (i > n - 2000 ? (n - i) / 2000 : 1); env *= k; out[0][i] += re[c] * w; out[1][i] += im[c] * w; }
    }
    // the direct sound, and its mirror images behind walls, floor and ceiling
    const D = Math.max(0.3, Math.min(room[5], L - 0.6)), low = v => Math.max(0.2, Math.min(H - 0.2, v)), p = [W * 0.46, Math.max(0.3, Math.min(L * 0.25, (L - D) / 2)), low(1.2)], dim = [W, L, H], back = Math.sqrt(Math.exp(-0.161 * V / (S * T[3])));
    [-0.15, 0.15].forEach((off, c) => {
        const m = [W / 2 + off, p[1] + D, low(1.6)];
        for (let i = -3; i <= 3; i++) for (let j = -3; j <= 3; j++) for (let k = -3; k <= 3; k++) {
            const o = Math.abs(i) + Math.abs(j) + Math.abs(k); if (o > 3) continue;
            const at = [i, j, k].map((q, d) => (q % 2 ? dim[d] - p[d] : p[d]) + q * dim[d]), d = Math.max(0.3, Math.hypot(at[0] - m[0], at[1] - m[1], at[2] - m[2]));
            const t = Math.max(0, (d - D) / C * rate), q = Math.floor(t), f = t - q, a = Math.pow(back, o) / d; if (q + 1 < n) { out[c][q] += a * (1 - f); out[c][q + 1] += a * f; }                    // the direct sound comes without delay
        }
    });
    return out;
}
function power(x) { let e = 0; for (let i = 0; i < x.length; i++) e += x[i] * x[i]; return e; }
function level(chans) { const g = 1 / Math.sqrt((power(chans[0]) + power(chans[1])) / 2 + 1e-20); chans.forEach(x => { for (let i = 0; i < x.length; i++) x[i] *= g; }); return chans; }       // every room equally loud
function resample(x, from) { if (from === rate) return x; const k = from / rate, n = Math.floor(x.length / k), y = new Float32Array(n); for (let i = 0; i < n; i++) { const t = i * k, j = Math.floor(t); y[i] = x[j] + ((x[j + 1] || 0) - x[j]) * (t - j); } return y; }
function trimmed(chans) { let top = 0, i, n = chans[0].length; chans.forEach(x => { for (let k = 0; k < n; k++) top = Math.max(top, Math.abs(x[k])); }); for (i = 0; i < n && chans.every(x => Math.abs(x[i]) < top * 0.05); i++); i = Math.max(0, i - 24); return chans.map(x => x.slice(i, i + MOST * rate)); }
function other(x) { const n = x.length; let a = x; [0.0031, 0.0077].forEach(s => { const k = Math.round(s * rate), z = new Float32Array(n); for (let i = 0; i < n; i++) z[i] = -0.6 * a[i] + (i >= k ? a[i - k] + 0.6 * z[i - k] : 0); a = z; }); return a; }      // the right side of a mono file

function response(s, r) { rate = r; room = [s.width, s.length, s.height, s.echo, s.tone, s.distance]; return level(calculate()); }
function cleaned(chans, from, r) { rate = r; const o = trimmed(chans.map(x => resample(x, from))); if (o.length < 2) o.push(other(o[0])); return level(o); }
function stereo(c) { return c.length > 1 ? [c[0], c[1]] : [c[0], c[0]]; }
function stretched(x, k) { const n = Math.floor(x.length / k), y = new Float32Array(n); for (let i = 0; i < n; i++) { const t = i * k, j = Math.floor(t); y[i] = x[j] + ((x[j + 1] || 0) - x[j]) * (t - j); } return y; }
function dB(v) { return v <= -69 ? 0 : Math.pow(10, v / 20); }
// left through the left response, right through the right one, block by block. round: the end runs into the beginning (for a loop)
function* inRoom(x, h, round) {
    const n = x[0].length, m = h[0].length, len = round ? n : n + m, out = [new Float32Array(len), new Float32Array(len)]; let F = 65536; while (F < 3 * m) F *= 2; const step = F - m, hr = new Float64Array(F), hi = new Float64Array(F), re = new Float64Array(F), im = new Float64Array(F), yr = new Float64Array(F), yi = new Float64Array(F);
    hr.set(h[0]); hi.set(h[1]); fft(hr, hi); yield;
    for (let a = 0; a < n; a += step) {
        re.fill(0); im.fill(0); const e = Math.min(step, n - a); for (let i = 0; i < e; i++) { re[i] = x[0][a + i]; im[i] = x[1][a + i]; } fft(re, im);
        for (let k = 0; k < F; k++) {
            const q = (F - k) % F, lr = (re[k] + re[q]) / 2, li = (im[k] - im[q]) / 2, rr = (im[k] + im[q]) / 2, ri = (re[q] - re[k]) / 2, ar = (hr[k] + hr[q]) / 2, ai = (hi[k] - hi[q]) / 2, br = (hi[k] + hi[q]) / 2, bi = (hr[q] - hr[k]) / 2;
            const Lr = lr * ar - li * ai, Li = lr * ai + li * ar, Rr = rr * br - ri * bi, Ri = rr * bi + ri * br; yr[k] = Lr - Ri; yi[k] = Li + Rr;
        }
        fft(yr, yi, 1); for (let i = 0; i < e + m; i++) { let t = a + i; if (round) t %= n; else if (t >= len) break; out[0][t] += yr[i]; out[1][t] += yi[i]; } yield;
    }
    return out;
}
function* recorded(chans, from, r, s, h) {
    const k = from / r * Math.pow(2, s.tune / 1200), g = dB(s.exclevel || 0), x = stereo(chans).map(c => stretched(c, k)), n = x[0].length, fi = Math.min(0.1 * r, n / 2), fo = Math.min(1.5 * r, n / 2), a = s.amount / 100 * Math.PI / 2;
    x.forEach(c => { for (let i = 0; i < n; i++) c[i] *= g * Math.min(1, i / fi, (n - i) / fo); }); yield; const w = yield* inRoom(x, h, false);
    w.forEach((c, q) => { const d = Math.cos(a), e = Math.sin(a); for (let i = 0; i < c.length; i++) c[i] = c[i] * e + (i < n ? x[q][i] * d : 0); }); return w;
}
function* place(chans, from, r, s, h) {
    let x = stereo(chans).map(c => stretched(c, from / r)); const f = Math.round(Math.min(0.5 * r, x[0].length / 4)), n = x[0].length - f, g = dB(s.amblevel), p = Math.exp(-2 * Math.PI * Math.min(s.ambhigh, r * 0.45) / r), a = s.ambroom / 100 * Math.PI / 2;
    x = x.map(c => { const o = new Float32Array(n); let y = 0; for (let i = 0; i < c.length; i++) { y = c[i] * (1 - p) + y * p; c[i] = y * g; } for (let i = 0; i < n; i++) { const u = i < f ? i / f : 1; o[i] = i < f ? c[i] * Math.sqrt(u) + c[n + i] * Math.sqrt(1 - u) : c[i]; } return o; }); yield; if (!a) return x;      // the end is mixed into the beginning
    const w = yield* inRoom(x, h, true); w.forEach((c, q) => { const d = Math.cos(a), e = Math.sin(a); for (let i = 0; i < n; i++) c[i] = c[i] * e + x[q][i] * d; }); return w;
}
exports.response = response; exports.cleaned = cleaned; exports.recorded = recorded; exports.place = place;
