# Igor Ganapolsky's packages

## ThumbGate

Checks each tool call your AI coding agent is about to make and blocks the known-bad ones. [thumbgate.ai](https://thumbgate.ai/)

**macOS and Linux (Homebrew)**

```sh
brew install igorganapolsky/tap/thumbgate
```

**Windows (Scoop, needs Node.js 18.18 or newer)**

```powershell
scoop bucket add thumbgate https://github.com/IgorGanapolsky/homebrew-tap
scoop install thumbgate/thumbgate
```

Then turn it on for your agent: `thumbgate init --agent <name>` (codex, cursor, gemini, kiro and others).

Update with `brew upgrade thumbgate` or `scoop update thumbgate`.

ThumbGate itself comes from its [GitHub release](https://github.com/IgorGanapolsky/ThumbGate/releases/tag/channel-github) and is checked against a SHA-256. Its open-source dependencies come from the npm registry.

## Mac YOLO Safeguards

```sh
brew install --cask igorganapolsky/tap/mac-yolo-safeguards
```
