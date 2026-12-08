cask "mac-widget-perf" do
  version "6.12.05"
  sha256 "cf534782f15399e2b77b92cb60f4d6294750965479cce94b625caab0ed9278a5"

  url "https://github.com/landenlabs/mac-widget-perf/releases/download/v#{version}/MacWidgetPerf-v#{version}.dmg"
  name "MacWidgetPerf"
  desc "Desktop widget showing live CPU, disk and network strip charts"
  homepage "https://github.com/landenlabs/mac-widget-perf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MacWidgetPerf.app"

  # The app is ad-hoc signed, not notarized by Apple. Without this, Gatekeeper
  # blocks the first launch. Remove once releases are Developer ID notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/MacWidgetPerf.app"],
        writable_paths: ["{{appdir}}/MacWidgetPerf.app"]
  end

  uninstall quit: "com.landenlabs.macwidgetperf"

  zap trash: [
    "~/Library/Application Support/MacWidgetPerf",
    "~/Library/Preferences/com.landenlabs.macwidgetperf.plist",
  ]
end
