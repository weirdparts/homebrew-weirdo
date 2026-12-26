cask "weirdo-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.3"
  sha256 arm:   "1411ed7d808015a3a8e285d2c0ba1675f443e947957f5b52611515a70f662e48",
         intel: "5ae1f7c97177cf832d14cf47512ba4cc5b9f6c23dd9d531ddca4b046d542154f"

  url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/Weirdo-#{version}-#{arch}-apple-darwin.zip"
  name "Weirdo"
  desc "Desktop IDE for Logica and Diretta"
  homepage "https://app.weirdware.net/"

  auto_updates true
  depends_on macos: :ventura

  app "Weirdo.app"
end
