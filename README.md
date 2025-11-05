# DiceRoller

A simple Flutter app to roll a dice, showcasing stateful UI updates, custom widgets, and an optional liquid-glass effect on the roll button.

## Features

- Roll a dice and display the current result as an asset image.
- Reusable StyledText widget and configurable button UI.
- Optional Liquid Glass integration for a glossy, glassy button appearance.

## Getting Started

- Prerequisites: Flutter SDK installed and set up on your machine.
- Clone the repo, fetch dependencies, and run on a device or emulator.

Follow these steps:

`git clone https://github.com/your-username/DiceRoller.git`<br>
`cd DiceRoller`<br>
`flutter pub get`<br>
`flutter run`<br>

## Project Structure

- lib/: app source code (widgets, state, and UI).
- assets/images/: dice face images named dice-1.png … dice-6.png referenced by the app.
- pubspec.yaml: dependencies and asset declarations (ensure assets are listed).

## Configuration

- Update assets in pubspec.yaml under flutter: assets: so the dice images load correctly.
- To enable the liquid-glass effect, add the package to pubspec.yaml and wrap the button with LiquidGlassLayer/LiquidGlass as needed.

## Run Tests

If you add tests later, include commands like flutter test and a brief note on coverage/badges.

## Resources

- Flutter codelabs and cookbook for patterns and samples when extending the app.
