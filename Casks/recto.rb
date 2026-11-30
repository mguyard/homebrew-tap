cask "recto" do
  version "1.2.0"
  sha256 "6479ef0a1a168fb0dd9f5a147261d0add2202f851ce0a723c8952c3d189a469e"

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
