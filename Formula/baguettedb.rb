class Baguettedb < Formula
  desc "Data layer for your AI agents: one structured database per topic"
  homepage "https://baguettedb.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.2/bdb_v0.5.2_darwin_arm64.tar.gz"
      sha256 "bc9c7cf9b01dd975d6093ae3f2de6cfe03de468bbdb36e4528a6568f21f9a3a4"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.2/bdb_v0.5.2_darwin_amd64.tar.gz"
      sha256 "5230b6be694994638dad59efd53e1835ec6c865e55987e5a58caabab058b248d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.2/bdb_v0.5.2_linux_arm64.tar.gz"
      sha256 "cff78cecbc8e4dfcf2ce5659d58b7cb92711edffc0523d9d706807eed1c59111"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.5.2/bdb_v0.5.2_linux_amd64.tar.gz"
      sha256 "b3e559c18cd61eb15c44ff26529a9395deb3bffbc8e7becbad6f8b291b3c88a5"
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
