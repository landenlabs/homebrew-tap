cask "mac-net-tool" do
  version "6.12.10"
  sha256 "eab309dd39d92c483cf5ab3f6580e9441ed25885155536b7c44ee6a0eccf73f9"

  url "https://github.com/landenlabs/mac-net-tool/releases/download/v#{version}/MacNetTool-v#{version}.dmg"
  name "MacNetTool"
  desc "Wi-Fi and network inspector: nearby routers, channels and interfaces"
  homepage "https://github.com/landenlabs/mac-net-tool"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MacNetTool.app"

  # The app is ad-hoc signed, not notarized by Apple. Without this, Gatekeeper
  # blocks the first launch. Remove once releases are Developer ID notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/MacNetTool.app"],
        writable_paths: ["{{appdir}}/MacNetTool.app"]
  end

  uninstall quit: "com.landenlabs.macnettool"

  zap trash: [
    "~/Library/Preferences/com.landenlabs.macnettool.plist",
  ]
end
