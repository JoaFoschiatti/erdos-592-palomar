"""Build untrusted combinatorial witnesses, with no network access."""
from hashlib import sha256, file_digest
from pathlib import Path
import os
import shutil
import subprocess
import sys
import tempfile

source = Path(__file__).resolve().parent
expected = source / "expected.sha256"


def verify(folder):
    for line in expected.read_text().splitlines():
        digest, name = line.split()
        with (folder / name).open("rb") as f:
            if file_digest(f, "sha256").hexdigest() != digest:
                raise ValueError(f"Unexpected certificate data in {name}")


def generate(folder):
    compiler = (os.environ.get("CXX") or shutil.which("g++") or shutil.which("c++")
                or shutil.which("clang++"))
    if not compiler:
        raise RuntimeError("Set CXX to a C++17 compiler")
    profiles = source / "perfiles.txt"
    factors = source / "factores.txt"
    tables = folder / "datos"
    tables.mkdir()
    for name, inputs in (
        ("deducir", [factors]),
        ("prelocales", [factors]),
        ("prepro", [factors]),
        ("preespejo", [factors]),
        ("universal", [profiles, factors]),
        ("cabeceras", [profiles, factors]),
    ):
        program = folder / name
        command = [compiler, "-O3", "-std=c++17", "-I", source, source / (name + ".cpp"),
                   "-o", program]
        print("Compiling and running", name, flush=True)
        result = subprocess.run(command, cwd=folder, capture_output=True)
        if result.returncode:
            if not (sys.platform.startswith("linux") and "clang++" in compiler and
                    b"-lstdc++" in result.stderr):
                raise RuntimeError(result.stderr.decode(errors="replace"))
            # Some Linux installations only provide the versioned runtime.
            subprocess.run(command + ["-nostdlib++", "-l:libstdc++.so.6"], cwd=folder, check=True)
        subprocess.run([program, *inputs, tables], cwd=folder, check=True)
    subprocess.run([sys.executable, "-B", source / "rutas.py"], cwd=folder, check=True)


def main(out):
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=out) as tmp:
        folder = Path(tmp)
        generate(folder)
        verify(folder)
        destination = out / "datos"
        destination.mkdir(exist_ok=True)
        for artifact in (folder / "datos").iterdir():
            artifact.replace(destination / artifact.name)
    (out / "ready").write_text(sha256(expected.read_bytes()).hexdigest() + "\n")


if __name__ == "__main__":
    main(Path(sys.argv[1]).resolve())
