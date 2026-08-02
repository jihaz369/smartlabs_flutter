/// Global application constants.
abstract class AppConstants {
  static const String appName = 'SmartLab AI Ultimate';
  static const String appVersion = '11.0.0';
  static const String appBuild = '110';
  static const String databaseName = 'smartlab.db';
  static const int databaseVersion = 1;

  // Physics constants
  static const double boltzmannConstant = 1.380649e-23; // J/K
  static const double elementaryCharge = 1.602176634e-19; // C
  static const double vacuumPermittivity = 8.854187817e-12; // F/m
  static const double speedOfLight = 299792458; // m/s
  static const double planckConstant = 6.62607015e-34; // J·s
  static const double absoluteZero = -273.15; // °C

  // Electrical
  static const double copperResistivity = 1.68e-8; // Ω·m at 20°C
  static const double copperTempCoeff = 0.00393; // /°C
  static const double aluminumResistivity = 2.65e-8; // Ω·m

  // Thermal
  static const double airThermalConductivity = 0.026; // W/(m·K)
}
