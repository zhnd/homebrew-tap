cask "alder" do
  version "0.1.1"
  sha256 "6fd8c3662c8953a3f9ae4afbc450c1843b40232e4ad099e733d7a2863745a330"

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
  EOS

  zap trash: [
    "~/Library/Application Support/io.github.zhnd.alder",
    "~/Library/Caches/io.github.zhnd.alder",
    "~/Library/Logs/io.github.zhnd.alder",
    "~/Library/Preferences/io.github.zhnd.alder.plist",
    "~/Library/WebKit/io.github.zhnd.alder",
  ]
end
