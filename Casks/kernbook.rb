cask "kernbook" do
  version "0.2.0"
  sha256 "2a58b87f9b98b45d18b1ee5fdbe14474df701c5348184d0e3d3ff03e497a6a57"

  url "https://github.com/MiicaLabs/kernbook/releases/download/v#{version}/kernbook_#{version}_universal.dmg"
  name "kernbook"
  desc "Local-first notebooks in Markdown"
  homepage "https://github.com/MiicaLabs/kernbook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "kernbook.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-d", "com.apple.quarantine", appdir/"kernbook.app"],
                   must_succeed: false
  end

  caveats <<~EOS
    Builds that are not notarized can be refused by macOS after an install or an upgrade.
    If macOS says the app is damaged, run:
      xattr -dr com.apple.quarantine /Applications/kernbook.app
  EOS
end
