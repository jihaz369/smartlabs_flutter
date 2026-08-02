import 'package:flutter_test/flutter_test.dart';
import 'package:smartlab_ai/core/utils/utils.dart';

void main() {
  group('AppUtils', () {
    test('formatValue with prefixes', () {
      expect(AppUtils.formatValue(1000), '1.000 k');
      expect(AppUtils.formatValue(0.001), '1.000 m');
      expect(AppUtils.formatValue(1e-6), '1.000 µ');
      expect(AppUtils.formatValue(1e9), '1.000 G');
    });

    test('formatResistance', () {
      expect(AppUtils.formatResistance(1000), '1.00 kΩ');
      expect(AppUtils.formatResistance(0.5), '500.00 mΩ');
    });

    test('clamp values', () {
      expect(AppUtils.clamp(5, 0, 10), 5);
      expect(AppUtils.clamp(-5, 0, 10), 0);
      expect(AppUtils.clamp(15, 0, 10), 10);
    });
  });
}
