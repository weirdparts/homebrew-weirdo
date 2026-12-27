class Weirdo < Formula
  desc "Build and upload projects for Logica and Diretta"
  homepage "https://docs.weirdware.net/"
  version "0.1.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-apple-darwin.tar.xz"
      sha256 "9923ae91177821818a3ffe31e4548b1f5306df49c57be4a958e79bf2f2179477"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-apple-darwin.tar.xz"
      sha256 "19ac6de5f1ae7446ba42311b6917e0fef5457b9605c87f89c3da41bf0f50a4a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "22a2fca80e1eb46a80ed4180456b65dd30b29676aadc9ca2a9f0fed717304034"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bc41581887a72dbcb8401f2729a2956cdd2532760b7b16098b5cb98001281421"
    end
  end

  def install
    bin.install "weirdo"
  end

  test do
    system bin/"weirdo", "init", "blink", "--board", "logica", "--runtime", "rust"
    assert_path_exists testpath/"blink/weird.toml"
  end
end
