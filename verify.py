"""Offline integrity checks for this research archive. No network or writes.

--receipts also requires the OpenTimestamps Python library. Bitcoin chain
membership is a separate check, e.g. with ots verify and a local full node.
"""
from argparse import ArgumentParser
from datetime import datetime, timezone
from hashlib import sha256
import json
from pathlib import Path
import re


BASE = Path(__file__).resolve().parent


def check(ok, *message):
    if not ok:
        raise ValueError(" ".join(map(str, message)))


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def manifest(path):
    listed = set()
    for line in path.read_text().splitlines():
        h, name = line.split("  ", 1)
        p = (path.parent / name).resolve()
        check(path.parent in p.parents, "External path in", path)
        check(p not in listed and digest(p) == h, "Bad digest or repeated file", p)
        listed.add(p)
    return listed


def header(hdr):
    raw = bytes.fromhex(hdr["header_hex"])
    check(len(raw) == 80, "Invalid header length")
    hh = sha256(sha256(raw).digest()).digest()[::-1].hex()
    check(hh == hdr["block_hash"], "Header hash", hh)
    check(raw[36:68][::-1].hex() == hdr["merkle_root"], "Merkle root", hh)
    tm = int.from_bytes(raw[68:72], "little")
    check(datetime.fromtimestamp(tm, timezone.utc).isoformat() == hdr["block_time_utc"],
          "Block time", hh)
    exp, mantissa = raw[75], int.from_bytes(raw[72:75], "little")
    check(3 <= exp <= 32 and 0 < mantissa < (1 << 23), "Target encoding", hh)
    target = mantissa << (8 * (exp - 3))
    check(int(hh, 16) <= target <= 65535 << 208, "Header proof of work", hh)


def proof(path, record, headers):
    from opentimestamps.core.timestamp import DetachedTimestampFile
    from opentimestamps.core.op import OpSHA256
    from opentimestamps.core.serialize import StreamDeserializationContext
    from opentimestamps.core.notary import BitcoinBlockHeaderAttestation, PendingAttestation
    from bitcoin.core import CBlockHeader

    with path.open("rb") as f:
        ts = DetachedTimestampFile.deserialize(StreamDeserializationContext(f))
    check(ts.file_hash_op == OpSHA256() and ts.file_digest.hex() == record["sha256"],
          "Receipt digest", path)
    heights, pending = set(), False
    for msg, att in ts.timestamp.all_attestations():
        if isinstance(att, BitcoinBlockHeaderAttestation):
            raw = bytes.fromhex(headers[str(att.height)]["header_hex"])
            att.verify_against_blockheader(msg, CBlockHeader.deserialize(raw))
            heights.add(att.height)
        if isinstance(att, PendingAttestation):
            pending = True
    check((heights or pending) and sorted(heights) == record["block_heights"],
          "Attestations", path)


def verify(replay):
    markdown = [*BASE.glob("*.md"), *(BASE / "lean").glob("*.md"),
                *(BASE / "lean" / "docs").glob("*.md")]
    for path in markdown:
        if path.is_file():
            text = path.read_text()
            check(r"\operatorname" not in text, "Unsupported GitHub math macro", path)
            # Markdown removes a backslash before a comma in inline math.
            check(r"\mathrm{Var}\," not in text, "Use parentheses after Var", path)
    indexes = json.loads((BASE / "index.json").read_text())
    seen, confirmed = set(), 0
    for item in indexes:
        path = (BASE / item["directory"]).resolve()
        name = item["name"]
        check(path.parent == BASE / "papers" and re.fullmatch(r"[a-z]+", name),
              "Invalid folder or stem", path)
        check(path not in seen, "Duplicate entry", path)
        seen.add(path)
        doc = path / (name + ".pdf")
        tex = path / (name + ".tex")
        man = path / "SHA256SUMS"
        check(manifest(man) == {doc, tex}, "Wrong inputs", man)
        report = json.loads((path / "report.json").read_text())
        check(report["manifest_sha256"] == digest(man), "Manifest", man)
        headers = {str(h["height"]): h for h in report["headers"]}
        for h in headers.values():
            header(h)
        entries = {p["file"]: p for p in report["proofs"]}
        check(set(entries) == {doc.name, tex.name, man.name}, "Receipt list", path)
        for f in (doc, tex, man):
            entry = entries[f.name]
            ots = f.with_name(f.name + ".ots")
            check(digest(f) == entry["sha256"] and digest(ots) == entry["proof_sha256"],
                  "Proof or file digest", f)
            if replay:
                proof(ots, entry, headers)
        check(item["pdf_sha256"] == digest(doc) and item["tex_sha256"] == digest(tex)
              and item["bitcoin_blocks"] == entries[doc.name]["block_heights"], "Index", path)
        confirmed += bool(item["bitcoin_blocks"])
    check(seen == {p.parent for p in (BASE / "papers").glob("*/*.pdf")},
          "Unlisted PDF")
    tracked = manifest(BASE / "SHA256SUMS")
    check(tracked == {p for p in (BASE / "papers").rglob("*")
                      if p.is_file() and not p.name.endswith(".bak")},
          "Archive contents differ from the top-level digest list")
    print(f"{len(seen)} PDF and TeX pairs checked, {confirmed} PDFs with Bitcoin attestations.")
    if replay:
        print("Receipt operations replayed. Chain membership requires a separate check.")


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--receipts", action="store_true")
    verify(parser.parse_args().receipts)
