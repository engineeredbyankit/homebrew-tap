cask "flacdeck" do
  version "1.4"
  sha256 "b9f24d6de421b8c6bbae488f12de8ab79801ff6cc3413fd662015ab355632380"

  url "https://github.com/engineeredbyankit/flacdeck/releases/download/#{version}/FlacDeck-#{version}.dmg"
  name "FlacDeck"
  desc "FLAC and hi-res music player"
  homepage "https://engineeredbyankit.in/app/flacdeck/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "FlacDeck.app"

  uninstall quit: "com.engineeredbyankit.flacdeck"

  zap trash: [
    "~/Library/Application Scripts/com.engineeredbyankit.flacdeck.widget",
    "~/Library/Application Support/FlacDeck",
    "~/Library/Caches/com.engineeredbyankit.flacdeck",
    "~/Library/Containers/com.engineeredbyankit.flacdeck.widget",
    "~/Library/HTTPStorages/com.engineeredbyankit.flacdeck",
    "~/Library/Preferences/com.engineeredbyankit.flacdeck.plist",
    "~/Library/Saved Application State/com.engineeredbyankit.flacdeck.savedState",
  ]

  caveats <<~EOS
    FlacDeck isn't notarized by Apple, so macOS won't open it the first time.
    Go to System Settings → Privacy & Security, scroll down and click Open Anyway.
  EOS
end
