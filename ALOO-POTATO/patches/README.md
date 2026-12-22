# 🥔 ALOO — Potato Desktop Assistant

ALOO is a Windows desktop assistant based on the source archive in this repository. This first conversion pass adds a warm Potato identity, an animated potato mascot, ALOO wake-word recognition, two conversation personalities, and Gemini-only hosted AI.

## Included
- **ALOO personality:** friendly, clear, supportive conversation in English, Hindi and Hinglish.
- **KADWA ALOO personality:** light, playful sarcasm about situations and tasks. It must never bully, humiliate or make personal attacks.
- **Gemini-only cloud AI:** Google Gemini is the only hosted AI provider.
- **Offline/local AI:** the existing local Gemma runtime through llama.cpp remains optional. It is not Ollama.
- **Voice conversation:** continuous microphone conversation, spoken replies, wake-word support, microphone/speaker selection, voice choices and speech interruption.
- **Windows assistance:** approved app, file, window and media controls, research, planning, memory, reminders and notifications are retained.
- **Warm Potato styling:** cream, potato-gold and toasted-orange colors plus a simple animated potato face.

## Build requirements
The source remains on the original .NET 10 Windows desktop architecture. Install the .NET 10 SDK and Git for Windows. Build and packaging scripts remain in `scripts/` and the GitHub Actions workflow remains under `.github/workflows/`.

The Windows packaging script is `scripts/package.ps1`. This branch has **not** been built or run on Windows in this chat session; run the build and tests before daily use.

## Important scope notes
- This application is a Windows desktop assistant/overlay, **not a replacement Windows operating system**.
- PC actions remain permission-gated. It does not get unrestricted terminal, PowerShell or arbitrary script execution.
- A separate in-app username/password login screen and multi-user profile switcher are not implemented in this first pass. The app continues to use the signed-in Windows profile and existing local data store.
- Google sign-in in Connections, where present, is an optional Gmail/Calendar connector and is not ALOO account login.
- Internal C# namespaces and executable assembly names are retained in this pass to avoid breaking project references. Visible branding is ALOO.

See `docs/ARCHITECTURE.md`, `docs/DESIGN_SYSTEM.md` and `docs/ALOO_CONVERSION_STATUS.md` for technical details and remaining work.