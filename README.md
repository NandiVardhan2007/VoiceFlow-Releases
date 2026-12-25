<p align="center"><img src="docs/images/logo.png" width="96" alt=""></p>
<h1 align="center">VoiceFlow</h1>
<p align="center"><b>Speak instead of typing, in any app. Your voice never leaves your device.</b></p>
<p align="center">
  <a href="https://github.com/NandiVardhan2007/VoiceFlow-Releases/releases/latest"><img src="https://img.shields.io/github/v/release/NandiVardhan2007/VoiceFlow-Releases?label=version&color=6C358C" alt="Newest version"></a>
  <img src="https://img.shields.io/badge/Windows%2011-supported-1A1A1A" alt="Windows 11">
  <img src="https://img.shields.io/badge/Android%2013%2B-supported-1A1A1A" alt="Android 13 or later">
  <img src="https://img.shields.io/badge/macOS%2014%2B-beta-1A1A1A" alt="macOS 14 or later, beta">
  <img src="https://img.shields.io/badge/Linux-beta-1A1A1A" alt="Linux, beta">
  <img src="https://img.shields.io/badge/price-free-1A1A1A" alt="Free">
</p>

Hold a key, talk, and let go. VoiceFlow writes what you said at your cursor: punctuated, with the "um"s and slips removed.
There is no account, no subscription, no word limit and no tracking. Speech is recognised on your own computer or phone, so it also works offline.

<p align="center"><img src="docs/images/windows.png" width="820" alt="VoiceFlow on Windows, showing recent dictations in English and Telugu"></p>

## Highlights

- **Works everywhere you type:** chats, mail, documents, browsers, code editors and terminals
- **English and Telugu, even in one sentence.** VoiceFlow notices which one you speak: `నేను meeting కి five minutes late అవుతాను.`
- **Says what you meant.** "Let's meet at 2, actually 3" becomes "Let's meet at 3."
- **Your words, your way:** a personal dictionary, snippets for text you repeat, and a writing style for each kind of app
- **Meeting notes** *(Windows)* that write down both sides of a call, without a bot joining it
- **Private by design.** Recordings and text stay on your device, and you decide how long they are kept

## Install

