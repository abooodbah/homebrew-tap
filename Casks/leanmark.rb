cask "leanmark" do
  version "0.11.0"
  sha256 "09f5abdb002764aa7a1c969b7f676cf00d45c68c8ebba20bb10726c1cc909b2f"

  url "https://github.com/abooodbah/leanmark/releases/download/v#{version}/LeanMark-v#{version}-macos-universal-preview.zip"
  name "LeanMark"
  desc "Read-only Markdown and Mermaid viewer"
  homepage "https://github.com/abooodbah/leanmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "LeanMark.app"

  zap trash: [
    "~/Library/Caches/io.github.abooodbah.LeanMark",
    "~/Library/HTTPStorages/io.github.abooodbah.LeanMark",
    "~/Library/Preferences/io.github.abooodbah.LeanMark.plist",
    "~/Library/Saved Application State/io.github.abooodbah.LeanMark.savedState",
    "~/Library/WebKit/io.github.abooodbah.LeanMark",
  ]

  caveats <<~EOS
    LeanMark is ad-hoc signed and not notarized by Apple, so macOS blocks
    the first launch with a message that it cannot verify the app.
    To allow this one app:
      1. Open LeanMark once and close the message (Done or Cancel).
      2. Open System Settings > Privacy & Security, find the LeanMark
         message under Security, and click Open Anyway.
      3. Confirm with your password. Later launches open normally.
    Do not turn off Gatekeeper for the whole system.
  EOS
end
