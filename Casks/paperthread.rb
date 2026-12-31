cask "paperthread" do
  version "0.9.0"
  sha256 "10ebaab91f19fb245c33455b27dc8fe7d23dbb4630b940042265c523b3e562a3"

  url "https://github.com/deltabydelta/paperthread/releases/download/v#{version}/Paperthread.dmg"
  name "Paperthread"
  desc "Read papers and check what you took from them"
  homepage "https://github.com/deltabydelta/paperthread"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Paperthread.app"
  binary "#{appdir}/Paperthread.app/Contents/MacOS/paperthread"

  zap trash: [
    "~/Library/Application Support/paperthread",
    "~/Library/Caches/org.paperthread.desktop",
    "~/Library/Preferences/org.paperthread.desktop.plist",
    "~/Library/WebKit/org.paperthread.desktop",
  ]

  caveats <<~EOS
    Paperthread has no paid Apple signature, so macOS stops it at the first start.
    Open it once, then go to System Settings, Privacy & Security, scroll down
    and click "Open Anyway". This is needed only once for each version.
  EOS
end
