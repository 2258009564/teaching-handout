"""Create or verify a handout project. Only the Python standard library is used."""
import argparse, csv, json, re, shutil, subprocess, tempfile
from pathlib import Path

def run(*args):
    r = subprocess.run([str(v) for v in args], capture_output=True)
    msg = r.stderr.decode("utf-8", "replace").strip()
    if r.returncode or msg:
        raise SystemExit(msg or "Command failed: " + str(args[0]))
    return r.stdout.decode("utf-8")

def require(ok, msg):
    if not ok:
        raise SystemExit(msg)

def init(root, avatar, codex_model=None, by=None, sig=None):
    require(not root.exists() or not any(root.iterdir()), "Choose an empty destination.")
    root.mkdir(parents=True, exist_ok=True)
    assets_dir = Path(__file__).resolve().parents[1] / "assets"
    for f in assets_dir.iterdir():
        if f.is_file():
            shutil.copy2(f, root / f.name)
    main = root / "main.typ"
    txt = main.read_text(encoding="utf8")
    if by:
        safe_by = by.replace("\\", "\\\\").replace('"', '\\"')
        txt = txt.replace('by:"Your Name"', f'by:"{safe_by}"')
    if avatar:
        require(avatar.suffix.lower() in (".jpg", ".jpeg", ".png"), "Use JPEG or PNG for --avatar.")
        target = "avatar" + avatar.suffix.lower()
        shutil.copyfile(avatar, root / target)
        txt = txt.replace("avatar:none", 'avatar:"' + target + '"')
    if sig:
        require(sig.suffix.lower() in (".png", ".svg"), "Use PNG or SVG for --sig.")
        sig_target = "sig_author" + sig.suffix.lower()
        shutil.copyfile(sig, root / sig_target)
        if "sig:none" in txt:
            txt = txt.replace("sig:none", 'sig:"' + sig_target + '"')
        else:
            txt = txt.replace("series:", 'sig:"' + sig_target + '",\n  series:', 1)
    if codex_model:
        safe_model = codex_model.replace("\\", "\\\\").replace('"', '\\"')
        txt = txt.replace("Codex 6.3 Astra", safe_model)
    main.write_text(txt, encoding="utf8")
    print(root)

def check(root, output, final, preview, lint):
    with (root / "map.csv").open(encoding="utf-8-sig", newline="") as f:
        rows = list(csv.DictReader(f))
    ids = [r["id"] for r in rows]
    require(ids and len(ids) == len(set(ids)) and all(re.fullmatch("[A-Za-z][A-Za-z0-9-]*", i) for i in ids),
            "Missing, invalid or duplicate source IDs.")
    prose_raw = (root / "prose.json").read_text(encoding="utf8")
    require("\u3000" not in prose_raw, "Remove full-width U+3000 spaces in prose.json.")
    entries = json.loads(prose_raw)
    require(set(ids) == set(entries) and all(isinstance(v, str) for v in entries.values()),
            "map.csv and prose.json disagree.")
    for r in rows:
        require(all(r[k].strip() for k in ("source", "topic", "loc", "task", "anchor")),
                "Incomplete map: " + r["id"])
        if final:
            require(entries[r["id"]].strip() or r["task"] == "-", "Unfilled: " + r["id"])
    require((root / "main.typ").is_file(), "Missing main.typ")
    for r in rows:
        require((root / r["loc"]).is_file(), "Missing chapter: " + r["loc"])
    for typ_file in root.glob("*.typ"):
        require("\u3000" not in typ_file.read_text(encoding="utf-8-sig"),
                "Remove full-width U+3000 spaces in " + typ_file.name)
    if lint:
        source = "\n".join(f.read_text(encoding="utf-8-sig") for f in root.glob("*.typ"))
        for ref in re.findall(r'(?:include |import |image\(|read\(|json\(|csv\()"([^"]+)"', source):
            if ref.endswith("/") or ref.startswith("@"):
                continue
            require((root / ref).is_file(), "Missing resource: " + ref)
        for row in rows:
            chapter = (root / row["loc"]).read_text(encoding="utf-8-sig")
            require(row["anchor"] in chapter, "Check anchor: " + row["id"])
        print(len(rows), "mapped topics; source inventory OK. No PDF built.")
        return
    output = output or root / "handout.pdf"
    require(output.suffix.lower() == ".pdf", "Expected a PDF output path.")
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent) as tmp:
        pdf = Path(tmp) / "proof.pdf"
        run("typst", "compile", root / "main.typ", pdf)
        labels = json.loads(run("typst", "eval", "query(metadata)", "--in", root / "main.typ", "--format", "json"))
        marks = [x.get("label") for x in labels]
        for i in ids:
            for mark in ("<" + i + ">", "<src-" + i + ">"):
                require(marks.count(mark) == 1, "Expected one " + mark)
        pages = run("pdftotext", "-enc", "UTF-8", pdf, "-").rstrip("\f").split("\f")
        norm = lambda s: re.sub(r"\s+", "", s)
        for i, p in enumerate(pages, 1):
            require(len(norm(p)) >= 20 and not re.search(r"\ufffd|□|TODO|FIXME|undefined", p),
                    "Check text on page " + str(i))
            if i > 1:
                require(not re.search(r"3banana|交接包", p), "Internal workflow leak on page " + str(i))
        for r in rows:
            require(norm(r["anchor"]) in norm("".join(pages)), "Missing text: " + r["anchor"])
            if entries[r["id"]].strip():
                require(norm(entries[r["id"]]) in norm("".join(pages)), "Prose not found in PDF: " + r["id"])
        if preview:
            preview.mkdir(parents=True, exist_ok=True)
            run("pdftoppm", "-scale-to", "1200", "-png", pdf, preview / "page")
        pdf.replace(output)
        print(len(pages), "pages;", len(ids), "topics;", sum(bool(v.strip()) for v in entries.values()),
              "prose blocks.", output)

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("action", choices=["init", "lint", "check"])
    p.add_argument("root", type=Path)
    p.add_argument("--avatar", type=Path)
    p.add_argument("--by", type=str, default=None)
    p.add_argument("--sig", type=Path)
    p.add_argument("--codex-model", type=str, default=None)
    p.add_argument("--output", type=Path)
    p.add_argument("--render", type=Path)
    p.add_argument("--final", action="store_true")
    a = p.parse_args()
    if a.action == "init":
        init(a.root, a.avatar, a.codex_model, a.by, a.sig)
    else:
        check(a.root, a.output, a.final, a.render, a.action == "lint")
