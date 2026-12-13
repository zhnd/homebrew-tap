cask "canopy" do
  version "0.1.1-rc.1"
  sha256 "5bb6658d8d8164cf3916252f5e44d4e8d8a7174f87575ee958f3c9e8fe91b4b8"

  url "https://github.com/zhnd/canopy/releases/download/v#{version}/Canopy_#{version}_universal.dmg"
  name "Canopy"
  desc "Desktop app for git worktrees and changes made by coding agents"
  homepage "https://github.com/zhnd/canopy"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :monterey"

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
