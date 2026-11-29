# Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed
- Support `string_search_algorithms` 1.0.1 through 2.x and `circle_flags`
  5.0.1 through 7.x while retaining Flutter 3.38.5 support.
- The example follows the device's preferred supported language (English or Arabic).

### Fixed
- Rank an exact two-letter ISO code above matching country-name initials.
  Submitting `ci` now selects Ivory Coast.
- Render modal sheet controls in apps using the standalone Material package
  and its compatibility bridge.
- Declared `uses-material-design: true`, so the Material asset bundle (including
  the shader behind the Material 3 ink splash) is available to consumers and to
  widget tests.

## [1.0.0] - 2026-02-02

### Added
- Initial release of `country_selector`.
- Support for selecting countries via Page or Sheet widgets.
- Search functionality with fuzzy matching and typo tolerance.
- Built-in localization support.
- Customizable UI elements (styles, search box, flag size).
- Support for favorite countries pinned to the top.
- Platform-aware optimizations (e.g. web flag preloading).
