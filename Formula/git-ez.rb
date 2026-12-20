# SPDX-License-Identifier: GPL-3.0-only
class GitEz < Formula
  desc "AI-assisted native Git integration"
  homepage "https://github.com/nico97118/git-ez"
  license "GPL-3.0-only"
  depends_on "git"

  on_macos do
    depends_on macos: :ventura
    on_intel do
      url "https://github.com/nico97118/git-ez/releases/download/v0.4.0/git-ez_v0.4.0_darwin_amd64.tar.gz"
      sha256 "3024d720a7c14d958c535834fd1a278695745c4e40e26c031899eb8dd74d4cc5"
    end
    on_arm do
      url "https://github.com/nico97118/git-ez/releases/download/v0.4.0/git-ez_v0.4.0_darwin_arm64.tar.gz"
      sha256 "bef812e2fc44f6d3e415f1f71de093ed23e351c2e0fc4bc7a3892d22be4f1655"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nico97118/git-ez/releases/download/v0.4.0/git-ez_v0.4.0_linux_amd64.tar.gz"
      sha256 "ad7455c54a2e24732137db1e8af019dc89a307dcd6a07f94b24095bd564c653f"
    end
    on_arm do
      url "https://github.com/nico97118/git-ez/releases/download/v0.4.0/git-ez_v0.4.0_linux_arm64.tar.gz"
      sha256 "7c3b75f97b2c6dac69e6be759162571eb9d5aca765d4f79aece2a425714c0efd"
    end
  end

  def install
    bin.install "git-ez"
    man1.install "docs/man/git-ez.1"
    doc.install "README.md", "LICENSE", "NOTICE", "source.txt", "build.json",
                "dependencies.json", "sbom.cdx.json", "third_party"
  end

  test do
    assert_equal "git-ez v0.4.0", shell_output("#{bin}/git-ez --version").strip
    assert_match "usage: git ez", shell_output("#{bin}/git-ez --help")
    assert_path_exists man1/"git-ez.1"
  end
end
