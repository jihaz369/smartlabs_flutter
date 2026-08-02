import 'component.dart';

/// Capacitor component model.
class Capacitor extends ElectronicComponent {
  final double capacitance; // F
  final double? voltageRating; // V
  final double? tolerance; // %
  final String? dielectric; // Ceramic, Electrolytic, Tantalum, Film, etc.
  final double? esr; // Ω
  final double? dcl; // DCL (leakage current)
  final double? rippleCurrent; // A
  final double? temperatureRangeLow; // °C
  final double? temperatureRangeHigh; // °C

  Capacitor({
    required super.id,
    required super.partNumber,
    required super.manufacturer,
    required super.description,
    required super.package,
    super.category = 'Capacitor',
    super.quantity,
    super.storageLocation,
    super.supplier,
    super.purchaseDate,
    super.cost,
    super.datasheetPath,
    super.photoPath,
    super.notes,
    required this.capacitance,
    this.voltageRating,
    this.tolerance,
    this.dielectric,
    this.esr,
    this.dcl,
    this.rippleCurrent,
    this.temperatureRangeLow,
    this.temperatureRangeHigh,
  });

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'partNumber': partNumber,
    'capacitance': capacitance,
    'voltageRating': voltageRating,
    'dielectric': dielectric,
    'esr': esr,
  };
}
