cask "weirdo-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "2634603a9dca965d20b003acd333a07d65c2285128645e9b1e604c92323bd916",
         intel: "4e85aa6d093024167f13647ed919942269ac10085bc85a5e8aec5cb94f33fe62"

  url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/Weirdo-#{version}-#{arch}-apple-darwin.zip"
  name "Weirdo"
  desc "Desktop IDE for Chiare and Diretta"
  homepage "https://app.weirdware.net/"

  auto_updates true
  depends_on macos: :ventura

  app "Weirdo.app"
end
