cask "kernbook" do
  version "0.1.1"
  sha256 "1bfcf07c8239f7722fe71ddf69d4b06fdae7b1d5ff7b09dabf5d72b22da10ac7"

  url "https://github.com/MiicaLabs/kernbook/releases/download/v#{version}/kernbook_#{version}_universal.dmg"
  name "kernbook"
  desc "Local-first Markdown notebook for Notes, SQL, Python, and Rust"
  homepage "https://github.com/MiicaLabs/kernbook"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  depends_on macos: :ventura

  app "kernbook.app"

  zap trash: [
    "~/Library/Application Support/miica.kernbook.app",
    "~/Library/Caches/miica.kernbook.app",
    "~/Library/Preferences/miica.kernbook.app.plist",
    "~/Library/Saved Application State/miica.kernbook.app.savedState",
  ]

  caveats <<~EOS
    kernbook #{version} is not notarized (ad-hoc signed).
    If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/kernbook.app
  EOS
end
