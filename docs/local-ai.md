# Kinetix OS — local AI / intelligence

This document covers the local-AI tools added by the Expansion Pack.

## Tools

| Tool | Purpose | Requires |
| --- | --- | --- |
| `kinetix-ai-installer` | GPU/VRAM probe, model recommendations, guided `ollama pull` | ollama (from `local-ai` bundle) |
| `kinetix-copilot` | Local LLM helpers (explain command, summarize file, ask) | ollama + a pulled model |
| `kinetix-voice-control` | Whisper transcription → Plasma action | `pip install openai-whisper`, ffmpeg |
| `kinetix-live-captions` | Real-time Whisper transcription overlay | whisper, PipeWire or PulseAudio |

## Installing the local-ai bundle

```sh
sudo kinetix-bundle local-ai
```

This installs Ollama, Python transformers, Vulkan tooling, ffmpeg. It does **not** pull any model — models are large and the user must choose based on their hardware.

## Pre-flight probe

```sh
kinetix-ai-installer probe
kinetix-ai-installer recommend
```

The probe reports CPU, RAM, GPU vendor and (where detectable) VRAM. The recommend step suggests Ollama models sized to your RAM.

## Pulling a model

```sh
kinetix-ai-installer pull llama3.1:8b
```

Models are stored under `/usr/share/ollama/.ollama/models` (system) or `~/.ollama/models` (user).

## Copilot

```sh
kinetix-copilot explain "tar -xvf archive.tar.gz"
kinetix-copilot summarize ~/report.txt
kinetix-copilot ask "How do I free disk space on Debian?"
```

The default model is `llama3.1:8b`. Override with `KINETIX_COPILOT_MODEL=qwen2.5:14b kinetix-copilot ask ...`.

## Voice control

Recognized phrases (case-insensitive substring match):

- "open dolphin" / "open konsole" / "open firefox"
- "take screenshot" / "screenshot"
- "dark theme" / "light theme"
- "mute" / "volume up" / "volume down"
- "lock screen"

Loop mode runs continuously until Ctrl+C:

```sh
kinetix-voice-control loop
```

## Live captions

```sh
kinetix-live-captions stdout
kinetix-live-captions kdialog
```

Captures 5-second audio chunks from the default input, transcribes via Whisper (tiny model), and prints/appends the result. The `kdialog` mode opens a passive text box that updates with each new chunk.

## Privacy

All AI processing is **local**. No audio, text, or model output is sent off-system. Ollama binds to `127.0.0.1:11434` by default.

## What is not included

- Image generation (Stable Diffusion WebUI). Install separately if needed — see the `local-ai` bundle's postinstall note.
- A document-Q&A RAG frontend. Pair with AnythingLLM or PrivateGPT (out of scope here).
- Model fine-tuning. Use upstream tools for that.
