# Lab 12 — Week 12 UI checkpoint

**Project:** MediFind  
**Student/team:** Bilal / MediFind team  
**Course:** CS-314 Mobile Application Development Lab

## Screens completed

1. **Home** — location banner, category tiles, popular medicine cards, and bottom navigation.
2. **Find medicines** — searchable sample medicines, local pharmacy names, distances, prices, and availability.

The existing splash, sign-in, and registration screens use the app's shared green theme. Sign In opens Home; Home search and medicine links open Find medicines; back navigation returns to the previous screen. All medicine/pharmacy listings are local sample data. No backend/API integration is included in this Week 12 UI checkpoint.

## Contribution note

- **Bilal:** Implemented MediFind home and medicine search UIs, sample content, shared styling, and screen navigation.
- **Other group members:** Add each member's name and their actual contribution here before submission. The project files did not include a group roster, so additional contributions are not filled in.

## Week 13 remaining UI

- Pharmacy dashboard and pharmacy detail/contact screen.
- Orders and profile screens, with sample/empty states.
- Medicine details and search filters.
- Review responsive layout, accessibility labels, and style consistency.

Assign each item to a team member during planning.

## Required screenshots

Save genuine screenshots from the running app in `screenshots/`:

- `screenshots/home.png` — Home screen.
- `screenshots/medicine-search.png` — Find medicines screen.

To capture them: run the Flutter app on a device/emulator from VS Code, tap **Sign In**, capture Home; tap the search field, capture Find medicines. Use the device screenshot shortcut, then copy the PNGs into the paths above. The PNGs still need to be added; the browser capture was interrupted.

## Quick viva preparation

1. **Which widgets build the opening screens?** Scaffold, SafeArea, AppBar, ListView/Column, Text, TextField, Card/ListTile, Row, and NavigationBar.
2. **Why use reusable widgets?** The category tiles and medicine cards keep repeated UI consistent and reduce duplicate layout code.
3. **How does Navigator open the next screen?** `Navigator.pushNamed` opens the registered route; the back action pops it.
4. **Why sample data this week?** Week 12 is for UI and navigation, so sample data lets screen work proceed before backend integration in Week 14.
