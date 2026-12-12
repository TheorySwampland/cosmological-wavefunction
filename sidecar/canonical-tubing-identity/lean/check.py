"""Check the distributed files and recorded judgements offline, without running Lean."""

import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent
OUT = ROOT / "output"
RECORD = OUT / "verification"
NS = "ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity"
MOD = OUT.joinpath(*NS.split("."))
NAME = "canonical_tubing_identity"
MANIFEST_HASH = "c0744878073fb585977219884139194c7bc8f1211cff416b3430ca9d48ac304c"
AXIOMS = {"propext", "Quot.sound", "Classical.choice"}
CHECKERS = {"Lean default", "Lean paranoid", "lean4lean", "nanoda", "con-leche", "con-ron"}


def require(condition, detail):
    if not condition:
        raise SystemExit("Mismatch: " + detail)


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def header(path):
    source = path.read_text(encoding="utf-8")
    begin = source.index("theorem " + NAME + " ")
    return source[begin : source.index(" := by", begin)]


def main():
    manifest = RECORD / "source.sha256"
    require(digest(manifest) == MANIFEST_HASH, "release manifest")
    lines = manifest.read_text(encoding="utf-8").splitlines()
    for line in lines:
        expected, name = line.split("  ", 1)
        require(digest(OUT / name) == expected, name)
    print(f"{len(lines)} pinned files match SHA-256.")

    require(header(ROOT / "input/Challenge.lean") == header(MOD / "Solution.lean"),
            "declaration header")
    config = json.loads((OUT / "comparator.json").read_bytes())
    require(config["solution_module"] == NS + ".Solution", "solution")
    require(config["challenge_module"] == "Challenge", "challenge")
    require(config["theorem_names"] == [NS + "." + NAME], "target")
    require(set(config["permitted_axioms"]) == AXIOMS, "permitted axioms")
    audit = (RECORD / "audit.log").read_text(encoding="utf-8")
    pattern = "'" + re.escape(NS + "." + NAME) + r"' depends on axioms: \[([^\]]+)\]"
    found = re.search(pattern, audit)
    require(found and {a.strip() for a in found[1].split(",")} == AXIOMS, "axiom log")
    print("Challenge and solution headers agree. Recorded axioms match the configuration.")

    for name, kernels in (("incremental", {"Lean default"}), ("paranoid", CHECKERS)):
        data = json.loads((RECORD / (name + ".json")).read_bytes())
        report = data["report"]
        require(data["judgement"] == "accepted" and data["sandboxed"] is False, name)
        for key, expected in config.items():
            require(report["config"][key] == expected, name + " " + key)
        for step in ("resolve_dependencies", "build_challenge", "build_solution",
                     "export_challenge", "export_solution", "compare_statements", "check_axioms"):
            require(report[step]["judgement"] == "success", name + " " + step)
        require(set(report["kernel_reports"]) == kernels, name + " checker list")
        for checker in kernels:
            require(report["kernel_reports"][checker]["judgement"] == "success", checker)
        print(f"{name}: recorded acceptance, {len(kernels)} checker(s), sandboxed=false.")
    print("Archive inspection only. No Lean process was started.")


if __name__ == "__main__":
    main()
