# SPDX-License-Identifier: GPL-3.0-only
class GitEz < Formula
  desc "AI-assisted native Git integration"
  homepage "https://github.com/nico97118/git-ez"
  license "GPL-3.0-only"
  depends_on "git"

  on_macos do
    depends_on macos: :ventura
    on_intel do
      url "https://github.com/nico97118/git-ez/releases/download/v0.3.2/git-ez_v0.3.2_darwin_amd64.tar.gz"
      sha256 "55e2180710c854d272ee1eb3fb11693a292ef1e432f7c788c31866127a0bc783"
    end
    on_arm do
      url "https://github.com/nico97118/git-ez/releases/download/v0.3.2/git-ez_v0.3.2_darwin_arm64.tar.gz"
      sha256 "a4fe71835f819f65e12c0a316e78adf7d77634a5aab932a66ef8821030070dea"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nico97118/git-ez/releases/download/v0.3.2/git-ez_v0.3.2_linux_amd64.tar.gz"
      sha256 "31988a921a14631f06583a44a3e3a5337c569ec93b52c19fbc235f0157d89d4d"
    end
    on_arm do
      url "https://github.com/nico97118/git-ez/releases/download/v0.3.2/git-ez_v0.3.2_linux_arm64.tar.gz"
      sha256 "00f9d37995e3f0b7e0619fc3d1288fe4210f220bc954c428d8556aacc16ebc71"
    end
  end

  def install
    bin.install "git-ez"
    man1.install "docs/man/git-ez.1"
    doc.install "README.md", "LICENSE", "NOTICE", "source.txt", "build.json",
                "dependencies.json", "sbom.cdx.json", "third_party"
  end

  test do
    assert_equal "git-ez v0.3.2", shell_output("#{bin}/git-ez --version").strip
    assert_match "usage: git ez", shell_output("#{bin}/git-ez --help")
    assert_path_exists man1/"git-ez.1"
  end
end
