# homebrew-tap

Install lines for my Mac programs.

| Program | What it does | Install |
|---|---|---|
| [Talkthread](https://github.com/deltabydelta/talkthread) | Speak, and your words appear at the cursor | `brew install --cask deltabydelta/tap/talkthread` |
| [Paperthread](https://github.com/deltabydelta/paperthread) | Read a paper and check what you took from it | `brew install --cask deltabydelta/tap/paperthread` |
| [TagMaker](https://github.com/deltabydelta/TagMaker) | Turn SVG drawings and names into layered 3D tags for printing | `brew install --cask deltabydelta/tap/tagmaker` |
| [syshud](https://github.com/deltabydelta/syshud) | See CPU, GPU and memory use in the menu bar or on the desktop | `brew install deltabydelta/tap/syshud` |

Talkthread, Paperthread and TagMaker have no paid Apple signature, so macOS blocks them at the first start. Open System Settings, then
Privacy & Security, and click "Open Anyway".

While the repository of TagMaker is private, Homebrew needs a GitHub login that may read it. This is needed once on every Mac:

```bash
gh auth login
echo 'export HOMEBREW_GITHUB_API_TOKEN=$(gh auth token)' >> ~/.zprofile
```

## For maintainers

`tools/publish.sh` in the projects of Talkthread and Paperthread updates their files here. For TagMaker, change `version`,
`sha256` and the number of the DMG in `Casks/tagmaker.rb` by hand. `gh api repos/deltabydelta/TagMaker/releases/latest` shows the number. For syshud, change `url` and `sha256`
in `Formula/syshud.rb` by hand. The [syshud page](https://github.com/deltabydelta/syshud#for-maintainers) shows how.
