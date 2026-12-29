cask "tagmaker" do
  version "0.1.1"
  sha256 "f489aa04224b5e6562bac8bc27d8fd55f8e5e829b2d6787c0580dd0f8aa29947"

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
