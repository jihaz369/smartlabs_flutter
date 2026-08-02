/// Unit conversion engine.
class UnitConverter {
  // Temperature
  static double celsiusToFahrenheit(double c) => c * 9 / 5 + 32;
  static double fahrenheitToCelsius(double f) => (f - 32) * 5 / 9;
  static double celsiusToKelvin(double c) => c + 273.15;
  static double kelvinToCelsius(double k) => k - 273.15;

  // Length
  static double mmToInch(double mm) => mm / 25.4;
  static double inchToMm(double inch) => inch * 25.4;
  static double mToFeet(double m) => m * 3.28084;
  static double feetToM(double ft) => ft / 3.28084;

  // Pressure
  static double paToPsi(double pa) => pa * 0.000145038;
  static double psiToPa(double psi) => psi / 0.000145038;
  static double paToBar(double pa) => pa / 100000;

  // Power
  static double wattToDbm(double w) => 10 * (w > 0 ? w : 1e-12).log10() + 30;
  static double dbmToWatt(double dbm) => pow(10, (dbm - 30) / 10).toDouble();

  // Frequency / Wavelength
  static double frequencyToWavelength(double f) => 299792458 / f;
  static double wavelengthToFrequency(double lambda) => 299792458 / lambda;

  // AWG to mm²
  static double awgToMm2(int awg) {
    return 0.012668 * pow(92, (36 - awg) / 39.0).toDouble();
  }

  static double mm2ToAwg(double mm2) {
    return 36 - 39 * (mm2 / 0.012668).log10() / (92).log10();
  }
}

extension DoubleUtils on double {
  double log10() => (this > 0) ? log(this) / ln10 : double.negativeInfinity;
}

import 'dart:math';
