# ALOO conversion status

This is a source patch set for the original ZIP. Apply it with `BUILD_ALOO_SOURCE.ps1`; the original ZIP and `main` branch remain unchanged.

## Implemented in this pass
- Visible Settings product title changed to ALOO.
- Warm cream / potato-gold / toasted-orange Settings and spatial palettes.
- An animated potato mascot render path replaces the default eye render.
- ALOO and KADWA ALOO personality setting and prompts.
- Gemini is the only hosted AI provider exposed in the provider registry.
- Existing local Gemma runtime through llama.cpp remains an offline option.
- ALOO wake-word keyword and voice-prompt changes.
- README and design-system documentation updated.

## Existing capabilities retained
- Continuous voice capture and spoken replies, including interruption and voice selection.
- Local memory, SQLite storage, plans, reminders and notifications.
- Approved Windows app, file, window and media controls through the permission guardian.
- Research, task planning and existing integrations.

## Not complete yet
- A separate local username/password login screen and multi-user profile switcher are not implemented in this first pass. The app continues to use the signed-in Windows profile and existing local data directory.
- A complete custom desktop, Start menu and taskbar shell is not implemented. This source remains a Windows desktop assistant/overlay, not a Windows replacement.
- The legacy installer icon and every internal namespace / executable filename have not yet been rebranded.
- The code has not been built or run on Windows during this session. Run the .NET build and automated tests before daily use.

## Safety and compatibility
- PC control stays permission-gated; this patch does not add arbitrary CMD, PowerShell or script execution.
- Old local data and uninstall keys are intentionally retained for backward compatibility.
- Optional Gmail/Calendar OAuth connections are separate integrations, not ALOO account login.