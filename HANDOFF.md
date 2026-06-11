# AAM Financial Flutter Prototype Handoff

This project is a Flutter frontend prototype for an AAM coupon feature/menu. It was adapted from the existing PMS coupon Flutter template while preserving the original layout, navigation flow, state transitions, responsive phone-frame behavior, QR flow, modal behavior, and seeded preview states.

## Source Design

- Figma file: AAMG APP
- Referenced node: `5863:16329` / `RESPONSIVE CODE SOURCE / Coupon Flow / Responsive Mobile`
- AAM tokens used:
  - AAM Purple: `#792AFF`
  - AAM soft purple: `#F0E6FF` / `#F0E5FF`
  - AAM Black: `#1A1818`
  - Tab border: `#E3E9F4`
  - Disabled BG: `rgba(118,118,128,0.12)`

## What Changed From The Template

- App/package metadata is now `aam_financial_flutter`.
- Android app id is `com.aamfinancial.app`.
- App title and web manifest are now `AAM Financial`.
- Design system colors in `lib/theme/app_theme.dart` were remapped by preserving PMS color roles: PMS dark orange action maps to AAM purple, and PMS soft orange panels map to AAM soft purple.
- The app header, tabs, section headers, coupon cards, category tabs, and detail hero were reworked toward the selected Figma coupon-flow handoff.
- The previous AAM intro/benefit panel was removed because it is not part of the selected coupon-flow design.
- Seed content in `lib/data/mock_coupons.dart` now represents AAM Financial privileges, advisory, fund-fee, academy, insurance, and lifestyle benefits.
- User-facing labels were shifted back toward the selected coupon-flow wording while keeping the original model names to minimize implementation risk.
- Mistaken Home/dashboard prototype widgets were removed so the codebase now matches the requested feature/menu scope.

## Preserved Template Behavior

- `lib/screens/coupon_flow_page.dart` keeps the same state machine:
  - tabs
  - detail view
  - claim flow
  - use method sheet
  - customer QR
  - scanner simulation
  - success screen
- Responsive sizing is preserved:
  - full width on mobile
  - framed phone preview above 430px
  - max app width 430px
- Preview query params are still available:
  - `?claimCouponsPreview=1`
  - `?historyUsedAtPreview=1`

## Key Files

- `lib/main.dart`  
  App bootstrap and Material theme setup.
- `lib/theme/app_theme.dart`  
  AAM color tokens and spacing constants.
- `lib/data/mock_coupons.dart`  
  Mock AAM Financial benefit data.
- `lib/widgets/coupon_tabs_and_cards.dart`  
  App header, main tabs, category tabs, list sections, coupon cards, badges, and thumbnail visuals.
- `lib/screens/coupon_detail_screen.dart`  
  Benefit detail screen and metadata/status UI.
- `lib/screens/coupon_flow_page.dart`  
  Flow/state orchestration.
- `lib/screens/qr_scanner_success_screens.dart`  
  QR, scanner, and success screens.
- `assets/aam/aam_logo.svg`  
  AAM logo exported from Figma MCP asset URL.

## Dev Notes

- Model names still use `Coupon` to preserve the template contract. Rename to `Benefit` or `Privilege` only when backend contracts are ready.
- Replace `seedCoupons` with API data when integration starts.
- Current QR/scanner behavior is a prototype simulation.
- The old `assets/figma/` folder remains for coupon thumbnails, metadata icons, and QR assets. The AAM logo asset remains under `assets/aam/` for future branded surfaces.
- Run `flutter analyze` and `flutter test` before hand-off or merge.
