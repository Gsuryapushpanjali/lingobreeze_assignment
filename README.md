# LingoBreeze — Flutter Internship Assignment

Two-screen Flutter experience that recreates the onboarding flow shown in the reference video: an animated hero carousel followed by a language selection screen.

## How to Run
1. Install Flutter (tested on 3.10+).
2. From the project root run:
   - `flutter pub get`
   - `flutter run`
3. Assets: mascot emoji is rendered inline; only built-in assets are required (`assets/images/AI.jpg` is unused but kept for completeness).

## What’s Included
- **Onboarding carousel** with three hero cards, floating mascot, pulsing CTA, wave-shaped footer, skip control, and a closing “Journey Awaits” modal that leads to the next screen.
- **Language selection screen** with animated chat bubble hint, hero carry-over via `Hero`, selectable chips, and a gated Continue button.
- **Styling** driven by Google Fonts (Poppins) and smooth micro-interactions for transitions.

## Animations & Effects
- `PageView` + `SmoothPageIndicator` for slide transitions.
- Floating hero bobbing via `AnimationController`.
- Pulsing CTA scale loop.
- Animated wave footer color swap per slide.
- Modal card entrance with `ScaleTransition` + `FadeTransition`.
- Hero handoff to the language screen.
- Language chips animate selection with color/shine; chat bubble gently bobs.

## Notes / Improvements
- Hook the Continue action to onboarding completion logic or backend onboarding state.
- Replace emoji mascots with final illustrated assets/Lottie when available.
- Extend localization to honor the selected language immediately.