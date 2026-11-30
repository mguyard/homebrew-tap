cask "soon" do
  version "1.0.0"
  sha256 "9b8c17cb0d0473bac2de336bfac2fbe8ba8b5ddb39e3a1b3d2de585c7babc94d"

  url "https://github.com/mguyard/Soon/releases/download/v#{version}/Soon.dmg"
  name "Soon"
  desc "Menu bar countdown to your next meeting, with one-shortcut join and alerts"
  homepage "https://github.com/mguyard/Soon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Soon.app"

  uninstall quit: "com.mguyard.soon"

  zap trash: [
    "~/Library/Application Support/com.mguyard.soon",
    "~/Library/Preferences/com.mguyard.soon.plist",
  ]

  caveats <<~EOS
    Soon is signed but not notarized by Apple. The first time you open it, macOS blocks it:
    open System Settings › Privacy & Security and click "Open Anyway".

    Then allow access to Calendar when Soon asks.
  EOS
end
