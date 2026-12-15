cask "recto@beta" do
  version "1.4.0-beta.4"
  sha256 "39f097599f53f725ab092ad4e2a194ce9abee9740bac9545256f1054f2869c64"

  url "https://github.com/mguyard/Recto/releases/download/v#{version}/Recto.dmg"
  name "Recto"
  desc "Turn a selected email signature or business card into a contact card"
  homepage "https://github.com/mguyard/Recto"

  depends_on arch: :arm64
  depends_on macos: :tahoe
  conflicts_with cask: "recto"

  app "Recto.app"

  uninstall quit: "com.mguyard.recto"

  zap trash: "~/Library/Preferences/com.mguyard.recto.plist"

  caveats <<~EOS
    Recto is signed but not notarized by Apple. The first time you open it, macOS blocks it:
    open System Settings › Privacy & Security and click "Open Anyway".

    Then allow Accessibility and Contacts when Recto asks.
  EOS
end
