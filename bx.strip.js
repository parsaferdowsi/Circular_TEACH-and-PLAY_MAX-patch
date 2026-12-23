// bx.strip.js  -  the file that plays your part, and its phrases. Click: start here. Drag: highlight a part; drag its edges to change it. Click a letter: that phrase.
// in: song (dict bx.song)   nowave   wave (dict bx.peaks)   start <s> <end, or 0>   head <s>        out: from <s> <end, or nothing>
inlets = 1; outlets = 1; mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var list = [], secs = 0, start_ = 0, end_ = 0, head_ = -1, drag = null, LEAST = 2, hi = [], lo = [], top_ = 1, ROW = 20;
var COL = [[.80, .45, .40], [.84, .63, .33], [.55, .68, .40], [.36, .65, .62], [.42, .58, .80], [.62, .52, .80], [.80, .50, .66], [.72, .74, .36], [.50, .74, .86], [.86, .56, .30], [.46, .72, .52], [.70, .60, .52]];
function dict(n) { try { return JSON.parse(new Dict(n).stringify()); } catch (e) { return {}; } }
function anything() {
    var a = arrayfromargs(arguments), o; if (messagename === "song") { o = dict("bx.song"); list = [].concat(o.phrases || []); secs = o.seconds || 0; } else if (messagename === "nowave") hi = lo = [];
    else if (messagename === "wave") { o = dict("bx.peaks"); hi = String(o.hi || "").split(" ").map(Number); lo = String(o.lo || "").split(" ").map(Number); top_ = Math.max(20, Math.max.apply(null, hi), -Math.min.apply(null, lo)) * 1.08; }
    else if (messagename === "start") { start_ = a[0]; end_ = a[1] || 0; } else if (messagename === "head") head_ = a[0]; mgraphics.redraw();
}
function paint() {
    var W = box.rect[2] - box.rect[0], H = box.rect[3] - box.rect[1], h = H - ROW, i, p, a, b, c, t, w; with (mgraphics) {
        set_source_rgba(.13, .13, .14, 1); rectangle(0, 0, W, H); fill(); select_font_face("Arial"); set_font_size(11); if (!secs) { set_source_rgba(.6, .6, .6, 1); move_to(6, H / 2 + 4); show_text("open a file to see it here"); return; }
        set_source_rgba(1, 1, 1, 1); rectangle(0, 0, W, h); fill();
        if (hi.length > 1) { set_source_rgba(.3, .3, .3, 1); move_to(0, h / 2 * (1 - hi[0] / top_) - .4); for (i = 1; i < hi.length; i++) line_to(i / (hi.length - 1) * W, h / 2 * (1 - hi[i] / top_) - .4); for (i = lo.length - 1; i >= 0; i--) line_to(i / (hi.length - 1) * W, h / 2 * (1 - lo[i] / top_) + .4); close_path(); fill(); }
        else { set_source_rgba(.5, .5, .5, 1); move_to(6, h / 2 + 4); show_text("drawing the file ..."); }
        a = drag ? Math.min(drag.a, drag.b) : start_; b = drag ? Math.max(drag.a, drag.b) : end_; if (b > a) {
            set_source_rgba(.13, .13, .14, .45); rectangle(0, 0, a / secs * W, h); fill(); rectangle(b / secs * W, 0, W - b / secs * W, h); fill(); set_source_rgba(1, .55, .42, .38); rectangle(a / secs * W, 0, (b - a) / secs * W, h); fill(); set_source_rgba(.85, .3, .18, 1); rectangle(a / secs * W - 1, 0, 2, h); fill(); rectangle(b / secs * W - 1, 0, 2, h); fill();
            t = clock(a) + " - " + clock(b); w = text_measure(t)[0]; p = b / secs * W + 5; if (p + w + 8 > W) p = Math.max(0, a / secs * W - w - 13); set_source_rgba(.13, .13, .14, .9); rectangle(p, h - 17, w + 8, 15); fill(); set_source_rgba(1, 1, 1, 1); move_to(p + 4, h - 6); show_text(t);
        }
        for (i = 0; i < list.length; i++) {
            p = list[i]; a = p.from / secs * W; b = Math.max(a + 3, p.to / secs * W); c = p.group < 0 ? [.45, .45, .47] : COL[p.group % COL.length]; set_source_rgba(c[0], c[1], c[2], p.known ? 1 : .4); rectangle(a, h + 2, b - a, ROW - 4); fill();
            t = p.group < 0 ? "" : String(p.letter); w = text_measure(t)[0]; if (t && w < b - a) { set_source_rgba(p.known ? .06 : .8, p.known ? .06 : .8, p.known ? .06 : .8, 1); move_to((a + b - w) / 2, h + ROW / 2 + 4); show_text(t); }
        }
        set_source_rgba(.76, .13, .10, 1); a = start_ / secs * W; move_to(a, 0); line_to(a + 9, 0); line_to(a, 11); fill(); rectangle(a, 0, 1, h); fill(); if (head_ >= 0) { a = head_ / secs * W; set_source_rgba(.76, .13, .10, .22); if (a > start_ / secs * W) { rectangle(start_ / secs * W, 0, a - start_ / secs * W, h); fill(); } set_source_rgba(.76, .13, .10, 1); rectangle(a - 1, 0, 2, h); fill(); }
    }
}
function choose(a, b) { start_ = a; end_ = b; if (b) outlet(0, "from", a, b); else outlet(0, "from", a); mgraphics.redraw(); }          // shown at once; the brain says it again
function clock(s) { var m = Math.floor(s / 60), q = s - m * 60; return m + ":" + (q < 10 ? "0" : "") + q.toFixed(1); }
function at(x) { return Math.max(0, Math.min(secs, x / (box.rect[2] - box.rect[0]) * secs)); }
function phrase(t) { for (var i = 0; i < list.length; i++) { var p = list[i], a = i ? (list[i - 1].to + p.from) / 2 : 0, b = i < list.length - 1 ? (p.to + list[i + 1].from) / 2 : secs; if (t >= p.from && t <= p.to) return [Math.max(a, p.from - 1), Math.min(b, p.to + 1)]; } return null; }          // with a little silence before and after
function onclick(x, y) {
    if (!secs) return; var p, W = box.rect[2] - box.rect[0], far = function (s) { return Math.abs(s / secs * W - x); }; drag = null; if (y > box.rect[3] - box.rect[1] - ROW && list.length) { p = phrase(at(x)); if (p) choose(p[0], p[1]); return; }
    if (end_ && Math.min(far(start_), far(end_)) < 6) drag = far(start_) < far(end_) ? { a: end_, b: start_, x: x, moved: 1 } : { a: start_, b: end_, x: x, moved: 1 }; else drag = { a: at(x), b: at(x), x: x, moved: 0 }; mgraphics.redraw();
}
function ondrag(x, y, but) {
    if (!drag) return; if (Math.abs(x - drag.x) > 3) drag.moved = 1; if (drag.moved && Math.abs(x - drag.x) > 0) drag.b = at(x);
    if (!but) { var a = Math.min(drag.a, drag.b), b = Math.max(drag.a, drag.b), m = drag.moved; drag = null; if (!m) choose(a, 0); else { b = Math.min(secs, Math.max(b, a + LEAST)); a = Math.max(0, Math.min(a, b - LEAST)); choose(a, b); } } mgraphics.redraw();
}
function onresize() { mgraphics.redraw(); }
