// bx.steps.js  -  the picture of the steps: orange is the one that you change, the white line is the one that sounds. Click one to choose it.      out: step <number>
inlets = 1; outlets = 1; mgraphics.init(); mgraphics.relative_coords = 0; mgraphics.autofill = 0;
var many = 5, edit = 1, sounds = 0, W = 44;
function steps(n, e, s) { many = n; edit = e; sounds = s; mgraphics.redraw(); }
function paint() {
    var h = box.rect[3] - box.rect[1], i, x; mgraphics.select_font_face("Arial"); mgraphics.set_font_size(13);
    for (i = 1; i <= many; i++) {
        x = (i - 1) * W; if (i === edit) mgraphics.set_source_rgba(1, 0.55, 0.42, 1); else mgraphics.set_source_rgba(0.28, 0.28, 0.3, 1); mgraphics.rectangle(x, 0, W - 4, h - 6); mgraphics.fill();
        if (i === edit) mgraphics.set_source_rgba(0.06, 0.06, 0.06, 1); else mgraphics.set_source_rgba(0.92, 0.92, 0.9, 1); mgraphics.move_to(x + W / 2 - 6, h / 2 + 2); mgraphics.show_text(String(i));
        if (i === sounds) { mgraphics.set_source_rgba(0.95, 0.95, 0.93, 1); mgraphics.rectangle(x, h - 4, W - 4, 4); mgraphics.fill(); }
    }
}
function onclick(x) { var i = Math.floor(x / W) + 1; if (i >= 1 && i <= many) outlet(0, "step", i); }
