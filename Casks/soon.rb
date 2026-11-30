cask "soon" do
  version "1.1.3"
  sha256 "75224ff7231589010eb3edb7a65c167ef6e97dd3d093ef076fb427ce38df3af7"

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
