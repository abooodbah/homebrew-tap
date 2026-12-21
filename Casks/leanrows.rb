cask "leanrows" do
  version "0.10.0"
  sha256 "a0bf7816a76314be519b51fcc94f98fae5453e4e815f3af8be8b17db2da2919d"

  url "https://github.com/abooodbah/leanrows/releases/download/v#{version}/LeanRows-v#{version}-macos-universal-preview.zip"
  name "LeanRows"
  desc "Viewer for large CSV, TSV and JSON Lines files"
  homepage "https://github.com/abooodbah/leanrows"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "LeanRows.app"

  zap trash: [
    "~/Library/Caches/LeanRows",
    "~/Library/Preferences/io.github.abooodbah.LeanRows.plist",
    "~/Library/Saved Application State/io.github.abooodbah.LeanRows.savedState",
  ]

  caveats <<~EOS
    LeanRows is ad-hoc signed and not notarized by Apple, so macOS blocks
    the first launch with a message that it cannot verify the app.
    To allow this one app:
      1. Open LeanRows once and close the message (Done or Cancel).
      2. Open System Settings > Privacy & Security, find the LeanRows
         message under Security, and click Open Anyway.
      3. Confirm with your password. Later launches open normally.
    Do not turn off Gatekeeper for the whole system.
  EOS
end
