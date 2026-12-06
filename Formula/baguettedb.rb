class Baguettedb < Formula
  desc "Data layer for your AI agents: one structured database per topic"
  homepage "https://baguettedb.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.0/bdb_v0.5.0_darwin_arm64.tar.gz"
      sha256 "c835f7b125d0a346884c8e231094ec568b9dabd320711df0c62f1f9b7512ee05"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.0/bdb_v0.5.0_darwin_amd64.tar.gz"
      sha256 "1c9c5a02cc5a3431940407462e98c644d3040adc57cbc854ac87525084826034"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.0/bdb_v0.5.0_linux_arm64.tar.gz"
      sha256 "2f85fe58e8215767bf8a72ab7ae28241b9078648b0d32ad11f30f835b33556aa"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.0/bdb_v0.5.0_linux_amd64.tar.gz"
      sha256 "6386fe72ca00363138a6159967dbbe4e2477e9debef57ef66d37c072087becb6"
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
