class Baguettedb < Formula
  desc "Data layer for your AI agents: one structured database per topic"
  homepage "https://baguettedb.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.8.0/bdb_v0.8.0_darwin_arm64.tar.gz"
      sha256 "0240d8af5e9fd443032e887f4ea5645c128dd47ace3e9059137b6938a4746c92"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.8.0/bdb_v0.8.0_darwin_amd64.tar.gz"
      sha256 "0351d9e782dc93db7ffafd1cdb3e200407bebcd1860258bc9e5ef6cc16282476"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.8.0/bdb_v0.8.0_linux_arm64.tar.gz"
      sha256 "bef5d451040deb5012383045a4fd42f4e630281544137adc54256620094cd118"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.8.0/bdb_v0.8.0_linux_amd64.tar.gz"
      sha256 "705beb159d16d5cb4d2d83e4d72be3cf248138443e74815cb9f36adab006b6bf"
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
