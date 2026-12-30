cask "bakerling" do
  version "0.15.0"
  sha256 "416212976281a79e8e5412fa486a2f82fa589f022caa81aa9e7b31e8687ade13"

  url "https://api.bakerling.com/download/Bakerling-#{version}-universal.dmg"
  name "Bakerling"
  desc "Dictation that works in any app"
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
