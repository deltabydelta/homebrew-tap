# homebrew-tap

Install lines for my Mac programs.

| Program | What it does | Install |
|---|---|---|
| [Talkthread](https://github.com/deltabydelta/talkthread) | Speak, and your words appear at the cursor | `brew install --cask deltabydelta/tap/talkthread` |
| [Paperthread](https://github.com/deltabydelta/paperthread) | Read a paper and check what you took from it | `brew install --cask deltabydelta/tap/paperthread` |
| [syshud](https://github.com/deltabydelta/syshud) | See CPU, GPU and memory use in the menu bar or on the desktop | `brew install deltabydelta/tap/syshud` |

Talkthread and Paperthread have no paid Apple signature, so macOS blocks them at the first start. Open System Settings, then
Privacy & Security, and click "Open Anyway".

## For maintainers

`tools/publish.sh` in the projects of Talkthread and Paperthread updates their files here. For syshud, change `url` and `sha256`
in `Formula/syshud.rb` by hand. The [syshud page](https://github.com/deltabydelta/syshud#for-maintainers) shows how.
