# homebrew-tap

Mac programs by [deltabydelta](https://github.com/deltabydelta). Each line below is all you need.

| Program | What it does | Install |
|---|---|---|
| [Talkthread](https://github.com/deltabydelta/talkthread) | Speak, and the words appear at your cursor | `brew install --cask deltabydelta/tap/talkthread` |
| [Paperthread](https://github.com/deltabydelta/paperthread) | Read a paper and check what you took from it | `brew install --cask deltabydelta/tap/paperthread` |
| [syshud](https://github.com/deltabydelta/syshud) | A minimal system monitor for the menu bar or the desktop | `brew install deltabydelta/tap/syshud` |

Talkthread and Paperthread have no paid Apple signature. macOS stops them at the first start: open System Settings, then Privacy &
Security, and click "Open Anyway".

## Releases

Talkthread and Paperthread update their files here with their own `tools/publish.sh`.

To release a new syshud version: tag the syshud repo, compute the new
tarball's sha256 (`curl -sL <tag tarball url> | shasum -a 256`), update
`url` and `sha256` in `Formula/syshud.rb`, commit, push. Full procedure is
in the syshud README under "Making changes and releasing a new version".
