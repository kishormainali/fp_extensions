# FP Extensions Changelog

## 2.1.0 - 2026-10-09

> Behavior changes:

- `DateTime.timeAgo` now distinguishes future dates (`in 5 minutes`) from past dates (`5 minutes ago`); previously future dates also read "ago".
- `DateTime.timeAgo` uses correct singular/plural (`1 second`, not `1 seconds`) and drops "about" (`a minute ago`, `an hour ago`, `a month ago`).
- `DateTime.timeAgo` ignores `timeZoneOffset` (kept for compatibility); the old offset shifted "now" and skewed the result.

> Non-breaking changes:

- Added `ordinalSuffix` and `ordinalDay` to DateTime for English ordinal days (`1st`, `2nd`, `3rd`, `11th`).
- Added `formatOrdinal` to DateTime; the unquoted `do` token in a pattern renders the ordinal day (`MMMM do, y` -> `December 2nd, 2025`).
- Added localization to `DateTime.timeAgo` via `TimeAgoMessages` (en, es, fr, de built in). Add languages with `TimeAgoMessages.register` or pass `messages:` per call.
- Added optional `pastSuffix`, `futurePrefix` and `messages` parameters to `DateTime.timeAgo`.
- Added `flutter_test` dev dependency and DateTime tests.

## 2.0.0 - 2026-02-24

> Breaking changes:

- Updated DateTime extensions to support Locale and timezone offsets in the format of +hh:mm or -hh:mm, with optional 'UTC' prefix.

> Non-breaking changes:

- Added containsIgnoreCase extension to String for case-insensitive substring checks.
- Added startsWithIgnoreCase extension to String for case-insensitive prefix checks.
- Added endsWithIgnoreCase extension to String for case-insensitive suffix checks.
- Added padXY extension to Widget for symmetric padding.
- Removed responsive parameter from widget extensions

## 1.2.2

- update dependencies

## 1.2.1

- rename TextStyle's `black` extension to `blackBold` to avoid conflict with `black` color

## 1.2.0

- added TextStyle extensions

## 1.0.3

- add extension on BuildContext to get theme extensions

## 1.0.2

- updates

## 1.0.1

## 1.0.0

- Initial release
