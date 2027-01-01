cask "paperthread" do
  version "0.11.0"
  sha256 "8dfc9067a690892d123cbab2253d2eb868824a9a0c6034dd8928309586cf7ae9"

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
    "~/Library/Application Support/Google/Chrome/NativeMessagingHosts/io.github.deltabydelta.paperthread.json",
    "~/Library/Application Support/BraveSoftware/Brave-Browser/NativeMessagingHosts/io.github.deltabydelta.paperthread.json",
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
