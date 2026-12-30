cask "thanh" do
  version "0.1.268"
  sha256 "d5794acf63abcae8c7e608929e1045593789954211081afe1d94b9e06bdf6e62"

  url "https://github.com/hoangtrung99/thanh/releases/download/v#{version}/Thanh-#{version}.zip"
  name "Thanh"
  desc "Vietnamese typing that knows terminals and AI agents"
  homepage "https://github.com/hoangtrung99/thanh"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Thanh.app"

  uninstall quit: "dev.hoangtrung.thanh"

  # The logs can hold what was typed, so they do not go to the Trash.
  zap delete: "~/Library/Logs/Thanh",
      trash:  [
        "~/Library/Application Support/Thanh",
        "~/Library/Caches/dev.hoangtrung.thanh",
      ]

  caveats <<~EOS
    Thanh is not notarized by Apple, so macOS blocks it as a download. If you trust it, once:
      xattr -dr com.apple.quarantine #{appdir}/Thanh.app
    Quit every other Vietnamese typing app before you open Thanh.
  EOS
end
