cask "klip" do
  version "1.1.0"
  sha256 "0f7316299bf52d787d4ce447f37b09b7c76db5af4cec17a1755144523dc23a7e"

  url "https://github.com/thrxpt/Klip/releases/download/v#{version}/Klip-#{version}.dmg"
  name "Klip"
  desc "Menu bar utility that fixes Thai and English keyboard layout typos"
  homepage "https://github.com/thrxpt/Klip"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  depends_on macos: :sonoma

  app "Klip.app"

  uninstall quit: "thrxpt.Klip"

  zap trash: "~/Library/Preferences/thrxpt.Klip.plist"

  caveats <<~EOS
    Klip is ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS Gatekeeper blocks the app on first launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/Klip.app"

    When upgrading between ad-hoc signed builds, remove and re-add Klip in:
      System Settings -> Privacy & Security -> Accessibility
  EOS
end
