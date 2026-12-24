cask "foliotrail" do
  version "2.0.0-alpha.5"
  sha256 "4006ddf1984f3861da7fde1f3ba6d19000b5249382b6b7a20608e9b6ab724405"

  url "https://github.com/ayanamilmy/foliotrail/releases/download/v#{version}/FolioTrail-macOS-arm64.zip"
  name "FolioTrail"
  desc "Native Rust dual-pane file manager with content-aware folder verification"
  homepage "https://github.com/ayanamilmy/foliotrail"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "FolioTrail.app"
  binary "#{appdir}/FolioTrail.app/Contents/Helpers/trail"

  caveats <<~EOS
    FolioTrail preview builds are currently ad-hoc signed and not notarized by Apple.
    If macOS Gatekeeper blocks launch, verify the release checksum and run:
      xattr -dr com.apple.quarantine /Applications/FolioTrail.app
  EOS
end
