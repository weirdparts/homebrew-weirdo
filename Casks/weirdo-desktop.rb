cask "weirdo-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "1a6273d00b7804f37a4f4f8a78b7c3acb3d172bf3b68e0081e31d3f8928d3c76",
         intel: "fa143ae3ca395b5759515b31e3dddc5dbde4c7dc8c296efce2403046378f627a"

  url "https://github.com/weirdparts/weirdo/releases/download/v#{version}/Weirdware-#{version}-#{arch}-apple-darwin.zip",
      verified: "github.com/weirdparts/weirdo/"
  name "Weirdware"
  desc "Desktop IDE for Weirdware boards"
  homepage "https://app.weirdware.net/"

  auto_updates true
  depends_on macos: :ventura

  app "Weirdware.app"
end
