cask "nova-browser" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "c6b6e5d0b54b6522100b709a71df86d1786226a6b59f6b1406f0e3baf127aa17",
         intel: "b28d2eabee676175e0e53140c55f52ad198cdb46c727ac052121ed5031f7ffe5"

  url "https://github.com/unitybtw/nova-browser/releases/download/v#{version}/Nova-Browser-#{arch}.dmg",
      verified: "github.com/unitybtw/nova-browser/"
  name "Nova Browser"
  desc "Sovereign, AI-native desktop web browser with on-device WebGPU inference"
  homepage "https://nova-browser.org"

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Nova Browser.app"

  zap trash: [
    "~/Library/Application Support/nova-browser",
    "~/Library/Caches/com.nova.browser",
    "~/Library/Preferences/com.nova.browser.plist",
    "~/Library/Saved Application State/com.nova.browser.savedState",
  ]
end
