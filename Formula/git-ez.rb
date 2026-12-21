# SPDX-License-Identifier: GPL-3.0-only
class GitEz < Formula
  desc "AI-assisted native Git integration"
  homepage "https://github.com/nico97118/git-ez"
  license "GPL-3.0-only"
  depends_on "git"

  on_macos do
    depends_on macos: :ventura
    on_intel do
      url "https://github.com/nico97118/git-ez/releases/download/v0.5.0/git-ez_v0.5.0_darwin_amd64.tar.gz"
      sha256 "735b11880baad42c7256db01e6c9e3de014cead2002f336f90fea9fd2383f7af"
    end
    on_arm do
      url "https://github.com/nico97118/git-ez/releases/download/v0.5.0/git-ez_v0.5.0_darwin_arm64.tar.gz"
      sha256 "f1c754f0921b6ddb2c1726be7e82664978b1ebd77b58f8e9bbfa990b059941ff"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nico97118/git-ez/releases/download/v0.5.0/git-ez_v0.5.0_linux_amd64.tar.gz"
      sha256 "b7ba9b4ab81eb2b624cb6cd41d69d98ed472151988dee2ddf4cf5d036f024f20"
    end
    on_arm do
      url "https://github.com/nico97118/git-ez/releases/download/v0.5.0/git-ez_v0.5.0_linux_arm64.tar.gz"
      sha256 "f5824995a0be6f3fe3f4c76391725bdf1265c2235d94097b928e7e7582e01515"
    end
  end

  def install
    bin.install "git-ez"
    man1.install "docs/man/git-ez.1"
    doc.install "README.md", "LICENSE", "NOTICE", "source.txt", "build.json",
                "dependencies.json", "sbom.cdx.json", "third_party"
  end

  test do
    assert_equal "git-ez v0.5.0", shell_output("#{bin}/git-ez --version").strip
    assert_match "usage: git ez", shell_output("#{bin}/git-ez --help")
    assert_path_exists man1/"git-ez.1"
  end
end
