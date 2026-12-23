// bx.wave.js  -  the picture of the file.    in: look <file>    out 1: to buffer~ bx.wave    out 2: news for the brain: waveready
// The file is in memory only while the picture is made. The picture: dict bx.peaks, the highest and lowest point of 900 columns.
inlets = 1; outlets = 2;
const COLUMNS = 900, BLOCKS = 24, SIZE = 128, step_ = new Task(next, this); let work = null, here_ = 0;
function* picture(path) {
    here_ = 0; outlet(0, "replace", path); for (let i = 0; i < 1200 && !here_; i++) yield 25; if (!here_) return; yield 20;
    const b = new Buffer("bx.wave"), n = b.framecount(), ch = Math.min(2, b.channelcount()), hi = [], lo = [];
    for (let c = 0; c < COLUMNS; c++) {
        let h = 0, l = 0; const a = c / COLUMNS * n, w = n / COLUMNS; for (let k = 0; k < BLOCKS; k++) { const at = Math.floor(a + w * k / BLOCKS), m = Math.min(SIZE, n - at); if (m < 2) continue; for (let q = 1; q <= ch; q++) for (const v of b.peek(q, at, m)) { if (v > h) h = v; if (v < l) l = v; } }
        hi.push(Math.round(h * 1000)); lo.push(Math.round(l * 1000)); if (c % 30 === 29) yield 2;
    }
    b.send("sizeinsamps", 16, 2); new Dict("bx.peaks").parse(JSON.stringify({ hi: hi.join(" "), lo: lo.join(" ") })); outlet(1, "waveready");
}
function next() { if (!work) return; const r = work.next(); if (r.done) work = null; else step_.schedule(r.value); }
function anything(...a) { if (messagename === "look") { step_.cancel(); work = picture(String(a[0])); step_.schedule(5); } else if (messagename === "arrived_") here_ = 1; }
function notifydeleted() { step_.cancel(); }