| | |
|---|---|
| **Windows 11** | [Download the setup](https://github.com/NandiVardhan2007/VoiceFlow-Releases/releases/latest), or paste this into PowerShell:<br>`irm https://raw.githubusercontent.com/NandiVardhan2007/VoiceFlow-Releases/main/install.ps1 \| iex` |
| **Android 13 or later** | [Download the .apk](https://github.com/NandiVardhan2007/VoiceFlow-Releases/releases/latest) on your phone and open it |
| **Mac** *(beta)* | A Mac with an Apple chip and macOS 14 or later. Paste this into Terminal:<br>`curl -fsSL https://raw.githubusercontent.com/NandiVardhan2007/VoiceFlow-Releases/main/install.sh \| sh` |
| **Linux** *(beta)* | A 64-bit Intel or AMD computer. Paste the same line into a terminal |

VoiceFlow looks for new versions by itself and asks before installing one.

<details>
<summary><b>Windows shows a warning</b></summary>

The setup is not signed yet, so Windows may say "Windows protected your PC". Choose **More info**, then **Run anyway**.
VoiceFlow installs for you only and needs no administrator rights. Remove it any time in Settings > Apps.
</details>

<details>
<summary><b>Android calls the setting "restricted"</b></summary>

Open VoiceFlow's app info page, tap the three dots at the top, and choose **Allow restricted settings**. Then turn VoiceFlow on under Accessibility.
Android needs this so that VoiceFlow can show its bubble and type for you. It stays away from password boxes and banking apps.
</details>

<details>
<summary><b>First start on a Mac</b></summary>

macOS asks for the microphone, and for **Accessibility**, which VoiceFlow needs to hear your key and to type for you. Turn it on in System Settings > Privacy & Security > Accessibility.
In System Settings > Keyboard, set **Press fn key to** to **Do Nothing**. After an update, macOS may ask for Accessibility again, because the app is not signed by Apple yet.
If you downloaded the .dmg with a browser, macOS refuses to open it. Use the Terminal line above instead.
</details>

<details>
<summary><b>Linux with Wayland</b></summary>

With X11, VoiceFlow works like on Windows. Wayland does not let programs listen to keys or type for you.
There, open your desktop's keyboard settings and add a shortcut for `~/.local/bin/VoiceFlow.AppImage --toggle`. Press it to start and to stop. Your text is then copied, and you paste it with Ctrl + V.
</details>

## Use it on Windows

| Do this | To |
|---|---|
| Hold **Caps Lock** | Dictate. Shift + Caps Lock still switches capitals |
| Tap **Caps Lock** twice, or **Ctrl + Win + Space** | Dictate without holding. Press again to finish |
| **Esc** | Cancel, with a moment to undo |
| **Alt + Shift + Z** or **X** | Paste or copy the last dictation again |
| **Win + Alt + 1** or **2** | Polish the selected text, or turn it into an AI prompt |
| **Win + Alt + M** | Start or stop meeting notes |
| **Win + Alt + S** | Open the scratchpad |
| Hold **Ctrl + Win + Alt** | Give a command. Turn this on in Settings first |

Every shortcut can be changed in Settings. If you use another dictation app, quit it first, because two apps cannot share a key.

You can dictate right after installing. The accurate speech models then download by themselves: 660 MB for English, and 137 MB for Telugu if you use it.

## Use it on a Mac or on Linux

| | Mac | Linux |
|---|---|---|
| Hold to dictate | **fn** | **Ctrl + Super** |
| Dictate without holding | Tap it twice | Tap it twice |
| Start or stop meeting notes | **Option + Command + M** | **Alt + Super + M** |

These versions are new. Meeting notes on a Mac hear only your microphone, and calls are noticed by themselves on Windows only.

## Use it on Android

<p align="center"><img src="docs/images/android.png" width="820" alt="VoiceFlow on Android: how it works, writing styles and settings"></p>

Tap a text box in any app and a small bubble appears beside the keyboard. Tap it, speak, and tap the tick, or hold it while you speak.
Drag it to either side of the screen. Drag it to the bottom to hide it for 10 minutes, and shake the phone to bring it back.

## Meeting notes

VoiceFlow offers to take notes when you join a call in Zoom, Teams, Google Meet, Webex, Slack, Discord or WhatsApp.
It writes down your microphone as "You" and the computer's sound as "Them", and can sum the meeting up with decisions and next steps.

**Tell the others first.** In many places, recording without consent is against the law.

## Languages

| Language | Windows, Mac, Linux | Android |
|---|---|---|
| English | Yes | Yes |
| Telugu, also mixed with English | Yes, in Telugu script or English letters | Yes, after a 137 MB download |
| Dutch, French, German, Italian, Polish, Spanish | Yes | Yes |
| 18 more European languages | Yes | No |

Tidying up and writing styles work in English.

## Privacy

- Your voice is turned into text on your device. Nothing you say is sent anywhere.
- Recordings are deleted after 24 hours unless you choose otherwise. Text stays until you delete it, or is never stored if you prefer.
- VoiceFlow goes online only to download speech models, to look for a new version, and when you ask it to open a web search.
- It never appears in password fields.

## Good to know

- **Speed:** on a laptop with an Intel i5-13450HX, a sentence appears in well under a second after you stop speaking. Tidying up with the optional language model adds about a second.
- **Memory:** about 1.5 GB on a computer.
- **Optional language model:** with [Ollama](https://ollama.com/download/windows) and Qwen (3.3 GB), VoiceFlow also fixes grammar, rewrites text and sums up meetings. Everything else works without it.
- **Accuracy:** no speech recognition is perfect. Add names and unusual words to the Dictionary, so they are spelled your way.
- **Programs running as administrator** cannot receive text, because Windows blocks it. VoiceFlow says so and offers to copy the text instead.
- **Clipboard:** pasting borrows it for about a second, then puts back what was there.

## Help and ideas

Something does not work, or you have an idea? [Open an issue](https://github.com/NandiVardhan2007/VoiceFlow-Releases/issues). Please add your VoiceFlow version, and what you said and what it wrote.

VoiceFlow is free to use. It is built on the work of others, including NVIDIA Parakeet, AI4Bharat IndicConformer, Cactus Whistle, ONNX Runtime and Qt. Their licences are listed in `THIRD_PARTY.txt` in the installation folder.

