class Weirdo < Formula
  desc "Build and upload projects for Chiare and Diretta"
  homepage "https://docs.weirdware.net/"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-apple-darwin.tar.xz"
      sha256 "cd465968a6b84cb4f5cbeac97ae9321855f06d8efc21d81b6c3169f275027074"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-apple-darwin.tar.xz"
      sha256 "60e62ca78b0d46a4540ba72b6d6bcbcd198500e9d5650d71fd43d0ea327bd806"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3a97dfb99f8c5ef88d4cf76df91bab6eea1a8054e3043e17e70abe74061ecfc0"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "567fc05895c0d363c98b07ab41280e94428c441ef60d504ef98791ea2a0255b1"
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
