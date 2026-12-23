import 'package:flutter/services.dart';

/// New Syrian licence plate: 2 digits, then 5 digits (e.g. 21-61293).
class SyrianPlate {
  SyrianPlate._();

  /// Vehicles whose plate format is not the new private-car one (motorcycles,
  /// yellow taxis, microbuses): the plate is typed as free text.
  static bool usesFreeText(String? vehicleType) =>
      const {'motorcycle', 'bike', 'scooter', 'taxi', 'microbus'}
          .contains(vehicleType);

  static String digitsOf(String text) => text.replaceAll(RegExp(r'[^0-9]'), '');

  /// True when [text] holds exactly 7 digits (separators ignored).
  static bool isValid(String? text) => digitsOf(text ?? '').length == 7;

  /// "2161293" / "21 61293" / "21-61293" -> "21-61293". Anything else is returned as is.
  static String normalize(String text) {
    final d = digitsOf(text);
    return d.length == 7 ? '${d.substring(0, 2)}-${d.substring(2)}' : text.trim();
  }
}

/// Types digits only and shows them as NN-NNNNN.
class SyrianPlateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final d = SyrianPlate.digitsOf(newValue.text);
    final capped = d.length > 7 ? d.substring(0, 7) : d;
    final text = capped.length > 2
        ? '${capped.substring(0, 2)}-${capped.substring(2)}'
        : capped;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
