cask "bakerling" do
  version "0.9.1"
  sha256 "e57ae2a092d3411f4e49d2b72f6245c8d7314abcad1d1d50e3a115eba5bea2fa"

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
