"""Recreate this unit's Lake path overrides from a pinned shared Mathlib checkout."""

import argparse
import json
import subprocess
from pathlib import Path


def git(directory, *args):
    return subprocess.check_output(["git", "-C", directory, *args], text=True).strip()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mathlib", type=Path, help="checkout with dependencies under .lake/packages")
    root = parser.parse_args().mathlib.expanduser().resolve()
    project = Path(__file__).resolve().parents[1]
    manifest = json.loads((project / "lake-manifest.json").read_text())
    overrides = []
    for entry in manifest["packages"]:
        name = entry["name"]
        directory = root if name == "mathlib" else root / ".lake" / "packages" / name
        if not (directory / ".git").exists():
            raise SystemExit(f"{name} has no checkout at {directory}")
        actual = git(directory, "rev-parse", "HEAD")
        if actual != entry["rev"]:
            raise SystemExit(f"{name} at {actual} differs from the lock {entry['rev']}")
        if git(directory, "status", "--porcelain"):
            raise SystemExit(f"{name} has local changes in {directory}")
        license_name = {"Cli": "cli", "mathlib": "mathlib"}.get(name, "apache")
        saved = project.parent / "input" / "license" / f"{license_name}.txt"
        if saved.read_bytes() != (directory / "LICENSE").read_bytes():
            raise SystemExit(f"{name} license differs from {saved}")
        print(f"{name} {actual}")
        fields = ("name", "scope", "inherited", "configFile", "manifestFile")
        package = {field: entry[field] for field in fields}
        overrides.append(dict(package, type="path", dir=str(directory)))

    data = {"schemaVersion": "1.2.0", "packages": overrides}
    target = project / ".lake" / "package-overrides.json"
    target.parent.mkdir(exist_ok=True)
    if target.exists():
        if json.loads(target.read_text()) != data:
            raise SystemExit(f"Refusing to overwrite different overrides at {target}")
        print("Existing overrides match the lock.")
    else:
        with target.open("x") as out:
            print(json.dumps(data, indent=2), file=out)
        print("Created .lake/package-overrides.json.")


if __name__ == "__main__":
    main()
