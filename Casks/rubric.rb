cask "rubric" do
  version "0.1.0"
  sha256 "31fcfaf7413ff2fab190efd5ac8e8d44704191799f693ad174da486e59ff1c55"

  url "https://github.com/zhnd/rubric/releases/download/v#{version}/Rubric_#{version}_arm64.dmg"
  name "Rubric"
  desc "Native macOS PDF reader for papers and ebooks with A2A AI agent and system translation"
  homepage "https://github.com/zhnd/rubric"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Rubric.app"

  caveats <<~EOS
    Rubric is not notarized by Apple. If macOS blocks opening the app, run:
      xattr -dr com.apple.quarantine /Applications/Rubric.app
  EOS

  zap trash: [
    "~/Library/Caches/dev.rubric.app",
    "~/Library/HTTPStorages/dev.rubric.app",
    "~/Library/Preferences/dev.rubric.app.plist",
    "~/Library/Saved Application State/dev.rubric.app.savedState",
    "~/Library/WebKit/dev.rubric.app",
  ]
end
