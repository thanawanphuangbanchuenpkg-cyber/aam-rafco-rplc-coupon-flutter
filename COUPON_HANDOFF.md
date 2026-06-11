# Coupon Feature Handoff

## Brand Theme Mapping

Coupon no longer selects AAM / RAFCO / RPLC colors from URL query strings.
It uses `AppColors.configureBrand(...)` in `lib/theme/app_theme.dart`.

For production merge, call this before opening `CouponFlowPage`:

```dart
AppColors.configureBrand(
  Get.find<AppConfigService>().countryConfigCollection,
);
Get.to(() => const CouponFlowPage());
```

Accepted production brand values:

- `aam`
- `rafco`
- `rplc`

Local preview can select a brand with:

```bash
flutter run --dart-define=COUPON_BRAND=aam
flutter run --dart-define=COUPON_BRAND=rafco
flutter run --dart-define=COUPON_BRAND=rplc
```

## Production Color Sources

The coupon palette mirrors the production brand colors:

- AAM: purple `0xff792aff`, orange `0xffff8a1f`
- RAFCO: blue `0xff22409a`, red `0xffea1b23`
- RPLC: green-gray `0xff6a7165`, yellow `0xffffc20e`

Keep coupon UI using semantic color getters such as `AppColors.primary`,
`AppColors.orange`, `AppColors.primarySoft`, `AppColors.border`, and
`AppColors.productPanel`. Do not hardcode a brand in widgets.

## Backend Integration Point

The current feature still uses mock coupons. Backend/mobile integration should
replace the mock source behind a coupon service/controller without changing the
screen widgets.
