// bx.eq.js  -  the EQ: one point for each of the twelve partials, from low to high, and a curve through them.
// drag a point: louder, softer (at the bottom: off).   with shift: its neighbours come along.   double-click: back to 0
// in: setlist <12 x dB>   hz <the partials that sound now>   on <0 1>        out: <12 x dB>
inlets = 1; outlets = 1; mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var N = 12, LOW = -36, HIGH = 12, FOOT = 15, v = [], tones = [], on_ = 1, held = -1, over_ = -1, before = [], y0 = 0, i; for (i = 0; i < N; i++) v.push(0);
function anything() { var a = arrayfromargs(arguments); if (messagename === "setlist") { if (held < 0) v = a.slice(0, N); } else if (messagename === "hz") tones = a; else if (messagename === "on") on_ = a[0]; mgraphics.redraw(); }
function wide() { return box.rect[2] - box.rect[0]; } function deep() { return box.rect[3] - box.rect[1] - FOOT; }
function X(k) { return (k + 0.5) * wide() / N; } function Y(d) { return 5 + (HIGH - d) / (HIGH - LOW) * (deep() - 10); }
function dB(y) { var d = HIGH - (y - 5) / (deep() - 10) * (HIGH - LOW); d = Math.max(LOW, Math.min(HIGH, d)); return Math.abs(d) < 0.8 ? 0 : Math.round(d * 10) / 10; }
function trace(mg) { var k, a, b, m; mg.move_to(0, Y(v[0])); mg.line_to(X(0), Y(v[0])); for (k = 1; k < N; k++) { a = X(k - 1); b = X(k); m = (a + b) / 2; mg.curve_to(m, Y(v[k - 1]), m, Y(v[k]), b, Y(v[k])); } mg.line_to(wide(), Y(v[N - 1])); }
function words(k) { var d = v[k]; return "partial " + (k + 1) + (tones[k] ? "    " + Math.round(tones[k]) + " Hz" : "") + "    " + (d <= LOW ? "off" : (d > 0 ? "+" : "") + d.toFixed(1) + " dB"); }
function paint() {
    var W = wide(), H = deep(), k, d, t, live, show_ = held >= 0 ? held : over_, g = on_ ? 1 : 0.4, mg = mgraphics; with (mgraphics) {
        set_source_rgba(.13, .13, .14, 1); rectangle(0, 0, W, H + FOOT); fill(); select_font_face("Arial"); set_font_size(9); set_line_width(1);
        for (d = LOW; d <= HIGH; d += 12) { set_source_rgba(1, 1, 1, d === 0 ? .32 : .09); move_to(0, Math.round(Y(d)) + .5); line_to(W, Math.round(Y(d)) + .5); stroke(); }
        for (k = 0; k < N; k++) { set_source_rgba(1, 1, 1, .07); move_to(X(k), 0); line_to(X(k), H); stroke(); }
        trace(mg); line_to(W, Y(0)); line_to(0, Y(0)); close_path(); set_source_rgba(1, .55, .42, .28 * g); fill(); trace(mg); set_source_rgba(1, .55, .42, g); set_line_width(1.8); stroke();
        for (k = 0; k < N; k++) {
            live = !tones.length || tones[k]; set_source_rgba(k === show_ ? 1 : .95, k === show_ ? 1 : .55, k === show_ ? 1 : .42, live ? g : .45 * g); ellipse(X(k) - 4, Y(v[k]) - 4, 8, 8); fill();
            t = tones.length ? tones[k] ? tones[k] < 1000 ? String(Math.round(tones[k])) : (tones[k] / 1000).toFixed(1) + "k" : "" : String(k + 1); set_source_rgba(.7, .7, .7, g); move_to(X(k) - text_measure(t)[0] / 2, H + 11); show_text(t);
        }
        if (show_ >= 0) { set_font_size(11); t = words(show_); d = text_measure(t)[0]; k = X(show_) < W / 2 ? W - d - 12 : 4; set_source_rgba(.13, .13, .14, .85); rectangle(k, H - 19, d + 8, 16); fill(); set_source_rgba(.95, .95, .93, 1); move_to(k + 4, H - 7); show_text(t); }
    }
}
function near(x) { return Math.max(0, Math.min(N - 1, Math.floor(x / wide() * N))); }
function onclick(x, y, but, cmd, shift) { held = near(x); before = v.slice(); if (Math.abs(y - Y(v[held])) < 9) y0 = y - Y(v[held]); else y0 = 0; ondrag(x, y, 1, cmd, shift); }
function ondrag(x, y, but, cmd, shift) {
    if (held < 0) return; var d = dB(y - y0), move = d - before[held], k, q; for (k = 0; k < N; k++) { q = k === held ? 1 : shift ? Math.exp(-Math.pow((k - held) / 1.7, 2)) : 0; v[k] = k === held ? d : q < 0.03 ? before[k] : Math.max(LOW, Math.min(HIGH, Math.round((before[k] + move * q) * 10) / 10)); }
    outlet(0, v); if (!but) held = -1; mgraphics.redraw();
}
function ondblclick(x) { var k = near(x); held = -1; v[k] = 0; outlet(0, v); mgraphics.redraw(); }
function onidle(x) { var k = near(x); if (k !== over_) { over_ = k; mgraphics.redraw(); } }
function onidleout() { over_ = -1; mgraphics.redraw(); }
function onresize() { mgraphics.redraw(); }
