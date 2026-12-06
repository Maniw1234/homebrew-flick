# Flick for Homebrew, from the personal tap Maniw1234/homebrew-flick (where this file goes as Casks/flick.rb):
#   brew install --cask maniw1234/flick/flick
# The version and checksums come from a signed release: node packaging/update.js <version> (packaging/README.md),
# which leaves them as they are for a release without Mac disk images.
cask "flick" do
  arch arm: "arm64", intel: "x64"

  version "2.1.1"
  sha256 arm:   "2e3090e24b3c65970485223b71f8a009b06c76acba38938db9ded9bca700f053",
         intel: "3b925fb7c4d5320d70ef5c770fae633c5cd558cde313fe87239877eb801775ae"

  url "https://github.com/Maniw1234/flick/releases/download/v#{version}/Flick-mac-#{arch}.dmg"
  name "Flick"
  desc "Send files between an Android phone and a computer"
  homepage "https://github.com/Maniw1234/flick"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Flick updates itself (signed releases), like on Windows and Linux
  auto_updates true
  depends_on macos: ">= :ventura"

  app "Flick.app"

  uninstall quit: "com.flick.pc"

  zap trash: [
    "~/Library/Application Support/Flick",
    "~/Library/Caches/com.flick.pc",
    "~/Library/HTTPStorages/com.flick.pc",
    "~/Library/Preferences/com.flick.pc.plist",
    "~/Library/Saved Application State/com.flick.pc.savedState",
  ]

  caveats <<~EOS
    Flick isn't notarized by Apple, so macOS refuses to open it the first time. Open
    System Settings > Privacy & Security and click Open Anyway next to the message about Flick.
  EOS
end
