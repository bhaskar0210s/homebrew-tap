cask "crumb" do
  version "2.1.0"
  sha256 "993d246b7faf688cfd23fdae4f886fe1527472375244bc2a1d7a024d2b479362"

  url "https://github.com/bhaskar0210s/crumb/releases/download/v#{version}/Crumb.dmg"
  name "Crumb"
  desc "Tiny clipboard history for text, pictures and files"
  homepage "https://github.com/bhaskar0210s/crumb"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  auto_updates true

  app "Crumb.app"

  # Crumb isn't notarized by Apple. Without the quarantine flag that Homebrew puts on downloads, macOS opens it
  # without asking whether it is free of malware.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Crumb.app"]
  end

  uninstall signal: [["TERM", "app.crumb.Crumb"]]

  caveats "Open Crumb once from Applications or Spotlight. After that, press ⇧⌘C anywhere to see what you copied."

  zap trash: [
    "~/Library/Application Support/Crumb",
    "~/Library/Preferences/app.crumb.Crumb.plist",
  ]
end
