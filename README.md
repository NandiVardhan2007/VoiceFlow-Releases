# VoiceFlow

Private voice dictation for Windows 11 and Android. Hold a key, speak, let go, and tidy text appears at your cursor.
Speech and text models run on your own device. There is no account and no telemetry.

## Install

**Windows 11:** paste this into PowerShell or Terminal:

    irm https://raw.githubusercontent.com/NandiVardhan2007/VoiceFlow-Releases/main/install.ps1 | iex

Or download **VoiceFlow-Setup** from [Releases](https://github.com/NandiVardhan2007/VoiceFlow-Releases/releases/latest) and open it.
Windows may say "Windows protected your PC", because the file is not signed. Choose **More info > Run anyway**.
It installs for you only and needs no administrator rights. Remove it from Windows Settings > Apps.

**Android 13 or later:** download the **.apk** from [Releases](https://github.com/NandiVardhan2007/VoiceFlow-Releases/releases/latest) on the phone and open it.
Everything it needs is inside. If Android calls the Accessibility setting "restricted", open the app's info page, tap the three dots and choose *Allow restricted settings*.

Both apps look for new versions by themselves and ask before installing one.

On Windows you can dictate straight away with a small built-in speech model. The accurate one (660 MB) downloads by itself and takes over when it is ready.
[Ollama](https://ollama.com/download/windows) is optional. With it, a language model (3.3 GB) also fixes grammar, rewrites text, and sums up meetings.
Without it, dictation works the same and is tidied with simpler rules.

It lives near the clock: click its icon for the window, right-click for the menu.
Needs about 1.5 GB of free memory. A graphics card with 6 GB makes the language model fast.

## Use it on Windows

| Do this | To |
|---|---|
| Hold **Caps Lock** | Dictate (Shift + Caps Lock still switches capitals) |
| Tap **Caps Lock** twice, or **Ctrl + Win + Space** | Dictate without holding; press again to finish |
| **Esc** | Cancel, with a moment to undo |
| **Alt + Shift + Z** / **X** | Paste / copy the last dictation |
| **Win + Alt + 1** / **2** | Polish the selected text / turn it into an AI prompt |
| **Win + Alt + O** | See what the last rewrite changed |
| **Win + Alt + S** | Scratchpad |
| **Win + Alt + M** | Start or stop meeting notes |
| Hold **Ctrl + Win + Alt** | Command mode (turn it on in Settings) |

Every shortcut can be changed in Settings, with up to four each, including the middle and side mouse buttons.
Quit other dictation apps first. Two apps cannot share the same key.

## Meeting notes

Notetaker writes down both sides of a call, or a conversation in the room, and then writes a summary with decisions and next steps.
It offers to start when you join a call in Zoom, Teams, Google Meet, Webex, Slack, Discord or WhatsApp. No bot joins the meeting.

- **Tell the others first.** In many places recording without consent is against the law.
- Lines are labelled "You" (your microphone) and "Them" (the computer's sound). It cannot tell several people on the other side apart, but you can give them one name.
- Headphones give the cleanest result. Without them VoiceFlow removes the echo of the speakers from your side.
- Summaries need Qwen. A one-minute conversation takes about 20 seconds, and long meetings take minutes. Recordings are deleted after 7 days; the text stays.

## Use it on Android

Tap a text box in any app and the bubble appears. Tap it, speak, and tap the tick, or hold it while you speak. The cross cancels.
Drag it to either side. Drag it to the bottom to hide it for 10 minutes, and shake the phone to bring it back.
It stays away from password boxes, number fields and banking apps.

- **Languages:** English, Dutch, French, German, Italian, Polish and Spanish (Settings > Languages). Tidying up and styles work in English.
- **What is kept:** choose in Settings > Local data storage whether dictations stay, disappear after a day, or are never stored.
- The phone app has the dictionary, snippets and styles, but not Transforms, command mode or meeting notes.

## Good to know

- **Speed:** 10 seconds of speech takes about 1.6 to 1.8 seconds to appear with tidying on, and under 1 second with it off (Style > Auto Cleanup > None).
- **Other sound is muted** while you dictate. In Settings > System you can turn that off, or pause the music instead.
- **On battery** Windows slows the graphics chip, so VoiceFlow stops waiting for the language model and uses its own rules.
  They handle fillers, "at 2, actually 3", spoken punctuation and lists, but not general grammar. It tries again when you plug in.
- **Programs running as administrator** cannot receive text. Windows blocks it. VoiceFlow says so and offers Copy.
- **Recordings** are deleted after 24 hours. Text stays until you delete it. Both are in `%LOCALAPPDATA%\VoiceFlow`.
- **Clipboard:** pasting borrows it for about a second, then puts back what was there. Programs that watch the clipboard,
  such as an Android emulator, can see the dictated text.
- **Language:** in India, VoiceFlow notices by itself whether you speak English, Telugu, or both in one sentence. Elsewhere, choose Settings > General > Language > Automatic.
  It downloads a 137 MB model once, and writes Telugu in Telugu script or in English letters. Tidying up, styles and punctuation are simpler there than in English.
  For other European languages, choose "European languages".
- It goes online only to download models, and to open a web search you ask for.

