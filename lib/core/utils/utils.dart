import 'dart:math';

/// General utility functions.
abstract class AppUtils {
  static String formatValue(double value, {int decimals = 3}) {
    if (value.isNaN || value.isInfinite) return '---';
    if (value == 0) return '0';

    final prefixes = ['f', 'p', 'n', 'µ', 'm', '', 'k', 'M', 'G', 'T'];
    final exponent = (log(value.abs()) / log(1000)).floor();
    final clampedExp = exponent.clamp(-5, 4);
    final scaled = value / pow(1000, clampedExp);

    return '${scaled.toStringAsFixed(decimals)} ${prefixes[clampedExp + 5]}';
  }

  static String formatFrequency(double hz) => formatValue(hz, decimals: 2) + 'Hz';
  static String formatResistance(double ohm) => formatValue(ohm, decimals: 2) + 'Ω';
  static String formatCapacitance(double f) => formatValue(f, decimals: 2) + 'F';
  static String formatInductance(double h) => formatValue(h, decimals: 2) + 'H';
  static String formatVoltage(double v) => formatValue(v, decimals: 2) + 'V';
  static String formatCurrent(double a) => formatValue(a, decimals: 2) + 'A';
  static String formatPower(double w) => formatValue(w, decimals: 2) + 'W';
  static String formatTemperature(double c) => '${c.toStringAsFixed(1)} °C';

  static double clamp(double value, double min, double max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }

  static double lerp(double a, double b, double t) => a + (b - a) * t;

  static double roundTo(double value, int decimals) {
    final mod = pow(10, decimals);
    return (value * mod).round() / mod;
  }
}
