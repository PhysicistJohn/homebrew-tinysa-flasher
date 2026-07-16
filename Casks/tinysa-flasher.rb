cask "tinysa-flasher" do
  version "1.0.0"
  sha256 "PLACEHOLDER_ARM64_SHA256"

  url "https://github.com/PhysicistJohn/TinySA_Flasher-releases/releases/download/v#{version}/TinySA%20Flasher-#{version}-arm64.dmg"
  name "TinySA Flasher"
  desc "Fail-closed standalone firmware updater for tinySA Ultra / Ultra+ ZS407"
  homepage "https://github.com/PhysicistJohn/TinySA_Flasher-releases"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "TinySA Flasher.app"

  caveats <<~EOS
    TinySA Flasher is ad-hoc signed, not notarized by Apple. Installing via
    Homebrew avoids the Gatekeeper quarantine prompt that a direct browser
    download would trigger, but this does not establish Apple's publisher
    trust. Verify the release checksum against the published SHA256SUMS at
    https://github.com/PhysicistJohn/TinySA_Flasher-releases/releases before
    flashing real hardware.

    A physical dfu-util 0.11 install is required for firmware updates:
      brew install dfu-util
  EOS
end
