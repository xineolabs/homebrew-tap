cask "tori" do
  version "0.1.0"
  sha256 "6c9ce8c7594fe0cc08922133b7d60017b273d4c3c16eee49749c02642f62e278"

  url "https://toritheapp.com/download/Tori-#{version}.dmg"
  name "Tori"
  desc "Screenshots, pinned images and clipboard history in the menu bar"
  homepage "https://toritheapp.com/"

  livecheck do
    url "https://toritheapp.com/download/version.txt"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sonoma

  app "Tori.app"

  uninstall quit: "app.tori.mac"

  zap trash: [
    "~/Library/Application Support/Tori",
    "~/Library/Caches/app.tori.mac",
    "~/Library/Preferences/app.tori.mac.plist",
    "~/Library/Saved Application State/app.tori.mac.savedState",
  ]
end
