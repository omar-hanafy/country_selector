library;

import 'package:circle_flags/circle_flags.dart';
import 'package:country_selector/src/country_selector_page.dart';
import 'package:country_selector/src/country_selector_sheet.dart';
import 'package:country_selector/src/legacy_material.dart' show InputDecoration;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

export 'package:phone_numbers_parser/phone_numbers_parser.dart' show IsoCode;

export 'src/country_selector_base.dart';
export 'src/country_selector_page.dart';
export 'src/country_selector_sheet.dart';
export 'src/localization/localization.dart';

abstract class CountrySelector {
  /// Preloads flag assets for [isoCodes], or for every ISO code when omitted.
  static Future<void> preloadFlags({Iterable<IsoCode>? isoCodes}) async {
    final countries = isoCodes ?? IsoCode.values;
    await CircleFlag.preload(countries.map((isoCode) => isoCode.name));
  }

  /// Use [CountrySelector.page] if you need to show the selector inside
  /// a widget that is full screen. If you need to show the selector inside
  /// a modal of some sort, use [CountrySelector.sheet] instead.
  static Widget page({
    required void Function(IsoCode) onCountrySelected,
    List<IsoCode>? countries = IsoCode.values,
    List<IsoCode>? favoriteCountries,
    ScrollController? scrollController,
    ScrollPhysics? scrollPhysics,
    bool addFavoritesSeparator = true,
    bool? showDialCode,
    String? noResultMessage,
    bool searchAutofocus = kIsWeb,
    TextStyle? subtitleStyle,
    TextStyle? titleStyle,
    InputDecoration? searchBoxDecoration,
    TextStyle? searchBoxTextStyle,
    Color? searchBoxIconColor,
    double? flagSize,
  }) {
    return CountrySelectorPage(
      onCountrySelected: onCountrySelected,
      countries: countries,
      favoriteCountries: favoriteCountries,
      scrollController: scrollController,
      scrollPhysics: scrollPhysics,
      addFavoritesSeparator: addFavoritesSeparator,
      showDialCode: showDialCode,
      noResultMessage: noResultMessage,
      searchAutofocus: searchAutofocus,
      subtitleStyle: subtitleStyle,
      titleStyle: titleStyle,
      searchBoxDecoration: searchBoxDecoration,
      searchBoxTextStyle: searchBoxTextStyle,
      searchBoxIconColor: searchBoxIconColor,
      flagSize: flagSize,
    );
  }

  /// Use [CountrySelector.sheet] if you need to show the selector inside
  /// a widget that is not full screen. If you need to show the selector
  /// as a full page, use [CountrySelector.page]
  static Widget sheet({
    required void Function(IsoCode) onCountrySelected,
    List<IsoCode> countries = IsoCode.values,
    List<IsoCode> favoriteCountries = const [],
    ScrollController? scrollController,
    ScrollPhysics? scrollPhysics,
    bool addFavoritesSeparator = true,
    bool showDialCode = false,
    String? noResultMessage,
    bool searchAutofocus = kIsWeb,
    TextStyle? subtitleStyle,
    TextStyle? titleStyle,
    InputDecoration? searchBoxDecoration,
    TextStyle? searchBoxTextStyle,
    Color? searchBoxIconColor,
    double? flagSize,
  }) {
    return CountrySelectorSheet(
      onCountrySelected: onCountrySelected,
      countries: countries,
      favoriteCountries: favoriteCountries,
      scrollController: scrollController,
      scrollPhysics: scrollPhysics,
      addFavoritesSeparator: addFavoritesSeparator,
      showDialCode: showDialCode,
      noResultMessage: noResultMessage,
      searchAutofocus: searchAutofocus,
      subtitleStyle: subtitleStyle,
      titleStyle: titleStyle,
      searchBoxDecoration: searchBoxDecoration,
      searchBoxTextStyle: searchBoxTextStyle,
      searchBoxIconColor: searchBoxIconColor,
      flagSize: flagSize,
    );
  }
}
