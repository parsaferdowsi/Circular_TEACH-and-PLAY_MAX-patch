// bx.tones.js  -  the drone: which tones it holds. Pure logic: no Max objects in here.
// partials(x, rate)        a generator (one step at a time): the strongest partials of a sound, [[Hz, strength] ...], the strongest first
// pool(voices)             the tones that sound.   grow(list, n, most)   every tone knows its strength; n new ones come in; when it is full, tones that you have not played for a while leave
//                          shrink()   the youngest tone leaves      levels(most)   how loud every tone is now: [{ v, f, left, right }]
const SIZE = 8192, WIDE = 32768, CLOSE = 45, NEAR = 8;                                              // two tones closer than 45 cents or 8 Hz count as one: they would beat
const COS = new Float64Array(WIDE / 2), SIN = new Float64Array(WIDE / 2); for (let i = 0; i < WIDE / 2; i++) { COS[i] = Math.cos(2 * Math.PI * i / WIDE); SIN[i] = Math.sin(2 * Math.PI * i / WIDE); }
function fft(re, im) {
    const N = WIDE; for (let i = 1, j = 0; i < N; i++) { let b = N >> 1; for (; j & b; b >>= 1) j ^= b; j ^= b; if (i < j) { let t = re[i]; re[i] = re[j]; re[j] = t; t = im[i]; im[i] = im[j]; im[j] = t; } }
    for (let l = 2; l <= N; l <<= 1) { const h = l >> 1, s = N / l; for (let i = 0; i < N; i += l) for (let k = 0; k < h; k++) { const c = COS[k * s], d = -SIN[k * s], a = i + k, e = a + h, x = re[e] * c - im[e] * d, y = re[e] * d + im[e] * c; re[e] = re[a] - x; im[e] = im[a] - y; re[a] += x; im[a] += y; } }
}
function same(a, b) { return Math.abs(1200 * Math.log2(a / b)) < CLOSE || Math.abs(a - b) < NEAR; }
function* partials(x, rate, apart = CLOSE, most = 26, least = 0.012) {          // apart: cents. With riz, every partial has weaker neighbours; 140 leaves them out
    const P = new Float64Array(WIDE / 2 + 1), re = new Float64Array(WIDE), im = new Float64Array(WIDE), hop = Math.max(SIZE / 4, Math.floor(x.length / 60));
    for (let i = 0; i + SIZE <= x.length; i += hop) { re.fill(0); im.fill(0); for (let k = 0; k < SIZE; k++) re[k] = x[i + k] * (0.5 - 0.5 * Math.cos(2 * Math.PI * k / SIZE)); fft(re, im); for (let k = 0; k <= WIDE / 2; k++) P[k] += re[k] * re[k] + im[k] * im[k]; yield; }
    const pk = [], out = []; for (let k = Math.ceil(90 * WIDE / rate); k < Math.min(WIDE / 2, 3200 * WIDE / rate); k++) if (P[k] > P[k - 1] && P[k] >= P[k + 1]) pk.push(k); pk.sort((a, b) => P[b] - P[a]); if (!pk.length || P[pk[0]] <= 0) return [];
    for (const k of pk) { const a = Math.log(P[k - 1] + 1e-30), b = Math.log(P[k] + 1e-30), c = Math.log(P[k + 1] + 1e-30), f = (k + 0.5 * (a - c) / (a - 2 * b + c - 1e-12)) * rate / WIDE; if (out.every(o => !same(f, o[0]) && Math.abs(1200 * Math.log2(f / o[0])) >= apart)) out.push([f, Math.sqrt(P[k])]); if (out.length >= most) break; }
    const top = out[0][1]; return out.filter(o => o[1] > top * least).map(o => [o[0], Math.pow(o[1] / top, 0.7) * Math.min(1, Math.sqrt(500 / o[0]))]).sort((a, b) => b[1] - a[1]);          // high partials are softer
}
function pool(voices) {
    let list = [], left = [], born = 0, turn = 0; const free = now => { left = left.filter(o => o.until > now); for (let v = 1; v <= voices; v++) if (!list.some(o => o.v === v) && !left.some(o => o.v === v)) return v; return 0; };
    function gone(o, now, secs) { list.splice(list.indexOf(o), 1); left.push({ v: o.v, until: now + secs + 0.1 }); return o; }
    return {
        grow(found, n, most, now, secs, fresh) {                                                      // fresh: a new phrase; the older tones step back a little.  Gives the tones that leave
            const out = [], rest = [], oldest = () => list.filter(o => o.heard < turn).sort((a, b) => a.heard - b.heard || a.born - b.born)[0]; if (fresh) { turn++; list.forEach(o => { o.g *= 0.93; }); }
            found.forEach(([f, g]) => { const o = list.find(q => same(f, q.f)); if (o) { o.g = Math.max(o.g, g * 0.9); o.heard = turn; } else rest.push([f, g]); });
            for (const [f, g] of rest) {
                if (n <= 0) break; if (list.length >= most) { const o = oldest(); if (!o) break; out.push(gone(o, now, secs)); }          // full: a tone that you have not played for a while makes room
                const v = free(now); if (!v) break; n--; born++; const w = born * 0.618034 % 1; list.push({ f: f, g: Math.max(g, 0.22), v: v, born: born, heard: turn, pan: 0.5 + (w - 0.5) * (f < 250 ? 0.2 : 0.8) });
            }
            while (list.length > most) out.push(gone(list.slice().sort((a, b) => a.heard - b.heard || a.born - b.born)[0], now, secs)); return out;
        },
        shrink(now, secs) { return list.length ? gone(list.slice().sort((a, b) => b.born - a.born)[0], now, secs) : null; },
        levels(most) { const e = Math.sqrt(list.reduce((s, o) => s + o.g * o.g, 0)) || 1, l = 0.032 * Math.pow(2.9, Math.min(1, Math.max(0, (list.length - 2) / Math.max(1, most - 2)))); return list.map(o => ({ v: o.v, f: o.f, left: o.g / e * l * Math.cos(o.pan * Math.PI / 2), right: o.g / e * l * Math.sin(o.pan * Math.PI / 2) })); },          // few tones are soft, many are louder
        count: () => list.length, clear(now, secs) { const o = list.slice(); o.forEach(q => gone(q, now, secs)); return o; }
    };
}
exports.partials = partials; exports.pool = pool;
