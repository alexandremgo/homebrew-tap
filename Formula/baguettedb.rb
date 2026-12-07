class Baguettedb < Formula
  desc "Data layer for your AI agents: one structured database per topic"
  homepage "https://baguettedb.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.1/bdb_v0.5.1_darwin_arm64.tar.gz"
      sha256 "cf8f60715d414e56c423c0b22aea739169f1512df276ea5cdbf0eb72a0070d5d"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.1/bdb_v0.5.1_darwin_amd64.tar.gz"
      sha256 "1c5cf8853955b1b8e32daaaec621360da9071681ecad4c5f28422c655be37474"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.1/bdb_v0.5.1_linux_arm64.tar.gz"
      sha256 "e73d75efd91f95f25de27435a354f34795d917003b9af7a2b6e6078d26a2a6b7"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.1/bdb_v0.5.1_linux_amd64.tar.gz"
      sha256 "5839af8059ca35982285ba0f93e5b33ab16503a2b814cdc38016d2a8de3c0c42"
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
