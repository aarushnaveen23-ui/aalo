# 🥔 ALOO — Potato AI

This repository contains the original Windows assistant source archive and an ALOO / Potato-style conversion patch set.

## Start here
- Read [`ALOO-POTATO/README.md`](ALOO-POTATO/README.md) for the project overview.
- Read [`ALOO-POTATO/docs/ALOO_CONVERSION_STATUS.md`](ALOO-POTATO/docs/ALOO_CONVERSION_STATUS.md) for what is implemented and what remains.
- The original source archive is [`ITACHI-main (1).zip`](ITACHI-main%20(1).zip). It is kept unchanged.

## Prepare the ALOO source on Windows
From the repository root, run this in PowerShell:

```powershell
.\ALOO-POTATO\BUILD_ALOO_SOURCE.ps1
```

The script extracts the original ZIP into `ALOO-POTATO\build-source\ITACHI-main` and overlays the ALOO patch files. It does not overwrite the uploaded ZIP.

The conversion branch currently adds the ALOO and KADWA ALOO personalities, Gemini-only hosted AI, the existing local Gemma/llama.cpp fallback, ALOO voice wake-word work, warm Potato styling and a simple potato mascot. A separate in-app local login and full custom desktop/taskbar shell remain follow-up work.

PC actions remain permission-gated. This is a Windows desktop assistant/overlay, not a replacement Windows operating system. The branch has not yet been built on Windows.