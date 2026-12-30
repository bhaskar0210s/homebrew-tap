cask "lug" do
  version "1.1.0"
  sha256 "94e49da54504289606d323072dea154954c7ec0847f6c9cae41d208c909aa13f"

  url "https://github.com/bhaskar0210s/lug/releases/download/v#{version}/Lug.dmg"
  name "Lug"
  desc "Drag photos, videos and files between an iPhone and a Mac"
  homepage "https://github.com/bhaskar0210s/lug"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Lug.app"

  # Lug isn't notarized by Apple. Without the quarantine flag that Homebrew puts on downloads, macOS opens it
  # without asking whether it is free of malware.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Lug.app"]
  end

  uninstall signal: [["TERM", "app.lug.Lug"]]

  zap trash: "~/Library/Preferences/app.lug.Lug.plist"

  caveats "Open Lug from Applications or Spotlight, then plug in an iPhone and unlock it."
end
