// bx.slices.js  -  slices that answer in the silences. Pure logic: no Max objects in here.
// strokes(...)     from FluCoMa's measurements to a list of strokes: { at, gap, loud, pitch, bright }     (seconds, dB, semitones, semitones)
// corpus(list)     puts the slices in order of loudness, pitch and brightness
// answer(...)      for every stroke of yours: which slice, when, how loud, and its envelope
const FREE = 0, SAME = 1, REVERSE = 2;
function middle(a) { const b = a.slice().sort((x, y) => x - y); return b.length ? b[b.length >> 1] : 0; }
function strokes(onsets, f, seconds) {                                                                 // f: { loud, pitch, sure, bright } one value every f.step seconds
    let on = onsets.filter(t => t >= 0 && t < seconds - 0.03).sort((a, b) => a - b); if (!on.length) on = [0]; const out = [];
    on.forEach((t, i) => {
        const e = Math.min(i + 1 < on.length ? on[i + 1] : seconds, t + 0.25), a = Math.floor(t / f.step), b = Math.max(a + 2, Math.ceil(e / f.step)), p = [], c = []; let l = -120, best = -1, bp = 0;
        for (let k = a; k < b && k < f.loud.length; k++) { l = Math.max(l, f.loud[k]); c.push(f.bright[k]); if (f.sure[k] > 0.5) p.push(f.pitch[k]); if (f.sure[k] > best) { best = f.sure[k]; bp = f.pitch[k]; } }
        if (l > -70 && c.length) out.push({ at: t, gap: (i + 1 < on.length ? on[i + 1] : seconds) - t, loud: l, pitch: p.length ? middle(p) : bp, bright: middle(c) });
    }); return out;
}
function rank(sorted, v) { const n = sorted.length; if (n < 2) return 0.5; let i = 0; while (i < n && sorted[i] < v) i++; let j = i; while (j < n && sorted[j] === v) j++; return Math.max(0, Math.min(1, ((i + j) / 2 - 0.5) / (n - 1))); }
function value(sorted, r) { const p = r * (sorted.length - 1), i = Math.floor(p); return sorted[i] + ((sorted[i + 1] === undefined ? sorted[i] : sorted[i + 1]) - sorted[i]) * (p - i); }
function corpus(list) {
    const s = k => list.map(o => o[k]).sort((a, b) => a - b), c = { list: list, loud: s("loud"), pitch: s("pitch"), bright: s("bright") };
    list.forEach(o => { o.l = rank(c.loud, o.loud); o.b = rank(c.bright, o.bright); }); c.low = value(c.pitch, 0.03); c.high = Math.max(c.low + 1, value(c.pitch, 0.97)); return c;
}
function turned(v, how) { return how === REVERSE ? 1 - v : v; }
function fast(gap) { return Math.max(0, Math.min(1, Math.log(1 / Math.max(gap, 0.05)) / Math.log(20))); }                    // 1 s between two strokes: 0       0.05 s: 1
// set: relloud relpitch relbright relspeed (0 free, 1 the same, 2 the reverse)     most     insrc indir inlo inhi, and the same with len and out (src: 0 always the first number, 1 loudness, 2 pitch, 3 brightness, 4 speed)
// past: your earlier strokes (what is loud or bright for you)     move: how many semitones higher the slices sound than they were recorded     used: numbers of the last slices
function answer(mine, past, c, set, move, used, chance) {
    chance = chance || Math.random; const all = past.concat(mine), own = k => all.length >= 8 ? all.map(o => o[k]).sort((a, b) => a - b) : c[k], ownLoud = own("loud"), ownBright = own("bright"), out = []; let t = 0;
    mine.slice(-Math.max(1, Math.round(set.most))).forEach(o => {
        const you = [0, rank(ownLoud, o.loud), Math.max(0, Math.min(1, (o.pitch - move - c.low) / (c.high - c.low))), rank(ownBright, o.bright), fast(o.gap)], want = { l: turned(you[1], set.relloud), p: turned(you[2], set.relpitch), b: turned(you[3], set.relbright) };
        let best = -1, cost = 1e9; c.list.forEach((s, i) => {
            const p = (s.pitch - c.low) / (c.high - c.low), late = used.lastIndexOf(i), q = (set.relloud ? (s.l - want.l) ** 2 : 0) + (set.relpitch ? 6 * (p - want.p) ** 2 : 0) + (set.relbright ? (s.b - want.b) ** 2 : 0) + chance() * (set.relloud || set.relpitch || set.relbright ? 0.002 : 1) + (late < 0 ? 0 : late === used.length - 1 ? 100 : 0.05);
            if (q < cost) { cost = q; best = i; }
        });
        const s = c.list[best], time = n => { const lo = Math.max(0.002, Math.min(set[n + "lo"], set[n + "hi"])), hi = Math.max(lo, set[n + "lo"], set[n + "hi"]); return set[n + "src"] ? lo * Math.pow(hi / lo, turned(you[set[n + "src"]], set[n + "dir"] ? REVERSE : SAME)) : Math.max(0.002, set[n + "lo"]); };
        let len = Math.min(Math.max(0.03, time("len")), Math.max(0.05, s.left)), fi = time("in"), fo = time("out"); if (fi + fo > len) { const k = len / (fi + fo); fi *= k; fo *= k; }
        used.push(best); while (used.length > Math.min(12, c.list.length >> 1)) used.shift();
        out.push({ slice: best, time: t, gain: set.relloud ? Math.pow(10, Math.max(-18, Math.min(12, value(c.loud, want.l) - s.loud)) / 20) : 1, in: fi, length: len, out: fo });
        t += set.relspeed === SAME ? Math.max(0.03, Math.min(2, o.gap)) : set.relspeed === REVERSE ? Math.max(0.05, Math.min(1.5, 0.0625 / Math.max(o.gap, 0.03))) : 0.08 + chance() * 0.42;
    }); return out;
}
exports.strokes = strokes; exports.corpus = corpus; exports.answer = answer; exports.rank = rank;
// the sound for [bx.measure <name>]: once as it is, once with an even loudness, so that soft strokes are found as well as loud ones
exports.write = function (name, x, sr) {
    const n = x.length, y = new Float32Array(n), w = Math.round(sr * 0.2), q = new Float64Array(n + 1); for (let i = 0; i < n; i++) q[i + 1] = q[i] + x[i] * x[i]; for (let i = 0; i < n; i++) { const a = Math.max(0, i - w), b = Math.min(n, i + w); y[i] = 0.1 * x[i] / Math.sqrt((q[b] - q[a]) / (b - a) + 1e-5); }
    [["", x], [".flat", y]].forEach(p => { if (new Buffer("bx." + name + p[0]).framecount() !== n) new Buffer("bx." + name + p[0]).send("sizeinsamps", n, 1); const b = new Buffer("bx." + name + p[0]); for (let i = 0; i < n; i += 8192) b.poke(1, i, Array.from(p[1].subarray(i, Math.min(n, i + 8192)))); });
};
// what FluCoMa wrote into the buffers of [bx.measure <name>]
exports.measured = function (name, seconds) {
    const get = (b, c) => { const u = new Buffer("bx." + name + "." + b), n = u.framecount(), o = []; for (let i = 0; i < n; i += 4096) { const d = u.peek(c, i, Math.min(4096, n - i)); o.push(...(typeof d === "number" ? [d] : d)); } return o; };
    const a = new Buffer("bx." + name), sr = a.framecount() / a.length() * 1000; return strokes(get("on", 1).map(v => v / sr), { step: 512 / sr, loud: get("loud", 1), pitch: get("pitch", 1), sure: get("pitch", 2), bright: get("shape", 1) }, seconds);
};
