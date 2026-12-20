class Baguettedb < Formula
  desc "Data layer for your AI agents: one structured database per topic"
  homepage "https://baguettedb.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.6.0/bdb_v0.6.0_darwin_arm64.tar.gz"
      sha256 "cc55f634a349e1a4f87994647b7c771d9ad0215bfe7c9eaed78d01076873d959"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.6.0/bdb_v0.6.0_darwin_amd64.tar.gz"
      sha256 "6ba9a1a9b21c7a7204235204c0b49645fcbcca078c079e0cb5f74d7947daf91f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.6.0/bdb_v0.6.0_linux_arm64.tar.gz"
      sha256 "ba2c85f9ca8a04e8d0e2b5065c1b120168b9f44eec1df4ebc792b90dea0a5a36"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.6.0/bdb_v0.6.0_linux_amd64.tar.gz"
      sha256 "2748023b7ae0038f219aedc1748422a9f00613dcb9a90daf51c0c43dd343d728"
    end
  end

  def install
    bin.install "bdb"
    bin.install_symlink "bdb" => "baguettedb"
    prefix.install "LICENSE.md", "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bdb version")
    assert_match version.to_s, shell_output("#{bin}/baguettedb version")
  end
end
