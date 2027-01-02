cask "tagmaker" do
  version "0.6.1"
  sha256 "34c8a29a1dba15a24735cd76a698da68a029ac80f62ea7cfc360b30253de0190"

  # While the repository is private, GitHub sends the DMG only with a login and
  # through its API. The number there is the DMG in the release.
  if (token = ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", nil))
    url "https://api.github.com/repos/deltabydelta/TagMaker/releases/assets/990629101",
        header: [
          "Accept: application/octet-stream",
          "Authorization: Bearer #{token}",
        ]
  else
    url "https://github.com/deltabydelta/TagMaker/releases/download/v#{version}/TagMaker-#{version}.dmg"
  end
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
