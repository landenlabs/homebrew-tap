cask "lldu" do
  version "6.12.11"
  sha256 "b8fd829d2017e387468740262c8d34ea2cf165e716459d5e4729053873c84690"

  url "https://github.com/landenlabs/lldu/releases/download/v#{version}/lldu-#{version}-macos.pkg"
  name "lldu"
  desc "Show disk space used by each directory"
  homepage "https://github.com/landenlabs/lldu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  # Installs the universal (arm64 + x86_64) command-line binary to /usr/local/bin/lldu.
  # The pkg is unsigned and the binary ad-hoc signed (not Developer ID notarized).
  pkg "lldu-#{version}-macos.pkg"

  uninstall pkgutil: "com.landenlabs.lldu"
end