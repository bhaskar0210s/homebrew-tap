cask "crumb" do
  version "3.0.1"
  sha256 "8a418df4a9818a0f06e4fc255ef9cdd8303b40fc917cde2888c3b98b060a48b8"

  url "https://github.com/bhaskar0210s/crumb/releases/download/v#{version}/Crumb.dmg"
  name "Crumb"
  desc "Tiny clipboard history for text, pictures and files"
  homepage "https://github.com/bhaskar0210s/crumb"

  depends_on arch: :arm64
  depends_on macos: :tahoe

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
