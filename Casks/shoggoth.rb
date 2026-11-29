cask "shoggoth" do
  arch arm: "mac", intel: "mac-intel"

  version "0.12.0"
  sha256 arm:   "93fdfee756608b821cdb6b6f8b6f246dbd19d4cf93073b38ea5cbdcfd89509fb",
         intel: "531e18dabbf2fa1aae85be499c87114cd5e1bd9ea984f916abc91859d5d6323c"

  url "https://github.com/tokeeto/shoggoth/releases/download/v#{version}/Shoggoth-#{arch}.zip"
  name "Shoggoth"
  desc "Card creation tool for Arkham Horror: The Card Game"
  homepage "https://github.com/tokeeto/shoggoth"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Shoggoth.app"

  zap trash: [
    "~/Library/Application Support/Shoggoth",
    "~/Library/Caches/com.tokeeto.shoggoth",
    "~/Library/Preferences/com.tokeeto.shoggoth.plist",
    "~/Library/Saved Application State/com.tokeeto.shoggoth.savedState",
  ]
end
