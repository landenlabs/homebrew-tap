cask "mac-widget-time" do
  version "6.12.05"
  sha256 "8f31c1f2e8371487011b3a96880dfb324aba5c0347603a7078e536c3a7e4a735"

  url "https://github.com/landenlabs/mac-widget-time/releases/download/v#{version}/MacWidgetTime-v#{version}.dmg"
  name "MacWidgetTime"
  desc "World clock desktop widget for multiple cities"
  homepage "https://github.com/landenlabs/mac-widget-time"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MacWidgetTime.app"

  # The app is ad-hoc signed, not notarized by Apple. Without this, Gatekeeper
  # blocks the first launch. Remove once releases are Developer ID notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/MacWidgetTime.app"],
        writable_paths: ["{{appdir}}/MacWidgetTime.app"]
  end

  uninstall quit: "com.landenlabs.macwidgettime"

  zap trash: [
    "~/Library/Application Support/MacWidgetTime",
    "~/Library/Preferences/com.landenlabs.macwidgettime.plist",
  ]
end
