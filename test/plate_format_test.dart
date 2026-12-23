import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:novaride_driver/core/utils/plate_format.dart';

void main() {
  group('SyrianPlate', () {
    test('accepts exactly 2 + 5 digits however it is written', () {
      expect(SyrianPlate.isValid('21-61293'), isTrue);
      expect(SyrianPlate.isValid('2161293'), isTrue);
      expect(SyrianPlate.isValid('21 61293'), isTrue);
    });

    test('rejects anything shorter, longer or empty', () {
      expect(SyrianPlate.isValid(null), isFalse);
      expect(SyrianPlate.isValid(''), isFalse);
      expect(SyrianPlate.isValid('21-6129'), isFalse);
      expect(SyrianPlate.isValid('21-612933'), isFalse);
    });

    test('normalizes to NN-NNNNN', () {
      expect(SyrianPlate.normalize('2161293'), '21-61293');
      expect(SyrianPlate.normalize('21 61293'), '21-61293');
      expect(SyrianPlate.normalize(' ABC '), 'ABC');
    });
  });

  test('formatter shows digits as NN-NNNNN and caps at 7 digits', () {
    final f = SyrianPlateFormatter();
    TextEditingValue run(String t) =>
        f.formatEditUpdate(TextEditingValue.empty, TextEditingValue(text: t));
    expect(run('2').text, '2');
    expect(run('216').text, '21-6');
    expect(run('2161293').text, '21-61293');
    expect(run('216129399').text, '21-61293');
    expect(run('21a-6b1293').text, '21-61293');
  });
}
