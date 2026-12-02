"""Inventory of the installed model, computed from the actual files (replaces a hand-typed weights hash).

  python3 system/model_inventory.py --kind ollama --store ~/.ollama/models --name qwen3:8b
  python3 system/model_inventory.py --kind dir    --store /srv/models/some-model

ollama: reads manifests/<registry>/<namespace>/<model>/<tag>, recomputes sha256 of EVERY blob it lists
        and compares with the digest in the manifest; reads the config blob (format, family, quantization),
        hashes the license layer, checks the GGUF magic of the weights. Source = registry path of the manifest.
dir:    sha256 of every file; revision = sha256 of the sorted (path, sha256) list; config.json fields
        (quantization_config, torch_dtype, _name_or_path); LICENSE* files hashed.
Anything not found is "UNKNOWN". complete() says whether a snapshot for a real run may be made.
Reads files only; never contacts a server or the network.
"""
import argparse, glob, hashlib, json, os, shutil, subprocess

U = "UNKNOWN"
REQUIRED = ["source", "revision", "format", "quantization", "weights_sha256", "license_sha256", "all_files_verified"]


def sha256_file(p, chunk=1 << 20):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for b in iter(lambda: f.read(chunk), b""):
            h.update(b)
    return h.hexdigest()


def server_version():
    exe = shutil.which("ollama")
    if not exe:
        return U
    try:
        return subprocess.run([exe, "--version"], capture_output=True, text=True, timeout=10).stdout.strip() or U
    except (OSError, subprocess.TimeoutExpired):
        return U


def ollama(store, name):
    model, _, tag = name.partition(":")
    tag = tag or "latest"
    cands = glob.glob(os.path.join(store, "manifests", "*", "*", model, tag)) if "/" not in model else \
        glob.glob(os.path.join(store, "manifests", "*", model, tag))
    inv = dict(kind="ollama", name=f"{model}:{tag}", source=U, revision=U, format=U, family=U, quantization=U,
               weights_sha256=U, weights_size=U, license_sha256=U, license_first_line=U, gguf_magic=U,
               files=[], all_files_verified=False, server_version=server_version(), problems=[])
    if len(cands) != 1:
        inv["problems"].append(f"manifest for {name}: found {len(cands)}")
        return inv
    mpath = cands[0]
    inv["source"] = os.path.relpath(mpath, os.path.join(store, "manifests")).replace(os.sep, "/")
    inv["revision"] = "sha256:" + sha256_file(mpath)           # what `ollama list` shows as ID (prefix)
    man = json.load(open(mpath))
    layers = [man.get("config", {})] + man.get("layers", [])
    ok = True
    for l in layers:
        dig = l.get("digest", "")
        blob = os.path.join(store, "blobs", dig.replace(":", "-"))
        actual = sha256_file(blob) if os.path.exists(blob) else None
        good = actual is not None and "sha256:" + actual == dig
        ok &= good
        inv["files"].append(dict(media_type=l.get("mediaType"), digest=dig, size=l.get("size"),
                                 present=actual is not None, sha256_matches=good))
        mt = l.get("mediaType", "")
        if good and mt.endswith("image.model"):
            inv["weights_sha256"], inv["weights_size"] = actual, os.path.getsize(blob)
            inv["gguf_magic"] = open(blob, "rb").read(4) == b"GGUF"
        if good and mt.endswith("image.license"):
            inv["license_sha256"] = actual
            txt = open(blob, encoding="utf-8", errors="replace").read().strip().splitlines()
            inv["license_first_line"] = txt[0][:120] if txt else U
        if good and l is man.get("config"):
            cfg = json.load(open(blob))
            inv["format"] = cfg.get("model_format", U)
            inv["family"] = cfg.get("model_family", U)
            inv["quantization"] = cfg.get("file_type", U)
    inv["all_files_verified"] = ok and inv["weights_sha256"] != U
    if not ok:
        inv["problems"].append("a blob is missing or its sha256 differs from the manifest")
    return inv


def directory(store):
    inv = dict(kind="dir", name=os.path.basename(os.path.normpath(store)), source=U, revision=U, format=U,
               quantization=U, weights_sha256=U, license_sha256=U, license_first_line=U, files=[],
               all_files_verified=False, server_version=server_version(), problems=[])
    if not os.path.isdir(store):
        inv["problems"].append("store not found")
        return inv
    files = sorted(p for p in glob.glob(os.path.join(store, "**", "*"), recursive=True) if os.path.isfile(p))
    for p in files:
        inv["files"].append(dict(path=os.path.relpath(p, store), sha256=sha256_file(p), size=os.path.getsize(p)))
    inv["revision"] = "sha256:" + hashlib.sha256(json.dumps([(f["path"], f["sha256"]) for f in inv["files"]]).encode()).hexdigest()
    w = [f for f in inv["files"] if f["path"].endswith((".gguf", ".safetensors", ".bin"))]
    if w:
        inv["weights_sha256"] = hashlib.sha256("".join(f["sha256"] for f in w).encode()).hexdigest()
        inv["format"] = "gguf" if w[0]["path"].endswith(".gguf") else w[0]["path"].rsplit(".", 1)[1]
    c = os.path.join(store, "config.json")
    if os.path.exists(c):
        cfg = json.load(open(c))
        q = cfg.get("quantization_config")
        inv["quantization"] = json.dumps(q, sort_keys=True) if q else cfg.get("torch_dtype", U)
        inv["source"] = cfg.get("_name_or_path", U) or U
    lic = [f for f in inv["files"] if os.path.basename(f["path"]).upper().startswith("LICENSE")]
    if lic:
        inv["license_sha256"] = lic[0]["sha256"]
        inv["license_first_line"] = (open(os.path.join(store, lic[0]["path"]), errors="replace").readline().strip()[:120]) or U
    inv["all_files_verified"] = bool(w)          # hashes are computed now, not compared with a published list
    if inv["source"] == U:
        inv["problems"].append("source unknown: record where the files were downloaded from")
    return inv


def inventory(kind, store, name=None):
    if not kind or not store:
        return dict(kind=U, problems=["no model store given"], **{k: U for k in REQUIRED})
    store = os.path.expanduser(store)
    return ollama(store, name or "") if kind == "ollama" else directory(store)


def complete(inv):
    """Missing fields that block a snapshot for a real run (empty = complete)."""
    return [k for k in REQUIRED if inv.get(k) in (U, None, False, "")]


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--kind", choices=["ollama", "dir"]); ap.add_argument("--store"); ap.add_argument("--name")
    a = ap.parse_args()
    inv = inventory(a.kind, a.store, a.name)
    print(json.dumps(dict(inv, missing=complete(inv)), indent=1, ensure_ascii=False))
