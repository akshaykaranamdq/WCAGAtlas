# WCAG Atlas

Navigate WCAG checkpoints with real-world examples.

**WCAG Atlas** is a SwiftUI iOS app for learning, demonstrating and testing [WCAG 2.2](https://www.w3.org/TR/WCAG22/) success criteria on native iOS. Every scenario is a small, realistic app screen that you can flip between a **❌ Broken** and an **✅ Accessible** implementation. You see the difference, hear what VoiceOver says, and get the SwiftUI fix.

## Purpose

- **Learn:** understand each checkpoint through familiar app patterns (banking, music, checkout, smart home, and more) instead of abstract rules.
- **Demonstrate:** show stakeholders and developers what a failure sounds like to a VoiceOver user, live.
- **Test:** use the Broken screens as known-failure targets for manual audits and automated accessibility tools such as axe DevTools Mobile.

## Checkpoints covered

| Checkpoint | Name | Level | Principle | Scenarios |
|---|---|---|---|---|
| **4.1.2** | Name, Role, Value | A | Robust | 35 |

Planned: 1.1.1 Non-text Content · 1.3.1 Info & Relationships · 1.4.3 Contrast (Minimum) · 2.4.6 Headings & Labels · 2.5.8 Target Size (Minimum). A checkpoint tile appears on the home screen only once it has scenarios.

### 4.1.2 Name, Role, Value: 35 scenarios

Severity: 6 Critical · 27 Serious · 2 Moderate

| # | Category | Scenarios |
|---|---|---|
| 01–05 | **Name & Labels** | Brightness slider, record button, account number field, favourite (heart) button, crop tool |
| 06–13 | **Roles, Links & Static Text** | Settings row, article headline, Place Order button, tracking ID, app version, mail row, privacy policy link, event popover |
| 14–18 | **States & Values** | Wishlist bookmark, smart lock, disabled Pay button, filter pill, FAQ accordion |
| 19–35 | **Custom vs. Native Controls** | Alert, text editor, text field, page dots, picker, date picker, progress bar, search bar, segmented control, slider, stepper, switch, tab bar, star rating, checkbox, radio group, dropdown |

## Features

- **Checkpoint tiles** on the home screen.
- **Scenario list** grouped by category, with a severity filter.
- **Scenario screen** with:
  - a live, interactive demo you can switch between Broken and Accessible
  - a **VoiceOver speaks** card that updates as you interact (for example, drag the slider and the spoken value changes)
  - the SwiftUI fix as a code snippet you can select and copy
- **Accessible by design:** Dynamic Type up to the largest accessibility sizes (layouts reflow), VoiceOver headings and one focus stop per card, Voice Control input labels, Switch Control and Full Keyboard Access, Increase Contrast, Reduce Motion, severity shown by icon + text (never colour alone), and 44-point tap targets.

## Project structure

```
WCAGAtlas/
├── WCAGAtlasApp.swift            App entry point
├── Assets.xcassets
├── Showcase/                     The polished demo app
│   ├── Home/ContentView.swift        Checkpoint tiles
│   ├── Models/ScenarioCatalog.swift  Severity, categories, scenario + checkpoint data
│   └── WCAG412/
│       ├── WCAG412DirectoryView.swift    Scenario list + filter
│       ├── ScenarioDetailView.swift      Scenario screen, cards, severity badge
│       └── Batches/
│           ├── ScenarioBatch01.swift     Demos 01–18
│           └── ScenarioBatch02.swift     Demos 19–35
└── Playground/                   Practice area for trying scenarios before they reach the Showcase
```

## Requirements

- Xcode 26 or later
- iOS 26 or later (iPhone)
- Swift 5, SwiftUI

## Getting started

1. Clone the repo: `git clone https://github.com/akshaykaranamdq/WCAG-Atlas.git`
2. Open `WCAGAtlas.xcodeproj`.
3. Select the **WCAGAtlas** scheme and an iPhone simulator or device, then run (⌘R).
4. Turn on VoiceOver (Settings → Accessibility → VoiceOver, or triple-click the side button if you've set up the Accessibility Shortcut) and explore a scenario in both modes.

## Adding a checkpoint

1. Add the scenarios to `ScenarioCatalog.swift`.
2. Create `Showcase/WCAG<id>/` with its list, detail and demo views.
3. Give the checkpoint a scenario count in `Checkpoint.all`. Its tile then appears automatically.
4. Route the tile in `ContentView.destination(for:)`.

## References

- [WCAG 2.2](https://www.w3.org/TR/WCAG22/)
- [Understanding 4.1.2 Name, Role, Value](https://www.w3.org/WAI/WCAG22/Understanding/name-role-value.html)
- [Apple: Accessibility for SwiftUI](https://developer.apple.com/documentation/swiftui/accessibility)
