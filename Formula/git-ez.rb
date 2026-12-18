# SPDX-License-Identifier: GPL-3.0-only
class GitEz < Formula
  desc "AI-assisted native Git integration"
  homepage "https://github.com/nico97118/git-ez"
  version "0.3.0"
  license "GPL-3.0-only"
  depends_on "git"
  on_macos do
    depends_on macos: :ventura
  end

  on_macos do
    on_intel do
      url "https://github.com/nico97118/git-ez/releases/download/v0.3.0/git-ez_v0.3.0_darwin_amd64.tar.gz"
      sha256 "85762dc10f975220196888a08737e24b1cd1a1d3dd94434d5f7adc81f58cdf48"
    end
    on_arm do
      url "https://github.com/nico97118/git-ez/releases/download/v0.3.0/git-ez_v0.3.0_darwin_arm64.tar.gz"
      sha256 "3bd9c569171c6b696e5ae4810d9ec4d3fb505630e76a25083e2b58c997e96fc1"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/nico97118/git-ez/releases/download/v0.3.0/git-ez_v0.3.0_linux_amd64.tar.gz"
      sha256 "5366ab84ff4309244899b1ade0824ab9e90b5004f587406f95dea6bb8680c43d"
    end
    on_arm do
      url "https://github.com/nico97118/git-ez/releases/download/v0.3.0/git-ez_v0.3.0_linux_arm64.tar.gz"
      sha256 "4e381944fba2e114e72156eda03136fb341a28c804ef3b7f54e566e69cc2eb34"
    end
  end

  def install
    bin.install "git-ez"
    man1.install "docs/man/git-ez.1"
    doc.install "README.md", "LICENSE", "NOTICE", "source.txt", "build.json", "dependencies.json", "sbom.cdx.json", "third_party"
  end

  test do
    assert_equal "git-ez v0.3.0", shell_output("#{bin}/git-ez --version").strip
    assert_match "usage: git ez", shell_output("#{bin}/git-ez --help")
    assert_path_exists man1/"git-ez.1"
  end
end
