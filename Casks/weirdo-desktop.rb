cask "weirdo-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.4"
  sha256 arm:   "144873bfdf702b117e0b116247cd5a36104a3f3697e4dceba95cac865f5dc03a",
         intel: "6cbf1083e12fd07dcc9157c3656a75263ba6865fb850ac22a5b69500d4fa38ee"

  url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/Weirdo-#{version}-#{arch}-apple-darwin.zip"
  name "Weirdo"
  desc "Desktop IDE for Logica and Diretta"
  homepage "https://app.weirdware.net/"

  auto_updates true
  depends_on macos: :ventura

  app "Weirdo.app"
end
