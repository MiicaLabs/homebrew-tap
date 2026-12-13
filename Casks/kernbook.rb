cask "kernbook" do
  version "0.1.0-beta.1"
  sha256 "7f6e7d09a74154293b2d5440879d63d6cd9fedb3d7c1be54c49d7909448a84af"

  url "https://github.com/MiicaLabs/kernbook/releases/download/v#{version}/kernbook_#{version}_universal.dmg"
  name "kernbook"
  desc "Local-first Markdown notebook for Notes, SQL, Python, and Rust"
  homepage "https://github.com/MiicaLabs/kernbook"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on macos: ">= :ventura"

  app "kernbook.app"

  zap trash: [
    "~/Library/Application Support/dev.kernbook.app",
    "~/Library/Caches/dev.kernbook.app",
    "~/Library/Preferences/dev.kernbook.app.plist",
    "~/Library/Saved Application State/dev.kernbook.app.savedState",
  ]

  caveats <<~EOS
    kernbook #{version} is an unsigned beta build (ad-hoc signed).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/kernbook.app
  EOS
end
