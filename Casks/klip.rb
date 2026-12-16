cask "klip" do
  version "1.0.0"
  sha256 :no_check

  url "https://github.com/thrxpt/Klip/releases/download/v#{version}/Klip-#{version}.dmg"
  name "Klip"
  desc "Native macOS menu bar utility that fixes Thai/English keyboard layout typos"
  homepage "https://github.com/thrxpt/Klip"

  app "Klip.app"

  zap trash: [
    "~/Library/Preferences/thrxpt.Klip.plist",
  ]

  caveats <<~EOS
    Klip is currently ad-hoc signed (not notarized with an Apple Developer ID).
    If macOS Gatekeeper blocks the app on first launch, run:
      xattr -cr "#{appdir}/Klip.app"

    When upgrading between ad-hoc signed builds, you may need to remove and
    re-add Klip in System Settings -> Privacy & Security -> Accessibility.
  EOS
end
