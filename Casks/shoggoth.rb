cask "shoggoth" do
  arch arm: "mac", intel: "mac-intel"

  version "0.12.3"
  sha256 arm:   "398701ce989c623c57b9e3ae83f1cf100823f7a8a412ebbb05c6345ee65d3e2a",
         intel: "c23bc48774e76c7dab8f42e7041d2b77c45293326253ff2699757c43a705630e"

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
