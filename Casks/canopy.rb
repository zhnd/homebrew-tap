cask "canopy" do
  version "0.1.1-rc.3"
  sha256 "db18020b731be6ef352d9b76d358fc42863627166d291b8346839914cc28ce0d"

  url "https://github.com/zhnd/canopy/releases/download/v#{version}/Canopy_#{version}_aarch64.dmg"
  name "Canopy"
  desc "Desktop app for git worktrees and changes made by coding agents"
  homepage "https://github.com/zhnd/canopy"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Canopy.app"

  caveats <<~EOS
    Canopy is not notarized by Apple. If macOS blocks opening the app, run:
      xattr -dr com.apple.quarantine /Applications/Canopy.app
    Or install with --no-quarantine:
      brew install --cask --no-quarantine zhnd/tap/canopy
  EOS

  zap trash: [
    "~/Library/Application Support/io.github.zhnd.canopy",
    "~/Library/Caches/io.github.zhnd.canopy",
    "~/Library/Logs/io.github.zhnd.canopy",
    "~/Library/Preferences/io.github.zhnd.canopy.plist",
    "~/Library/WebKit/io.github.zhnd.canopy",
  ]
end
