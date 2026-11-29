# country_selector

A highly customizable and localized country selector for Flutter, featuring fuzzy search, flag support, and flexible display options (full page or modal sheet).

## Features

*   **Flexible Display:** Use it as a full page or a modal bottom sheet.
*   **Powerful Search:**
    *   Search by country name, dial code, or ISO code.
    *   Fuzzy search algorithms (typo tolerance) handling localizations and diacritics.
    *   Smart sorting with exact matches and favorites prioritized.
*   **Localization:** Built-in localization support.
*   **Customization:** Fully customizable styles for text, search box, and flags.
*   **Favorites:** Pin favorite countries to the top of the list.
*   **Flag Support:** Displays country flags using `circle_flags`.

## Installation

Install this fork from GitHub. It supports Flutter 3.38.5 and later.

```yaml
dependencies:
  country_selector:
    git:
      url: https://github.com/omar-hanafy/country_selector
      ref: main
```

## Usage

### Basic Usage

You can use the `CountrySelector.page` or `CountrySelector.sheet` static methods to display the selector.

#### Full Page

```dart
import 'package:country_selector/country_selector.dart';
import 'package:flutter/material.dart';

void showCountryPage(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute(
      builder: (context) => CountrySelector.page(
        onCountrySelected: (IsoCode isoCode) {
          print('Selected country: ${isoCode.name}');
          Navigator.of(context).pop();
        },
      ),
    ),
  );
}
```

#### Modal Sheet

For the best experience in a modal sheet, use `DraggableScrollableSheet` and pass the scroll controller.

```dart
import 'package:country_selector/country_selector.dart';
import 'package:flutter/material.dart';

void showCountrySheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return CountrySelector.sheet(
          onCountrySelected: (IsoCode isoCode) {
            print('Selected country: ${isoCode.name}');
            Navigator.of(context).pop();
          },
          scrollController: scrollController,
        );
      },
    ),
  );
}
```

### Localization

The selector provides English and Arabic country names and search messages.
Pass its generated delegates and locale list directly to an SDK `MaterialApp`.

```dart
import 'package:country_selector/country_selector.dart';
import 'package:flutter/material.dart';

MaterialApp(
  localizationsDelegates: CountrySelectorLocalization.localizationsDelegates,
  supportedLocales: CountrySelectorLocalization.supportedLocales,
  // ...
)
```

### Apps using the standalone Material library

On Flutter 3.50, an app using `package:material_ui` can host the selector with
Flutter's compatibility bridge. Install the app's Material delegates and the
selector delegate, then wrap the navigator. Pages and modal sheets can then
read SDK localizations and the colors and text styles mapped by the bridge.

```dart
import 'package:country_selector/country_selector.dart';
import 'package:material_ui/material_ui.dart';

MaterialApp(
  localizationsDelegates: const [
    ...GlobalMaterialLocalizations.delegates,
    CountrySelectorLocalization.delegate,
  ],
  supportedLocales: CountrySelectorLocalization.supportedLocales,
  builder: (context, child) => MaterialUiCompatibilityBridge(child: child!),
  // ...
)
```

If you set `searchBoxDecoration`, use `InputDecoration` from
`package:flutter/material.dart`. The selector keeps this SDK type for existing
callers on both the minimum and current Flutter versions.

### Customization

Both `page` and `sheet` constructors allow extensive customization:

```dart
CountrySelector.page(
  onCountrySelected: (isoCode) {},
  favoriteCountries: [IsoCode.US, IsoCode.GB], // Pin favorites
  showDialCode: true, // Show +1, +44, etc.
  flagSize: 30,
  noResultMessage: "No country found",
  searchBoxDecoration: InputDecoration(
    labelText: "Search Country",
    border: OutlineInputBorder(),
  ),
  // ... and many more style properties
)
```

## Performance

Pass the countries you expect to show to `preloadFlags`. Omitting `isoCodes`
preloads the full list.

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CountrySelector.preloadFlags(isoCodes: [IsoCode.EG, IsoCode.GB]);
  runApp(MyApp());
}
```
