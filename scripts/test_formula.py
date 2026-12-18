# SPDX-License-Identifier: GPL-3.0-only
import sys
import unittest
from pathlib import Path

from verify_formula import REPO, verify

sys.path.insert(0, str(Path(sys.argv.pop(1)).resolve() / "scripts"))
from packaging import homebrew

release = dict(tagName="v1.2.3", isDraft=False, isPrerelease=False, publishedAt="2026-01-01")
sums = {f"git-ez_v1.2.3_{os}_{arch}.tar.gz": str(i) * 64
        for i, (os, arch) in enumerate([("darwin", "amd64"), ("darwin", "arm64"),
                                       ("linux", "amd64"), ("linux", "arm64")])}
checksums = "".join(f"{digest}  {name}\n" for name, digest in sums.items())
formula = homebrew.render({"repository": REPO, "tag": "v1.2.3"}, sums)


class FormulaTests(unittest.TestCase):
    def test_upstream_formula(self):
        verify(formula, release, checksums, homebrew)

    def test_unpublished_or_wrong_version(self):
        for change in (dict(isDraft=True), dict(isPrerelease=True), dict(publishedAt=None),
                       dict(tagName="v1.2.4")):
            with self.subTest(change=change), self.assertRaises(ValueError):
                verify(formula, release | change, checksums, homebrew)

    def test_changed_formula(self):
        for changed in (formula.replace("1.2.3", "1.2.4", 2), formula.replace("1.2.3", "1.2.3-alpha.1"), formula + "exit\n",
                        formula.replace(REPO, "other/repo"), formula.replace("0"*64, "a"*64)):
            with self.assertRaises(ValueError):
                verify(changed, release, checksums, homebrew)

    def test_incomplete_or_duplicate_inventory(self):
        for invalid in ("", checksums + checksums, checksums.replace("0"*64, "invalid")):
            with self.assertRaises((KeyError, ValueError)):
                verify(formula, release, invalid, homebrew)


if __name__ == "__main__":
    unittest.main()
