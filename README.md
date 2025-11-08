# Partner Lab 3 – Memory Game (MVVM + Animations)

**Group:** Partner 18 • **Partner:** Mohammad Reza Zarei *(solo)* • **Date:** 2025-11-08

## What’s New vs Lab2
- Migrated to **strict MVVM** (no game logic in Views).
- Added **3D card flip** with smooth timing and **blue card back** 


## Architecture (MVVM)
- **Model**: `MemoryGame<CardContent>` generic engine with `Card` state, matching, and shuffle.
- **ViewModel**: `GameViewModel` exposes `cards`, `title`, `score`, creates pairs from **image names**.
- **Views**:
  - `ContentView` → grid & controls.
  - `FlowerCard` → single card; shows `Image(card.content)` if the asset exists; otherwise `Text` fallback.

## Animations & Transitions
- **Flip**: `rotation3DEffect` around Y-axis with `easeInOut(0.35)`.
- **Matched feedback**: slight fade.
- **Blue back**: `RoundedRectangle.fill(.blue)` with a white `?` overlay.

## Recording (What to Say)
1. **MVVM**: Point to Model (generic engine) → ViewModel (binds images) → Views (render only).
2. **Animations**: Explain the flip line in `FlowerCard`, and the blue back.
3. **Images**: Show `Assets.xcassets` and how names map to cards.

## Notes / Future Work
- Add difficulty selector (pairs 6/8/10).
- Add move counter and timer.
- Persist best score with `AppStorage`.

---
**Repo & Video**: Click the link below to watch the demo of the project:

[ Watch Demo Video](Media/Lab3_Demo.mp4)
