import 'component.dart';

/// Resistor component model.
class Resistor extends ElectronicComponent {
  final double resistance; // Ω
  final double tolerance; // %
  final double? powerRating; // W
  final double? temperatureCoefficient; // ppm/°C
  final String? composition; // Carbon, Metal Film, Wirewound, etc.

  Resistor({
    required super.id,
    required super.partNumber,
    required super.manufacturer,
    required super.description,
    required super.package,
    super.category = 'Resistor',
    super.quantity,
    super.storageLocation,
    super.supplier,
    super.purchaseDate,
    super.cost,
    super.datasheetPath,
    super.photoPath,
    super.notes,
    required this.resistance,
    this.tolerance = 5,
    this.powerRating,
    this.temperatureCoefficient,
    this.composition,
  });

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'partNumber': partNumber,
    'resistance': resistance,
    'tolerance': tolerance,
    'powerRating': powerRating,
    'composition': composition,
  };
}
