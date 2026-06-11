# AAM Financial Coupon Flow Design QA

source visual truth: Figma `AAMG APP`, selection node `5863:16329`
scope: adapt the PMS coupon Flutter template to the selected AAM coupon-flow handoff

## Figma Tokens Applied

- Primary action/accent: `AAM/Purple/Normal #792AFF`
- Support surfaces: `AAM/Purple soft #F0E6FF` / `#F0E5FF`
- Text primary: `var(--aam-black-100) #1A1818`
- Text muted: `#888780` / `var(--aam-black-50)`
- Card/tab border: `Tab button-active #E3E9F4`
- Disabled surface: `rgba(118,118,128,0.12)`
- Error: `AAM/Error #FF3B30`
- Typography direction: Noto Sans Thai, card title 14/16 bold, tab text 14 regular, caption 10-12.
- Spacing/radius direction: screen inset 16, tabs height 45, card height 106, image 90, reward panel 106, card radius 12, image radius 8, CTA height 34 radius 12.

## Current Result

- Uses the selected Figma coupon handoff as the design guide, not the older cover overview.
- Preserves PMS template behavior: tabs, my coupons, claim coupons, category filter, history, detail, QR/scanner/success flow.
- Restores coupon-flow structure from Figma: 106px app header, 45px menubar, birthday/special section, available coupon section, 106px coupon cards.
- Maps PMS orange color roles to AAM purple roles: dark action color becomes purple, soft orange surfaces become soft purple.
- Replaces earlier AAM home/benefit styling with coupon-card visuals and image thumbnails.

## Visual Evidence

- `output/playwright/figma-selection-coupon-3-ready.png`
- `output/playwright/figma-selection-coupon-3-claim.png`

## Residual Risks

- Some source icons are approximated with Material icons unless already present in local assets.
- Mock data still uses AAM Financial benefit content; product copy can be swapped without changing flow.
- Detail/QR/success screens follow the same token pass, but the first pass focused most tightly on list/card/header/menu fidelity.

status: ready for review
