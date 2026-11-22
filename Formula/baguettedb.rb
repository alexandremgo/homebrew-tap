class Baguettedb < Formula
  desc "Data layer for your AI agents: one structured database per topic"
  homepage "https://baguettedb.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.4.0/bdb_v0.4.0_darwin_arm64.tar.gz"
      sha256 "f852acbe87c0081cffb52f8ef32851d3c300871e47aaed394740913744b4afbc"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.4.0/bdb_v0.4.0_darwin_amd64.tar.gz"
      sha256 "23cb9ed267dbc763449f40fecff9383772f6f6c7160b634a2d2927878232f670"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.4.0/bdb_v0.4.0_linux_arm64.tar.gz"
      sha256 "4ad310ddfe8af0930124c5f89fb69092c39c07e3f53839b9340f042d6f445bb7"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.4.0/bdb_v0.4.0_linux_amd64.tar.gz"
      sha256 "80ee5b53ed70b4b01c00c2b928cc2545528036b29a00e21f21654f5934c99294"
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
