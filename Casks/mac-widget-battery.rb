cask "mac-widget-battery" do
  version "6.09.05"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/landenlabs/mac-widget-battery/releases/download/v#{version}/MacWidgetBattery-v#{version}.dmg"
  name "MacWidgetBattery"
  desc "Desktop widget for laptop and Bluetooth device battery levels"
  homepage "https://github.com/landenlabs/mac-widget-battery"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MacWidgetBattery.app"

  # The app is ad-hoc signed, not notarized by Apple. Without this, Gatekeeper
  # blocks the first launch. Remove once releases are Developer ID notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/MacWidgetBattery.app"],
        writable_paths: ["{{appdir}}/MacWidgetBattery.app"]
  end

  uninstall quit: "com.landenlabs.macwidgetbattery"

  zap trash: [
    "~/Library/Application Support/MacWidgetBattery",
    "~/Library/Preferences/com.landenlabs.macwidgetbattery.plist",
  ]
end
