# Varai · வரை

> *வரை* - Tamil word for "to draw" or "to inscribe." Every stroke is an act of remembrance.

**Swift Student Challenge 2026 Winner**

Varai is an iPad-first Tamil script handwriting learning app that bridges cultural heritage and modern technology. Built for learners with a personal connection to Tamil (diaspora children, heritage speakers, curious beginners), it teaches the Tamil script through guided tracing, stroke validation, and cultural storytelling.



## Overview

Tamil is one of the world's oldest living languages, yet its script is rarely taught outside of formal classroom settings. Varai makes that learning intimate and tactile, the way it was always meant to be learned: by hand.

The app uses Apple Pencil for character tracing, validates stroke accuracy in real time, and wraps every lesson in cultural context, so learners don't just memorize shapes. They understand what they're inheriting.



## Features

- **Apple Pencil Tracing** - Draw Tamil characters directly on screen with guided stroke paths using PencilKit
- **Stroke Validation** - Real-time feedback on stroke order, direction, and accuracy
- **Cultural Facts** - Each character is paired with its linguistic history and cultural significance
- **Word Reinforcement Views** - Characters are shown in the context of real Tamil words, grounding abstract shapes in meaning
- **Milestone Overlays** - Celebratory moments that mark progress through the script
- **Audio Pronunciation** - Character sounds via AVFoundation, so writing and speaking develop together



## Tech Stack

| Layer | Technology |
|---|---|
| Language | Swift |
| UI Framework | SwiftUI |
| Handwriting Input | PencilKit |
| Audio | AVFoundation |
| Platform | iPadOS (Swift Playgrounds / Xcode) |
| Package Format | `.swiftpm` |



## Architecture Notes

### Stroke Data
Reference strokes for each Tamil character were hand-drawn and recorded, then encoded as Base64 strings and embedded directly within Swift source files. This approach was chosen to resolve resource bundling limitations inherent to the `.swiftpm` package format, which does not support asset catalogs in the same way as a full Xcode project. Embedding data in-source ensures the app works reliably in Swift Playgrounds without external file dependencies.

### Validation
Stroke validation compares the learner's drawn path against reference stroke data, checking spatial coverage and sequencing. Feedback is delivered immediately, keeping the learning loop tight.



## Design Philosophy

Varai was designed around one belief: **learning a script is not just cognitive, it's cultural and physical.** The act of drawing a character with your hand creates a different kind of memory than reading it on a screen.

Every design decision reflects this:
- The tracing canvas is spacious and uncluttered, with the character as the focus
- Cultural facts appear after a character is completed, as a reward for the effort
- Milestones are warm and unhurried, not gamified for engagement metrics



## Background

Varai was built as an Apple Swift Student Challenge 2026 submission. The idea came from a personal place, a desire to reconnect with Tamil script through the same medium Tamil has always lived in: the hand.

The project was developed solo using Swift Playgrounds on iPad and Xcode on Mac. All stroke data, validation logic, UI, and audio integration were built from scratch.



## Status

Submitted to and selected by Apple as part of Swift Student Challenge 2026.



