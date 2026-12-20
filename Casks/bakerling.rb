cask "bakerling" do
  version "0.8.0"
  sha256 "c98682665169f0b93f982be9972440219367243ea2135ee26297796f77a38b08"

  url "https://api.bakerling.com/download/Bakerling-#{version}-universal.dmg"
  name "Bakerling"
  desc "Rewrites selected text into a stronger AI prompt, anywhere on your Mac"
  homepage "https://bakerling.com/"

  livecheck do
    url "https://api.bakerling.com/update/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  # Bakerling updates itself; `brew upgrade --greedy` still works.
  auto_updates true

  app "Bakerling.app"

  uninstall quit: "com.bakerling.desktop"

  zap trash: [
    "~/Library/Application Support/Bakerling",
    "~/Library/Caches/com.bakerling.desktop",
    "~/Library/Preferences/com.bakerling.desktop.plist",
    "~/Library/Saved Application State/com.bakerling.desktop.savedState",
    "~/Library/WebKit/com.bakerling.desktop",
  ]
end
