cask "usageq" do
  version "2.0.0"
  sha256 "fa22f701685f97c5116582022b02a295469bfdc008c68643055faaa54e06e3cb"

  url "https://github.com/bhaskar0210s/UsageQ/releases/download/v#{version}/UsageQ.zip"
  name "Usage?"
  desc "Menu bar meters for Claude Code limits and spending"
  homepage "https://github.com/bhaskar0210s/UsageQ"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "UsageQ.app"
  binary "#{appdir}/UsageQ.app/Contents/Helpers/usageq"

  # Usage? isn't notarized by Apple. Without the quarantine flag that Homebrew puts on downloads, macOS opens it
  # without asking whether it is free of malware.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/UsageQ.app"]
  end

  uninstall signal: [["TERM", "dev.usageq.UsageQ"]]

  zap trash: "~/Library/Preferences/dev.usageq.UsageQ.plist"

  caveats "Sign in to Claude Code first, then open Usage? once from Applications or Spotlight. " \
          "After that it starts at login and lives in the menu bar."
end
