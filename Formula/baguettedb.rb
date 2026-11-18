class Baguettedb < Formula
  desc "Data layer for your AI agents: one structured database per topic"
  homepage "https://baguettedb.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.3.0/bdb_v0.3.0_darwin_arm64.tar.gz"
      sha256 "ea502c86365aa28342c3f507f972bd9f282b41c49013d994a5674eadf672afa0"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.3.0/bdb_v0.3.0_darwin_amd64.tar.gz"
      sha256 "853ea5dfd0c0d1eeb9b6ecc0160e3d838b435530f20993ca4538040bb1bd4897"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.3.0/bdb_v0.3.0_linux_arm64.tar.gz"
      sha256 "1f29c1d234c8f32650488988385927ebe73b5d8d163f2caf8c532f19132fc27c"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.3.0/bdb_v0.3.0_linux_amd64.tar.gz"
      sha256 "cfb6cb5b603088bb0b5a08eea57cfd38426facb937b0a99b1d260865d8a62f5b"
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
