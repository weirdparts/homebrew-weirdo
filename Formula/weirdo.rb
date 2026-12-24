class Weirdo < Formula
  desc "Build and upload projects for Chiare and Diretta"
  homepage "https://docs.weirdware.net/"
  version "0.1.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-apple-darwin.tar.xz"
      sha256 "4cd0ea9293a210e87235a315e09c0c3e23d2ca799732245969d7e14a039e85f5"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-apple-darwin.tar.xz"
      sha256 "8d45b0d7fbe437400013be9d9ddf3a0562798abc0d5421ebc2d45db7a458652f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c593050aef620c4f76249ed8202e97aa70f33488625b74c25578299a864e856"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f52eea27c0462f3b4a785e72d6a908037beedcd2a17834b2165d1afadb0180a5"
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
