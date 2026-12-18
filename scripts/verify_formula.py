# SPDX-License-Identifier: GPL-3.0-only
"""Compare the proposed formula to the upstream renderer before executing Ruby."""
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile

REPO = "nico97118/git-ez"
FORMULA = Path("Formula/git-ez.rb")


def verify(text, release, checksums, homebrew):
    tag = homebrew.formula_tag(text)
    if (release["tagName"] != tag or release["isDraft"] or release["isPrerelease"]
            or not release["publishedAt"]):
        raise ValueError("Expected a published stable release for " + tag)
    sums = {}
    for line in checksums.splitlines():
        digest, name = line.split("  ", 1)
        if name in sums or not re.fullmatch("[a-f0-9]{64}", digest):
            raise ValueError("Invalid or duplicate checksum for " + name)
        sums[name] = digest
    expected = homebrew.render({"repository": REPO, "tag": tag}, sums)
    if text != expected:
        raise ValueError("Formula differs from the upstream stable formula for " + tag)


def main():
    # Load only the pinned renderer, never code from the proposed formula.
    sys.path.insert(0, str(Path(sys.argv[1]).resolve() / "scripts"))
    from packaging import homebrew

    if FORMULA.is_symlink() or not FORMULA.is_file():
        raise ValueError("Expected a regular formula file")
    text = FORMULA.read_bytes().decode()
    tag = homebrew.formula_tag(text)
    if len(sys.argv) > 2:
        base = subprocess.run(["git", "show", f"{sys.argv[2]}:{FORMULA}"],
                              capture_output=True, text=True)
        if base.returncode == 0 and tuple(map(int, tag[1:].split("."))) < tuple(
                map(int, homebrew.formula_tag(base.stdout)[1:].split("."))):
            raise ValueError("Refusing to downgrade the stable formula")
    release = json.loads(subprocess.check_output([
        "gh", "release", "view", tag, "--repo", REPO,
        "--json", "tagName,isDraft,isPrerelease,publishedAt",
    ]))
    with tempfile.TemporaryDirectory() as directory:
        subprocess.run(["gh", "release", "download", tag, "--repo", REPO,
                        "--pattern", "SHA256SUMS", "--dir", directory], check=True)
        verify(text, release, (Path(directory) / "SHA256SUMS").read_text(), homebrew)
    print("Verified stable formula against", tag)


if __name__ == "__main__":
    main()
