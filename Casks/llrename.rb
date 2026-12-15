cask "llrename" do
  version "6.12.11"
  sha256 "6cd6e7ae33a3bc3e79d13e270c2a7a7d903507dfdcfa85639c15ff14ad1235ff"

  url "https://github.com/landenlabs/llrename/releases/download/v#{version}/llrename-#{version}-macos.pkg"
  name "llrename"
  desc "Rename files and directories from the command-line"
  homepage "https://github.com/landenlabs/llrename"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  # Installs the universal (arm64 + x86_64) command-line binary to /usr/local/bin/llrename.
  # The pkg is unsigned and the binary ad-hoc signed (not Developer ID notarized).
  pkg "llrename-#{version}-macos.pkg"

  uninstall pkgutil: "com.landenlabs.llrename"
end