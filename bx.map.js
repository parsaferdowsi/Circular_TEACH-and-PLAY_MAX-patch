// bx.map.js  -  the map: every slice is a dot. Two of its measurements decide where the dot is.
// in: all (dict bx.dotlist)   axes <left to right> <bottom to top>   (0 pitch, 1 brightness, 2 loudness)   marking <0/1>        out: playcut <take> <slice>   area <x y x y ...>
inlets = 1; outlets = 1; mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var KEYS = ["pitch", "bright", "loud"], NAMES = ["pitch", "brightness", "loudness"], L = 60, R = 14, T = 30, B = 34;
var COLOURS = [[.95, .55, .42], [.40, .72, .95], [.98, .82, .35], [.50, .85, .55], [.80, .58, .95], [.95, .50, .72], [.45, .85, .82], [.75, .80, .40], [.62, .66, .98], [.90, .68, .50], [.70, .70, .72], [.98, .98, .95]];
var d = { k: [], i: [], b: [], pitch: [], bright: [], loud: [], on: [], areas: [], boxes: 0 }, ax = [0, 1], lim = [[36, 96], [60, 120]], lit = -1, loop_ = null, drawing = 0, down_ = 0;
var calm = new Task(function () { lit = -1; mgraphics.redraw(); }, this);
function wide() { return box.rect[2] - box.rect[0]; } function high() { return box.rect[3] - box.rect[1]; }
function limits(a) {                                                                                // whole steps, so that the dots stay where they are when a take is added
    var v = d[KEYS[a]].slice(), n = v.length, s = 6, lo, hi; if (!v.length) return a === 2 ? [-60, 0] : a === 1 ? [60, 120] : [36, 96]; v.sort(function (p, q) { return p - q; }); lo = v[Math.floor(n * 0.005)]; hi = v[Math.ceil((n - 1) * 0.995)];          // the few strangest slices are drawn at the edge
    lo = Math.floor((lo - 0.5) / s) * s; hi = Math.ceil((hi + 0.5) / s) * s; while (hi - lo < 12) { hi += s; } return [lo, hi];
}
function part(v, r) { return Math.max(0, Math.min(1, (v - r[0]) / (r[1] - r[0]))); }
function px(v) { return L + part(v, lim[0]) * (wide() - L - R); } function py(v) { return high() - B - part(v, lim[1]) * (high() - T - B); }
function vx(x) { return x <= L + 4 ? -999 : x >= wide() - R - 4 ? 999 : lim[0][0] + (x - L) / (wide() - L - R) * (lim[0][1] - lim[0][0]); } function vy(y) { return y >= high() - B - 4 ? -999 : y <= T + 4 ? 999 : lim[1][0] + (high() - B - y) / (high() - T - B) * (lim[1][1] - lim[1][0]); }
function anything() {
    var a = arrayfromargs(arguments), o, n; if (messagename === "all") { try { o = JSON.parse(new Dict("bx.dotlist").stringify()); for (n in d) d[n] = n === "boxes" ? o.boxes : [].concat(o[n] === undefined ? [] : o[n]); } catch (e) { return; } lit = -1; }
    else if (messagename === "axes") ax = [a[0], a[1]]; else if (messagename === "marking") drawing = a[0]; else return; lim = [limits(ax[0]), limits(ax[1])]; mgraphics.redraw();
}
function ticks(a, r) {                                                                              // note names, Hz, or dB
    var o = [], v, f, H = [50, 70, 100, 150, 200, 300, 400, 500, 600, 700, 800, 1000, 1200, 1500, 2000, 2500, 3000, 4000, 5000, 6000, 8000, 10000, 14000], i, last = -99, gap = (r[1] - r[0]) / 11; if (a === 1) { for (i = 0; i < H.length; i++) { v = 69 + 12 * Math.log(H[i] / 440) / Math.LN2; if (v >= r[0] && v <= r[1] && v - last > gap) { last = v; o.push([v, H[i] < 1000 ? H[i] + " Hz" : H[i] / 1000 + " kHz"]); } } return o; }
    for (v = Math.ceil(r[0] / 12) * 12; v <= r[1]; v += 12) o.push([v, a === 0 ? "C" + (v / 12 - 1) : v + " dB"]); return o;
}
function trace(p) { var i; for (i = 0; i < p.length; i += 2) { if (i) mgraphics.line_to(p[i], p[i + 1]); else mgraphics.move_to(p[0], p[1]); } mgraphics.close_path(); }
function paint() {
    var W = wide(), H = high(), t, i, j, x, y, c, q, a, some = d.areas.length > 0; with (mgraphics) {
        set_source_rgba(.13, .13, .14, 1); rectangle(0, 0, W, H); fill(); select_font_face("Arial"); set_font_size(12); set_line_width(1);
        for (j = 0; j < 2; j++) { t = ticks(ax[j], lim[j]); for (i = 0; i < t.length; i++) {
            set_source_rgba(.24, .24, .26, 1); if (j) { y = py(t[i][0]); move_to(L, y); line_to(W - R, y); } else { x = px(t[i][0]); move_to(x, T); line_to(x, H - B); } stroke();
            set_source_rgba(.7, .7, .7, 1); if (j) move_to(8, y + 4); else move_to(Math.min(x - 8, W - 40), H - B + 15); show_text(t[i][1]); } }
        set_source_rgba(.92, .92, .9, 1); move_to(L, H - 5); show_text(NAMES[ax[0]] + "  \u2192"); move_to(8, 18); show_text("\u2191  " + NAMES[ax[1]]);
        for (i = 0; i < d.boxes; i++) { c = COLOURS[i % 12]; x = W - R - (d.boxes - i) * 40; set_source_rgba(c[0], c[1], c[2], 1); ellipse(x, 9, 9, 9); fill(); set_source_rgba(.85, .85, .85, 1); move_to(x + 13, 18); show_text(String(i + 1)); } if (d.boxes) { set_source_rgba(.7, .7, .7, 1); move_to(W - R - d.boxes * 40 - 38, 18); show_text("box"); }
        if (!d.k.length) { set_source_rgba(.7, .7, .7, 1); move_to(L + 20, T + 30); show_text("No slices yet. Teach a take, or load a recording for a box."); }
        for (i = 0; i < d.areas.length; i++) { a = d.areas[i]; if (a.x !== KEYS[ax[0]] || a.y !== KEYS[ax[1]]) continue; q = []; for (j = 0; j < a.p.length; j += 2) q.push(Math.max(L, Math.min(W - R, px(a.p[j]))), Math.max(T, Math.min(H - B, py(a.p[j + 1])))); trace(q); set_source_rgba(1, .55, .42, .12); fill_preserve(); set_source_rgba(1, .55, .42, .9); stroke(); }
        for (i = 0; i < d.k.length; i++) { c = COLOURS[(d.b[i] - 1) % 12]; set_source_rgba(c[0], c[1], c[2], some && !d.on[i] ? .25 : .95); ellipse(px(d[KEYS[ax[0]]][i]) - 3.5, py(d[KEYS[ax[1]]][i]) - 3.5, 7, 7); fill(); }
        if (lit >= 0 && lit < d.k.length) { x = px(d[KEYS[ax[0]]][lit]); y = py(d[KEYS[ax[1]]][lit]); set_source_rgba(1, 1, 1, 1); set_line_width(2); ellipse(x - 8, y - 8, 16, 16); stroke(); }
        if (loop_ && loop_.length > 4) { trace(loop_); set_line_width(1.5); set_source_rgba(1, 1, 1, .08); fill_preserve(); set_source_rgba(1, 1, 1, .9); stroke(); }
    }
}
function nearest(x, y, far) { var i, e, u, v, b = -1, m = far * far; for (i = 0; i < d.k.length; i++) { u = px(d[KEYS[ax[0]]][i]) - x; v = py(d[KEYS[ax[1]]][i]) - y; e = u * u + v * v; if (e < m) { m = e; b = i; } } return b; }
function sound_(i) { calm.cancel(); lit = i; calm.schedule(700); outlet(0, "playcut", d.k[i], d.i[i]); mgraphics.redraw(); }
function onclick(x, y) { var i; down_ = 1; if (drawing) { loop_ = [x, y]; return; } i = nearest(x, y, 16); if (i >= 0) sound_(i); }
function ondrag(x, y, held) {
    var i, n, p = [], x0, x1, y0, y1, step; if (!down_) return; if (!held) down_ = 0; if (!drawing) { if (held) { i = nearest(x, y, 12); if (i >= 0 && i !== lit) sound_(i); } return; } if (!loop_) return;
    x = Math.max(L - 6, Math.min(wide() - R + 6, x)); y = Math.max(T - 6, Math.min(high() - B + 6, y)); n = loop_.length; if (Math.abs(loop_[n - 2] - x) + Math.abs(loop_[n - 1] - y) > 5) { loop_.push(x, y); mgraphics.redraw(); } if (held) return;
    x0 = y0 = 1e9; x1 = y1 = -1e9; for (i = 0; i < loop_.length; i += 2) { x0 = Math.min(x0, loop_[i]); x1 = Math.max(x1, loop_[i]); y0 = Math.min(y0, loop_[i + 1]); y1 = Math.max(y1, loop_[i + 1]); }
    if (x1 - x0 < 8 && y1 - y0 < 8) { i = nearest(loop_[0], loop_[1], 16); loop_ = null; if (i >= 0) sound_(i); else mgraphics.redraw(); return; }          // only a click: hear the dot
    step = Math.max(1, Math.ceil(loop_.length / 2 / 80)); for (i = 0; i < loop_.length / 2; i += step) p.push(Math.round(vx(loop_[2 * i]) * 100) / 100, Math.round(vy(loop_[2 * i + 1]) * 100) / 100); loop_ = null; mgraphics.redraw(); if (p.length > 5) outlet(0, "area", p);
}
function notifydeleted() { calm.cancel(); }
