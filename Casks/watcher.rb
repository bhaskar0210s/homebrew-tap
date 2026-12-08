cask "watcher" do
  version "1.2.1"
  sha256 "f86409b069f42e44517c222c7097b8e5d3e2d1f70ca392a4b084ca105fe6c32b"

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
