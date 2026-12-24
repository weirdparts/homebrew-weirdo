cask "weirdo-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "5c7adf212042c69cc61c58c81732af07ae464202aa486c493157d467d30ed3b8",
         intel: "2478383fe3f5d7aa94827b4c4764ba75513a776d25f8e47ec2716df5c4c8a4e0"

  url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/Weirdo-#{version}-#{arch}-apple-darwin.zip"
  name "Weirdo"
  desc "Desktop IDE for Chiare and Diretta"
  homepage "https://app.weirdware.net/"

  auto_updates true
  depends_on macos: :ventura

  app "Weirdo.app"
end
