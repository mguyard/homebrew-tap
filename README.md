<h1 align="center">🍺 mguyard/tap</h1>

<p align="center">
  <strong><a href="https://brew.sh">Homebrew</a> casks for the macOS apps of <a href="https://github.com/mguyard">@mguyard</a>.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Homebrew-tap-FBB040?logo=homebrew&logoColor=white" alt="Homebrew tap" />
  <img src="https://img.shields.io/badge/macOS-Apple%20Silicon-5A86FF?logo=apple&logoColor=white" alt="macOS, Apple silicon" />
  <a href="https://github.com/mguyard/homebrew-tap/commits/main"><img src="https://img.shields.io/github/last-commit/mguyard/homebrew-tap?label=last%20update" alt="Last update" /></a>
</p>

---

## Apps

<table>
  <tr>
    <td align="center" width="120">
      <a href="https://github.com/mguyard/Recto">
        <img src="https://raw.githubusercontent.com/mguyard/Recto/main/Packaging/Icon/AppIcon.svg" width="88" alt="Recto icon" />
      </a>
    </td>
    <td>
      <h3><a href="https://github.com/mguyard/Recto">Recto</a></h3>
      Select an email signature, a business card or a list of attendees: Recto turns it into a contact card, ready to check. Analysis runs entirely on your Mac.
      <br /><br />
      <code>brew update && brew tap mguyard/tap && brew trust --cask mguyard/tap/recto && brew install --cask recto</code>
      <br /><br />
      <img src="https://img.shields.io/github/v/release/mguyard/Recto?label=version&color=6D55F0" alt="Recto version" />
      <img src="https://img.shields.io/badge/macOS-26%20Tahoe%2B-5A86FF" alt="macOS 26 Tahoe or later" />
    </td>
  </tr>
  <tr>
    <td align="center" width="120">
      <a href="https://github.com/mguyard/Soon">
        <img src="https://raw.githubusercontent.com/mguyard/Soon/main/Packaging/Icon/AppIcon.svg" width="88" alt="Soon icon" />
      </a>
    </td>
    <td>
      <h3><a href="https://github.com/mguyard/Soon">Soon</a></h3>
      The time until your next meeting in the menu bar, one shortcut to join it, an alert just before it starts, and your next free slots in one click. Everything stays on your Mac.
      <br /><br />
      <code>brew update && brew tap mguyard/tap && brew trust --cask mguyard/tap/soon && brew install --cask soon</code>
      <br /><br />
      <img src="https://img.shields.io/github/v/release/mguyard/Soon?label=version&color=6D55F0" alt="Soon version" />
      <img src="https://img.shields.io/badge/macOS-27%2B-5A86FF" alt="macOS 27 or later" />
    </td>
  </tr>
</table>

## Usage

```bash
brew update                                # refresh Homebrew and this tap, if already added
brew tap mguyard/tap                       # add this tap
brew trust --cask mguyard/tap/recto        # trust the cask (required for taps outside Homebrew's official repository)
brew install --cask recto                  # install
brew update && brew upgrade                # update all your apps, Recto included
brew uninstall --cask recto                # uninstall
brew uninstall --zap --cask recto          # uninstall and erase the app's settings
```

Homebrew only loads casks from third-party taps that you trust: `brew trust` is needed once per cask. Replace `recto` with `soon` for Soon. Review the casks first if you like: [`Casks/recto.rb`](Casks/recto.rb), [`Casks/soon.rb`](Casks/soon.rb).

> [!NOTE]
> These apps are signed but not notarized by Apple. The first time you open one, macOS blocks it: open **System Settings › Privacy & Security** and click **Open Anyway**. You only need to do this once per app.

## How it works

Each cask downloads the app from its GitHub Releases. When a new version is published, the app's release script updates the cask here (version and SHA-256 checksum), so `brew update && brew upgrade` offers it right away.

Homebrew reads its local copy of this tap and refreshes it only with `brew update` (run automatically at most once a day). Run `brew update` first to see a new app or version right after it is published.

Problems with an app? Please report them in the app's own repository, for example [Recto's issues](https://github.com/mguyard/Recto/issues).
