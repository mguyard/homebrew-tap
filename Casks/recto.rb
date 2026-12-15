cask "recto" do
  version "1.3.0"
  sha256 "16ec7825e4a67c5d8ca1bda1d2e1a8c5032f34ff9cc84e4e70c683e3a69fd089"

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
  conflicts_with cask: "recto@beta"

  app "Recto.app"

  uninstall quit: "com.mguyard.recto"

  zap trash: "~/Library/Preferences/com.mguyard.recto.plist"

  caveats <<~EOS
    Recto is signed but not notarized by Apple. The first time you open it, macOS blocks it:
    open System Settings › Privacy & Security and click "Open Anyway".

    Then allow Accessibility and Contacts when Recto asks.
  EOS
end
