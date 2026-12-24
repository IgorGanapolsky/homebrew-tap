# Igor Ganapolsky's packages

## ThumbGate

Checks each tool call your AI coding agent is about to make and blocks the known-bad ones. [thumbgate.ai](https://thumbgate.ai/)

**macOS, Linux and WSL (Homebrew)**

```sh
brew install igorganapolsky/tap/thumbgate
thumbgate init --agent cursor && ~/.thumbgate/bin/thumbgate-hook version
```

Use `cursor` or `gemini`. The second half of that line finishes the download (about 30 seconds), so do not skip it. Update with `brew upgrade thumbgate`.

**Windows (Scoop): the command only, for now**

```powershell
scoop bucket add thumbgate https://github.com/IgorGanapolsky/homebrew-tap
scoop install thumbgate/thumbgate
```

The agent hooks need Bash and are not tested on plain Windows yet. To protect an agent on Windows, use the Homebrew steps inside WSL. Needs Node.js 18.18 or newer. Update with `scoop update thumbgate`.

ThumbGate itself comes from its [GitHub release](https://github.com/IgorGanapolsky/ThumbGate/releases/tag/channel-github) and is checked against a SHA-256. Its open-source dependencies come from the npm registry.

## Mac YOLO Safeguards

```sh
brew install --cask igorganapolsky/tap/mac-yolo-safeguards
```
