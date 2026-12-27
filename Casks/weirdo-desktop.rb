cask "weirdo-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.5"
  sha256 arm:   "8ccc3f1d63a0a7fbdc5002414ec67e219a3b570059a66808ec756690e39808b0",
         intel: "f577884e573f1d4547ac5ab2d87f7ea57d7a404802433965e01df8d113a5e519"

  url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/Weirdo-#{version}-#{arch}-apple-darwin.zip"
  name "Weirdo"
  desc "Desktop IDE for Logica and Diretta"
  homepage "https://app.weirdware.net/"

  auto_updates true
  depends_on macos: :ventura

  app "Weirdo.app"
end
