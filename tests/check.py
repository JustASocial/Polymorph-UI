"""Run the production Luau logic without launching Roblox. Requires the Luau CLI."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

tests = Path(__file__).resolve().parent
bundle = (tests.parent / "Polymorph.luau").read_text(encoding="utf-8").rstrip()
entry = 'return getModule("Init")'
assert bundle.endswith(entry)
checks = (tests / "appearance.spec.luau").read_text(encoding="utf-8")
with TemporaryDirectory() as directory:
    path = Path(directory) / "check.luau"
    path.write_text(bundle[:-len(entry)] + checks, encoding="utf-8")
    subprocess.run(["luau", str(path)], check=True)
