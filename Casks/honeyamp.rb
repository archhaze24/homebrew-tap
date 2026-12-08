# Rendered by .github/scripts/render-cask.sh in archhaze24/honeyamp from
# packaging/macos/honeyamp.rb, which has placeholders for the version and the checksums.
# Lives in the tap repo archhaze24/homebrew-tap as Casks/honeyamp.rb.
#
# The app is signed ad hoc, not notarized, so Gatekeeper would refuse to open the
# quarantined download; the postflight step removes the quarantine attribute. It is
# a structured flight step, which needs a current Homebrew (`brew update`).
cask "honeyamp" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "d09519173f58b1a9f380f591084f068e1e48fa08a45b945a28960adc1a29910b",
         intel: "f6bfbd1d5c345508f58b1daa3344065ef01b58198cf83918a0fc45250dfeb6da"

  url "https://github.com/archhaze24/honeyamp/releases/download/v#{version}/honeyamp-#{version}-macos-#{arch}.zip"
  name "honeyamp"
  desc "Album-centric, keyboard-first music player"
  homepage "https://github.com/archhaze24/honeyamp"

  depends_on macos: :monterey

  app "honeyamp.app"
  binary "#{appdir}/honeyamp.app/Contents/MacOS/honeyamp"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/honeyamp.app"]
  end

  uninstall quit: "io.github.archhaze24.honeyamp"

  zap trash: [
    "~/.config/honeyamp",
    "~/Library/Application Support/honeyamp",
    "~/Library/Caches/honeyamp",
    "~/Library/LaunchAgents/io.github.archhaze24.honeyamp.plist",
    "~/Library/Preferences/io.github.archhaze24.honeyamp.plist",
    "~/Library/Saved Application State/io.github.archhaze24.honeyamp.savedState",
  ]

  caveats <<~EOS
    honeyamp is not notarized by Apple, so this cask removes the quarantine attribute
    after installing it. If macOS still refuses to open the app, run:
      xattr -dr com.apple.quarantine /Applications/honeyamp.app
  EOS
end
