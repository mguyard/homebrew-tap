cask "recto" do
  version "1.0"
  sha256 "c420cb79517e8ff49feab3396405a6a7394a6d5f062cb9cf8fd106f20f61a6cc"

  url "https://github.com/mguyard/Recto/releases/download/v#{version}/Recto.dmg"
  name "Recto"
  desc "Turn a selected email signature or business card into a contact card"
  homepage "https://github.com/mguyard/Recto"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Recto.app"

  uninstall quit: "com.mguyard.recto"

  zap trash: "~/Library/Preferences/com.mguyard.recto.plist"

  caveats <<~EOS
    Recto is signed but not notarized by Apple. The first time you open it, macOS blocks it:
    open System Settings › Privacy & Security and click "Open Anyway".

    Then allow Accessibility and Contacts when Recto asks.
  EOS
end
