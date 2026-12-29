cask "talkthread" do
  version "0.3.0"
  sha256 "f596cee910dfae7a757f98fc789886332603a08308f9f1be814ec6ba8c084fd7"

  url "https://github.com/deltabydelta/talkthread/releases/download/v#{version}/Talkthread.dmg"
  name "Talkthread"
  desc "Dictation at the cursor and text of whole meetings"
  homepage "https://github.com/deltabydelta/talkthread"

  depends_on arch: :arm64
  depends_on macos: :sonoma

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
