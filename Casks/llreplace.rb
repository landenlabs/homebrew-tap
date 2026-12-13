cask "llreplace" do
  version "6.12.11"
  sha256 "888fedfa701423b3c8bb6251b9570d9c1588bca111f12dc5ee4a8650573b61b5"

  url "https://github.com/landenlabs/llreplace/releases/download/v#{version}/llreplace-#{version}-macos.pkg"
  name "llreplace"
  desc "Search and replace text in files"
  homepage "https://github.com/landenlabs/llreplace"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  # Installs the universal (arm64 + x86_64) command-line binary to /usr/local/bin/llreplace.
  # The pkg is unsigned and the binary ad-hoc signed (not Developer ID notarized).
  pkg "llreplace-#{version}-macos.pkg"

  uninstall pkgutil: "com.landenlabs.llreplace"
end