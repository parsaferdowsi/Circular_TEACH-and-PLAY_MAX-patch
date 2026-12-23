// bx.takes.js  -  the takes and recordings of the chosen box: click one to hear it; click its cross twice to delete it.
// in: takes (dict bx.list)   hearing <k> (0: none)        out: heartake <k>   erasetake <k>
inlets = 1; outlets = 1; mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var list = [], heard = 0, sure = 0, page = 0, ROW = 20, COLS = 3, ROWS = 5, calm = new Task(function () { sure = 0; mgraphics.redraw(); }, this);
function anything() { var a = arrayfromargs(arguments); if (messagename === "takes") { try { list = [].concat(JSON.parse(new Dict("bx.list").stringify()).takes || []); } catch (e) { list = []; } } else if (messagename === "hearing") heard = a[0]; mgraphics.redraw(); }
function short_(t, w) { t = String(t || ""); while (t.length > 2 && mgraphics.text_measure(t)[0] > w) t = t.slice(0, -2) + "\u2026"; return t; }
function size() { return list.length > COLS * ROWS ? COLS * ROWS - 1 : COLS * ROWS; }          // the last field turns the page
function wide() { return (box.rect[2] - box.rect[0]) / COLS; }
function paint() {
    var W = box.rect[2] - box.rect[0], H = box.rect[3] - box.rect[1], w = wide(), n = size(), i, s, x, y, red; if (page * n >= list.length) page = 0; with (mgraphics) {
        set_source_rgba(.13, .13, .14, 1); rectangle(0, 0, W, H); fill(); select_font_face("Arial"); set_font_size(12);
        if (!list.length) { set_source_rgba(.6, .6, .6, 1); move_to(8, 14); show_text("no takes yet"); }
        for (i = 0; i < n && page * n + i < list.length; i++) {
            s = list[page * n + i]; x = (i % COLS) * w; y = Math.floor(i / COLS) * ROW; red = sure === s.k; if (red) set_source_rgba(.76, .13, .1, 1); else if (heard === s.k) set_source_rgba(.24, .38, .36, 1); else set_source_rgba(.2, .2, .21, 1); rectangle(x + 1, y + 1, w - 2, ROW - 2); fill();
            if (s.ready < 0) set_source_rgba(.9, .3, .25, 1); else set_source_rgba(1, .55, .42, s.ready ? 1 : .4); move_to(x + 7, y + 14); show_text(String(page * n + i + 1)); set_source_rgba(.95, .95, .93, 1); move_to(x + 27, y + 14); show_text(red ? (s.file ? "click again: take out" : "click again: delete") : short_(s.name, w - 82));
            if (!red) { set_source_rgba(.65, .65, .65, 1); move_to(x + w - 50, y + 14); show_text(s.ready < 0 ? "bad" : s.long ? s.long + " s" : "..."); }
            set_source_rgba(.95, .95, .93, red ? 1 : .6); set_line_width(1.4); move_to(x + w - 16, y + 6); line_to(x + w - 8, y + 14); move_to(x + w - 8, y + 6); line_to(x + w - 16, y + 14); stroke();
        }
        if (list.length > n) { x = (COLS - 1) * w; y = (ROWS - 1) * ROW; set_source_rgba(.28, .28, .3, 1); rectangle(x + 1, y + 1, w - 2, ROW - 2); fill(); set_source_rgba(.95, .95, .93, 1); move_to(x + 27, y + 14); show_text("more  " + (page + 1) + " / " + Math.ceil(list.length / n)); }
    }
}
function onclick(x, y) {
    var w = wide(), c = Math.floor(x / w), r = Math.floor(y / ROW), i = r * COLS + c, n = size(), s, was = sure; calm.cancel(); sure = 0; if (c < 0 || c >= COLS || r < 0 || r >= ROWS) return;
    if (list.length > n && i === n) page++; else { s = list[page * n + i]; if (s && x - c * w > w - 24) { if (was === s.k) outlet(0, "erasetake", s.k); else { sure = s.k; calm.schedule(3000); } } else if (s && was !== s.k) outlet(0, "heartake", s.k); } mgraphics.redraw();
}
function notifydeleted() { calm.cancel(); }
