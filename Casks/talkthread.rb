cask "talkthread" do
  version "0.2.0"
  sha256 "5a8cc6f158e39d800c741f99c7a7896f9dd6f818b5787be67019c509780cceb7"

  url "https://github.com/deltabydelta/talkthread/releases/download/v#{version}/Talkthread.dmg"
  name "Talkthread"
  desc "Dictation at the cursor and text of whole meetings"
  homepage "https://github.com/deltabydelta/talkthread"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Talkthread.app"

  zap trash: [
    "~/Library/Application Support/org.talkthread.desktop",
    "~/Library/Caches/org.talkthread.desktop",
    "~/Library/LaunchAgents/Talkthread.plist",
    "~/Library/WebKit/org.talkthread.desktop",
  ]

  caveats <<~EOS
    Talkthread has no paid Apple signature, so macOS stops it at the first start.
    Open it once, then go to System Settings, Privacy & Security, scroll down
    and click "Open Anyway". This is needed only once for each version.
  EOS
end
