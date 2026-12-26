class Weirdo < Formula
  desc "Build and upload projects for Logica and Diretta"
  homepage "https://docs.weirdware.net/"
  version "0.1.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-apple-darwin.tar.xz"
      sha256 "5dc7ecf2f9201e048bd85e390d3bbebb2d429b2689cfeee42f98c8b024e49751"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-apple-darwin.tar.xz"
      sha256 "cda24dc549e303aee7233c766c409dbcc81d79df8b51e53ba96c4f89911664f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "484626ebe9d6322c7596847ea0d662d74d824139c5decae455801ace598aae32"
    end

    on_intel do
      url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/weirdo-#{version}-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5187c5c2a0624292c3f1528838afe956eac19abe3fbb57e21830f523c0ca5acd"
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
