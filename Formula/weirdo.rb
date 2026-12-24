class Weirdo < Formula
  desc "Build and upload projects for Chiare and Diretta"
  homepage "https://docs.weirdware.net/"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-apple-darwin.tar.xz"
      sha256 "2596f30ff6d09ee55238c958a7b3dd4eacb9307a61178115a4cfc1b06c7ed014"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-apple-darwin.tar.xz"
      sha256 "ddb921c3f309beb45412c8cfa7b089a8a1d04807ffb3c73cd7f0feecfa0f5b9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9fe9927cd53c3830c4474c5776f95801ce8fcb33c3623685c6d458e0800f14b4"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "54cce6fc866cf59f425294ae8741a9d2d81f187c9fc11b76dc3c6852b99f2062"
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
