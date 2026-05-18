# homebrew-pamout

Homebrew tap for [pamout-code](https://github.com/saintgo7/pamout-code) — a terminal coding agent that targets the Pamout LLM gateway (GLM-5.1 / Gemma 4 31B).

## Install

```bash
brew tap saintgo7/pamout
brew install pamout-code
```

Or in one line:

```bash
brew install saintgo7/pamout/pamout-code
```

Then:

```bash
export PAMOUT_API_KEY=gem_live_...
pamout-code
```

Get an API key by signing up at [chat.pamout.com](https://chat.pamout.com) — students with `@wku.ac.kr` school email are auto-approved.

## Status

| Platform     | Source                          | Status                  |
| ------------ | ------------------------------- | ----------------------- |
| darwin-arm64 | signup.pamout.com mirror v0.1.1 | available               |
| linux-x64    | signup.pamout.com mirror v0.1.1 | available               |
| darwin-x64   | n/a                             | pending Intel mac build |
| linux-arm64  | n/a                             | not planned for v0.1.1  |

Binaries are mirrored on `signup.pamout.com/bin/` because `saintgo7/pamout-code` is a private repo (anonymous GitHub API would return 404).

## Updating the formula

When a new release ships:

1. Upload binaries to the mirror:
   ```bash
   cat binary | ssh n1 'cat > /home/jovyan/gem-llm/static/signup/bin/pamout-code-X.Y.Z-platform'
   ```
2. Compute SHA256 and edit `Formula/pamout-code.rb` (`version`, `url`, `sha256`).
3. Commit + push. Users get the update on next `brew update`.

## Alternative: one-liner installer

If you don't have Homebrew:

```bash
curl -fsSL https://signup.pamout.com/install.sh | bash
```

Same binary, different delivery. See https://signup.pamout.com/install.html for details.

## License

Apache-2.0. Derived from [openai/codex](https://github.com/openai/codex).
