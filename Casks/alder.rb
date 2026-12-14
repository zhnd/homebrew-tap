cask "alder" do
  version "0.1.1-rc.4"
  sha256 "3b2d4eb3210aef413c6a37d03fd33d2cdb72016cb607636a7971ef3057b5cff2"

  url "https://github.com/zhnd/alder/releases/download/v#{version}/Alder_#{version}_aarch64.dmg"
  name "Alder"
  desc "Desktop app for git worktrees and changes made by coding agents"
  homepage "https://github.com/zhnd/alder"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Alder.app"

  caveats <<~EOS
    Alder is not notarized by Apple. If macOS blocks opening the app, run:
      xattr -dr com.apple.quarantine /Applications/Alder.app
    Or install with --no-quarantine:
      brew install --cask --no-quarantine zhnd/tap/alder
  EOS

  zap trash: [
    "~/Library/Application Support/io.github.zhnd.alder",
    "~/Library/Caches/io.github.zhnd.alder",
    "~/Library/Logs/io.github.zhnd.alder",
    "~/Library/Preferences/io.github.zhnd.alder.plist",
    "~/Library/WebKit/io.github.zhnd.alder",
  ]
end
