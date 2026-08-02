import 'component.dart';

/// Diode component model.
class Diode extends ElectronicComponent {
  final double? forwardVoltage; // V
  final double? reverseVoltage; // V
  final double? forwardCurrent; // A
  final double? reverseRecoveryTime; // ns
  final double? junctionCapacitance; // pF
  final String? diodeType; // Rectifier, Schottky, Zener, LED, etc.
  final double? zenerVoltage; // V (for Zener diodes)

  Diode({
    required super.id,
    required super.partNumber,
    required super.manufacturer,
    required super.description,
    required super.package,
    super.category = 'Diode',
    super.quantity,
    super.storageLocation,
    super.supplier,
    super.purchaseDate,
    super.cost,
    super.datasheetPath,
    super.photoPath,
    super.notes,
    this.forwardVoltage,
    this.reverseVoltage,
    this.forwardCurrent,
    this.reverseRecoveryTime,
    this.junctionCapacitance,
    this.diodeType,
    this.zenerVoltage,
  });

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'partNumber': partNumber,
    'forwardVoltage': forwardVoltage,
    'reverseVoltage': reverseVoltage,
    'diodeType': diodeType,
  };
}
