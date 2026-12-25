# MatchMagic

A matchstick math puzzle game. Move **one matchstick** to turn an unbalanced equation into a balanced one. 30 regular puzzles plus 3 bonus shape-swapping puzzles.

## Why this project

MatchMagic is a **math-thinking puzzle built for the compulsory-education (K–9) age group**. Its goal is to make simple arithmetic feel like a little magic trick:

- **Spark thinking first.** Each level asks the player to reason about digits, signs and balance, rather than memorize a result.
- **Make simple math fun.** A lighthearted visual style, matchstick sounds and short levels keep the mood playful.
- **Free up parents' hands and phones.** Children can play through the puzzles on their own; parents do not need to read aloud, set questions or check answers each turn.

### Content boundary (important)

This repository contains **puzzle methods, a game framework and templates only**. It intentionally does **not** include textbook content: no textbook passages, vocabulary lists, word lists, question banks, or curriculum-specific knowledge points. The equations are generic number/symbol matchstick puzzles, not copied from any textbook.

### Offline by design

MatchMagic runs **fully offline on both Windows and Android** — no network connection is needed to play:

- All markup, styles, game logic, sounds and the icon are bundled inside the single HTML file; the game never fetches a CDN, external font, image, audio file or web page at runtime.
- The Android APK does **not** request the `INTERNET` permission; it loads the copy of the game stored inside the APK (`assets/index.html`).
- The Windows portable package launches from local files with no remote connection.
- Progress is saved to local device storage only.

## How to play

1. Tap the matchstick you want to move — it highlights.
2. Tap the empty position where it should go.
3. Press **Submit** to check. Tap a highlighted matchstick again to deselect it.

Buttons: **Hint** shows a clue, **Reset** restores the starting equation, **Submit** checks your answer.

## Repository layout

```
web/                  Self-contained single-file game (HTML + CSS + native JS + Web Audio)
  index.html          Runs directly in any modern browser

electron/             Windows desktop wrapper (Electron)
  main.js             Electron entry: loads web/index.html
  package.json        Dependencies and build metadata

android/              Android wrapper (native WebView)
  app/src/main/       Activity, manifest, assets/index.html
  app/build.gradle    Android build config

scripts/
  build-win.ps1       Builds the portable Windows package from the Electron runtime
```

## Run in the browser

Open `web/index.html` directly in a modern browser, or serve the folder locally:

```
python -m http.server 8000
# then visit http://127.0.0.1:8000/web/index.html
```

Progress is saved locally in the device's localStorage.

## Build the Windows package

Requires Node.js 22+. From `electron/`:

```
npm install
npm run start        # preview
```

To produce the portable package, run the helper script from the project root:

```
powershell -ExecutionPolicy Bypass -File scripts/build-win.ps1
```

The portable zip is written to `electron/dist/`.

## Build the Android package

Requires JDK 17, Android SDK (compileSdk 35, build-tools 35) and Gradle 8.7. From `android/`:

```
gradle assembleDebug
```

The debug APK is written to `android/app/build/outputs/apk/debug/`.

## Tech notes

- The game is a single self-contained file: no external images, fonts, audio files or network requests at runtime.
- There is **no background music**. Three CC0 field recordings are embedded as data URIs: a match-strike when a match is picked, a match catching fire after a correct answer, and a toilet flush on a wrong answer. The "set down" tap is synthesized with the Web Audio API.
- Interaction is tap-to-select, tap-to-place; no drag required.
- Respects `prefers-reduced-motion`.

## Audio credits

All field recordings are released under **Creative Commons CC0 1.0 (Public Domain Dedication)** and embedded directly in the game:

| Event | Recording | Author | Source |
| --- | --- | --- | --- |
| Pick a match | "Match Strike 01" (freesound 237390) | squareal | freesound.org |
| Correct answer — match ignition | "Foley_Object_Match_Ignition_Sequence" (freesound 846930) | Nox_Sound | freesound.org |
| Wrong answer — toilet flush | "Toilet flushing sound water" (freesound 561339) | cyberthilop | freesound.org |

## License

MIT
