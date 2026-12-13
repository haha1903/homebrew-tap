# Homebrew tap

## Pocket Vibe Server

[Pocket Vibe Server](https://remote.changhai.me/mac/) hosts Codex and Claude Code chats on your Mac for paired Pocket Vibe devices. It requires an Apple silicon Mac running macOS 14 (Sonoma) or later.

```bash
brew install --cask haha1903/tap/pocket-vibe-server
```

Open **Pocket Vibe Server** from Applications and choose **Show QR code** to pair your device. The Server can update itself. To update through Homebrew, run `brew update` followed by `brew upgrade --cask --greedy haha1903/tap/pocket-vibe-server`.

## VoiceInput

Homebrew Cask tap for [VoiceInput](https://github.com/haha1903/voice-input-dist) — a minimal macOS menu-bar app for offline voice input. Press a hotkey, speak, press again, and your speech is transcribed locally by [WhisperKit](https://github.com/argmaxinc/WhisperKit) and injected into the focused text field.

### Install

```bash
brew install --cask haha1903/voiceinput/voice-input
```

### Update

```bash
brew update
brew upgrade --cask haha1903/voiceinput/voice-input
```

### Uninstall

```bash
brew uninstall --cask haha1903/voiceinput/voice-input
```

To also remove user data (`~/Library/Application Support/VoiceInput`, preferences, saved state):

```bash
brew uninstall --cask --zap haha1903/voiceinput/voice-input
```

### Requirements

- macOS 14 (Sonoma) or later
- Apple Silicon recommended (Neural Engine speeds up Whisper inference dramatically)

### After install

1. Open **VoiceInput** from Applications.
2. Grant **Accessibility** permission when prompted (needed to inject keystrokes into the focused app).
3. Grant **Microphone** permission the first time you trigger recording.
4. Default hotkey is **Right ⌘** — press once to start, press again to stop. Change it from the menu-bar icon.

The first launch downloads the Whisper `large-v3-turbo` Core ML model (~3 GB) into `~/Library/Application Support/VoiceInput/`. Subsequent launches are fully offline.
