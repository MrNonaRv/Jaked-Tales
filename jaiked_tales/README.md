# jaiked_tales

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Recent Fixes
- **Audio Mixing & Resuming**: Fixed an issue where the background music would disappear or not resume properly after playing a sound effect or ending a TTS session. The faded volume has been adjusted to 30% and the system now explicitly commands the music player to resume playback when returning to 100% volume.
- **Back Button Navigation**: Fixed an issue where the back arrow was unresponsive on the Story Reader and threw a `GoError` on the Quiz Screen. Updated navigation from `context.go()` to `context.push()` across the app to ensure the navigation stack is properly preserved, allowing `context.pop()` to function correctly.
- **Page Flip Display Bug**: Fixed a visual glitch in the new page flip animation where pages were shrink-wrapping their text content, causing longer pages underneath to bleed through. Pages now stretch to fill the screen to properly obscure underlying content.
- **TTS Race Condition**: Fixed an issue where manually swiping to turn a page while the narrator was speaking would interrupt the audio, fail to read the new page, and reset the music volume prematurely.

## New Features
- **Story Categories & Filtering**: Stories are categorized (e.g., Alamat, Pabula, Kwentong Bayan) and can be easily filtered in the Story Library screen using interactive filter chips.
- **Storybook UI with Page Flip**: The Story Reader now features a realistic, physical book page curl animation when navigating between pages, complemented by a clean serif font and parchment styling for a more immersive reading experience.
- **Narrator (TTS)**: Includes a built-in text-to-speech narrator that reads the stories out loud.
  - **Auto-Advance**: Automatically turns to the next page and continues reading when the current page finishes.
  - **Smart Audio Mixing**: Automatically reduces the background music volume to 30% while the narrator is speaking or while taking a quiz to ensure clarity, and restores it when finished.

## Last Updated
August 25, 2026 at 2:46 PM
