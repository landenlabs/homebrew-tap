cask "lldupdir" do
  version "6.12.10"
  sha256 "bc979c8fbdd531ea5958c5055f1b85b3019bb46edfb56c3f8675eae8f7e6e358"

  url "https://github.com/landenlabs/lldupdir/releases/download/v#{version}/lldupdir-#{version}-macos.pkg"
  name "lldupdir"
  desc "Find duplicate files and optionally delete them"
  homepage "https://github.com/landenlabs/lldupdir"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  # Installs the universal (arm64 + x86_64) command-line binary to /usr/local/bin/lldupdir.
  # The pkg is unsigned and the binary ad-hoc signed (not Developer ID notarized).
  pkg "lldupdir-#{version}-macos.pkg"

  uninstall pkgutil: "com.landenlabs.lldupdir"
end