cask "nova-browser" do
  arch arm: "arm64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "3d5808e100a07203c167bc735e923d8ca138aa8604994cea5924c0d9a41bb13c",
         intel: "a1a2a2e12ff9a786afd61cfa8bb69a65aa5ac66f564c14376d7febb4d80966e6"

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
