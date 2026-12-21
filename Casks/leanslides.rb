cask "leanslides" do
  version "0.3.0"
  sha256 "e7b99b7b7e7dbf28d81e71c96dfee5297f7b2554eacc040cafa588ac738a70ab"

  url "https://github.com/abooodbah/leanslides/releases/download/v#{version}/LeanSlides-v#{version}-macos-universal-preview.zip"
  name "LeanSlides"
  desc "Read-only viewer for PowerPoint presentations"
  homepage "https://github.com/abooodbah/leanslides"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "LeanSlides.app"

  zap trash: [
    "~/Library/Caches/io.github.abooodbah.LeanSlides",
    "~/Library/HTTPStorages/io.github.abooodbah.LeanSlides",
    "~/Library/Preferences/io.github.abooodbah.LeanSlides.plist",
    "~/Library/Saved Application State/io.github.abooodbah.LeanSlides.savedState",
    "~/Library/WebKit/io.github.abooodbah.LeanSlides",
  ]

  caveats <<~EOS
    LeanSlides is ad-hoc signed and not notarized by Apple, so macOS blocks
    the first launch with a message that it cannot verify the app.
    To allow this one app:
      1. Open LeanSlides once and close the message (Done or Cancel).
      2. Open System Settings > Privacy & Security, find the LeanSlides
         message under Security, and click Open Anyway.
      3. Confirm with your password. Later launches open normally.
    Do not turn off Gatekeeper for the whole system.
  EOS
end
