class Weirdo < Formula
  desc "Build and upload projects for Weirdware boards"
  homepage "https://docs.weirdware.net/"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-apple-darwin.tar.xz"
      sha256 "e9da02941e8b0e05baba56e5c4055a9028fa049dcb21d48d3d0e1c9127e5acf2"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-apple-darwin.tar.xz"
      sha256 "f49521a2ea6a298770314bbeaa4c308712414a0df7d4b52ce2684b658b8aa850"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bbdbadd3c441e7175cea957c55a0a0cae7a793d043d421802ba28ec318115194"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e3831515fff1ce5f8ae913827bfeae090365cb58be8b7e6cbf30c8eb47a02dfe"
    end
  end

  def install
    bin.install "weirdo"
  end

  test do
    system bin/"weirdo", "init", "blink", "--board", "chiare", "--runtime", "rust"
    assert_path_exists testpath/"blink/weird.toml"
  end
end
