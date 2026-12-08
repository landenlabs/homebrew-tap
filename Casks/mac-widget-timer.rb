cask "mac-widget-timer" do
  version "6.12.05"
  sha256 "90fbaa31135a244278e4e9ed8f566e5acd7e4c9f8d52399a884b36a741e579b2"

  url "https://github.com/landenlabs/mac-widget-timer/releases/download/v#{version}/MacWidgetTimer-v#{version}.dmg"
  name "MacWidgetTimer"
  desc "Desktop widget for countdown timers, stopwatches and alarms"
  homepage "https://github.com/landenlabs/mac-widget-timer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MacWidgetTimer.app"

  # The app is ad-hoc signed, not notarized by Apple. Without this, Gatekeeper
  # blocks the first launch. Remove once releases are Developer ID notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/MacWidgetTimer.app"],
        writable_paths: ["{{appdir}}/MacWidgetTimer.app"]
  end

  uninstall quit: "com.landenlabs.macwidgettimer"

  zap trash: [
    "~/Library/Application Support/MacWidgetTimer",
    "~/Library/Preferences/com.landenlabs.macwidgettimer.plist",
  ]
end
