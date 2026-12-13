cask "watcher" do
  version "2.0.0"
  sha256 "f2cc6f1ab65b7b6bb83f3d601df2406ec37a831357b26273434fa5c3da59ba46"

  url "https://github.com/bhaskar0210s/watcher/releases/download/v#{version}/Watcher.zip"
  name "Watcher"
  desc "Menu bar system monitor for CPU, memory, GPU and sensors"
  homepage "https://github.com/bhaskar0210s/watcher"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Watcher.app"

  # Watcher isn't notarized by Apple. Without the quarantine flag that Homebrew puts on downloads, macOS opens it
  # without asking whether it is free of malware.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Watcher.app"]
  end

  uninstall signal: [["TERM", "app.watcher.Watcher"]]

  zap trash: "~/Library/Preferences/app.watcher.Watcher.plist"

  caveats "Open Watcher once from Applications or Spotlight. After that it starts at login and lives in the menu bar."
end
