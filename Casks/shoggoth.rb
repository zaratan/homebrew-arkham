cask "shoggoth" do
  arch arm: "mac", intel: "mac-intel"

  version "0.12.2"
  sha256 arm:   "fd122b534555681832f598fd6112231db87c3b6698b074780e87f0d66d5eacf9",
         intel: "ea1b4a22c6ffe213508a9fc5bd26bdfd83242c34e875f5d3bd4aa9be59a867c8"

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
