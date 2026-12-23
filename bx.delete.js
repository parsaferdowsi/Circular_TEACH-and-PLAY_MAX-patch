// bx.delete.js  -  runs in [node.script] of bx.deleting, only for a moment, when a take is deleted: Max itself cannot delete a file.
// It deletes nothing but sound files that are directly in the folder "takes" next to this patch.
const max = require("max-api"), fs = require("fs"), path = require("path"), HOME = path.join(__dirname, "takes");
max.addHandler("deletefile", name => {
    name = String(name); const p = path.join(HOME, name);
    if (path.dirname(p) !== HOME || path.basename(p) !== name || !/\.wav$/i.test(name)) { max.outlet("notgone", name, "it is not a take"); return; }
    fs.unlink(p, e => { if (e && e.code !== "ENOENT") max.outlet("notgone", name, e.code); else max.outlet("gone", name); });
});
max.outlet("deleter");
