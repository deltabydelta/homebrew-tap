cask "tagmaker" do
  version "0.1.0"
  sha256 "010ca48d47073ea96c959186b44bc886215210601771a7a1b626d8667c67b31a"

  url "https://github.com/deltabydelta/TagMaker/releases/download/v#{version}/TagMaker-#{version}.dmg"
  name "TagMaker"
  desc "Turns SVG drawings and names into layered 3D tags for printing"
  homepage "https://github.com/deltabydelta/TagMaker"

  depends_on :macos

  app "TagMaker.app"

  zap trash: "~/Library/Application Support/TagMaker"

  caveats <<~TEXT
    TagMaker is not signed with an Apple Developer ID, so macOS blocks its first start.
    Open it once, close the message, then go to System Settings, Privacy & Security,
    and click "Open Anyway". This is needed only once for each version.
  TEXT
end
