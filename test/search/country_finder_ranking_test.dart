import 'package:country_selector/src/search/country_finder.dart';
import 'package:country_selector/src/search/searchable_country.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

void main() {
  test('an exact ISO code ranks ahead of matching initials', () {
    final results = CountryFinder().whereText(
      text: 'ci',
      countries: [
        SearchableCountry(IsoCode.KY, '1', 'Cayman Islands'),
        SearchableCountry(IsoCode.CI, '225', 'Ivory Coast'),
      ],
    );

    expect(results.map((country) => country.isoCode), [IsoCode.CI, IsoCode.KY]);
  });

  test('a repeated letter in a long country name still matches', () {
    final results = CountryFinder().whereText(
      text: 'Australlia',
      countries: [
        SearchableCountry(IsoCode.AT, '43', 'Austria'),
        SearchableCountry(IsoCode.AU, '61', 'Australia'),
      ],
    );

    expect(results.map((country) => country.isoCode), [IsoCode.AU]);
  });

  test('reordered Arabic words match their country', () {
    final results = CountryFinder().whereText(
      text: 'المتحدة العربية الإمارات',
      countries: [
        SearchableCountry(IsoCode.SA, '966', 'المملكة العربية السعودية'),
        SearchableCountry(IsoCode.AE, '971', 'الإمارات العربية المتحدة'),
      ],
    );

    expect(results.map((country) => country.isoCode), [IsoCode.AE]);
  });
}
