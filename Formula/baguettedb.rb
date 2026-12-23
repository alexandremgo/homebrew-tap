class Baguettedb < Formula
  desc "Data layer for your AI agents: one structured database per topic"
  homepage "https://baguettedb.com"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.7.0/bdb_v0.7.0_darwin_arm64.tar.gz"
      sha256 "9428d0929ff4af4904a4aab00dc59c11605d971a9ae2ae957d2704505d5ff3ba"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.7.0/bdb_v0.7.0_darwin_amd64.tar.gz"
      sha256 "08aa3d20850429c24beb4df40b81f32746793a386692e407e57043b001ec02ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.7.0/bdb_v0.7.0_linux_arm64.tar.gz"
      sha256 "09f18d90bdeb8fd73098f792111b63fef286246f1b8c8e4d0e00784696f6313a"
    end
    on_intel do
      url "https://github.com/alexandremgo/baguettedb/releases/download/v0.7.0/bdb_v0.7.0_linux_amd64.tar.gz"
      sha256 "bfa2d21fc06651056bf12bd76121e227ed11ecac5abad4331a97a3537629acc3"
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
