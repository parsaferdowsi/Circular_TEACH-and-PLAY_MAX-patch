// bx.slots.js  -  the boxes: takes, recordings, place, and what the patch hears.
// in: boxes (dict bx.table)   current <box> <recording>   now <place opens for> <sure> (alike, how far) for every box        out: turnto <number>
inlets = 1; outlets = 1; mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var list = [], now = [-1, -1], cur = 1, rec = 0, ROW = 21;
function anything() { var a = arrayfromargs(arguments); if (messagename === "boxes") { try { list = [].concat(JSON.parse(new Dict("bx.table").stringify()).boxes || []); } catch (e) { list = []; } } else if (messagename === "current") { cur = a[0]; rec = a[1]; } else if (messagename === "now") { if (String(a) === String(now)) return; now = a; } mgraphics.redraw(); }
function short_(t, w) { t = String(t || ""); while (t.length > 2 && mgraphics.text_measure(t)[0] > w) t = t.slice(0, -2) + "\u2026"; return t; }
function paint() {
    var W = box.rect[2] - box.rect[0], H = box.rect[3] - box.rect[1]; with (mgraphics) {
        set_source_rgba(.13, .13, .14, 1); rectangle(0, 0, W, H); fill(); select_font_face("Arial"); set_font_size(12); set_line_width(1);
        for (var i = 0; i < list.length; i++) {
            var s = list[i], b = i + 1, y = i * ROW, al = now[2 + 2 * i] || 0, at = now[3 + 2 * i] || 0, t = s.takes === "" ? [] : String(s.takes).split(" ").map(Number);
            if (now[1] === b) set_source_rgba(.62, .24, .20, 1); else if (now[0] === b) set_source_rgba(.24, .38, .36, 1); else set_source_rgba(.17, .17, .18, 1); rectangle(0, y + 1, W, ROW - 2); fill();
            if (b === cur) { set_source_rgba(rec ? .9 : 1, rec ? .15 : .55, rec ? .1 : .42, 1); rectangle(0, y + 1, 30, ROW - 2); fill(); set_source_rgba(.08, .08, .08, 1); } else set_source_rgba(.95, .95, .93, 1); move_to(b > 9 ? 8 : 11, y + 15); show_text(String(b));
            var most = t.length > 6 ? 5 : 6; for (var k = 0; k < Math.min(most, t.length); k++) { if (t[k] < 0) set_source_rgba(.9, .2, .15, 1); else set_source_rgba(1, .55, .42, t[k] ? 1 : .35); ellipse(40 + k * 13, y + 6, 9, 9); fill(); } if (t.length > 6) { set_source_rgba(.95, .95, .93, 1); move_to(106, y + 15); show_text("+" + (t.length - 5)); }
            set_source_rgba(.95, .95, .93, 1); move_to(132, y + 15); show_text(short_(s.files, 108)); set_source_rgba(.72, .72, .72, 1); move_to(248, y + 15); show_text(short_(s.place, 94));
            if (al > 0) { set_source_rgba(.3, .3, .31, 1); rectangle(348, y + 8, 50, 6); fill(); set_source_rgba(1, .55, .42, 1); rectangle(348, y + 8, 50 * at / 100, 6); fill(); set_source_rgba(.95, .95, .93, 1); move_to(404, y + 15); show_text(al.toFixed(1) + " %"); }
        }
    }
}
function onclick(x, y) { var i = Math.floor(y / ROW); if (i >= 0 && i < list.length) outlet(0, "turnto", i + 1); }
