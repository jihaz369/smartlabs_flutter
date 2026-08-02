import 'component.dart';

/// MOSFET component model.
class Mosfet extends ElectronicComponent {
  final double vdsMax; // V
  final double idMax; // A
  final double? idPulseMax; // A
  final double? rdsOn10V; // Ω
  final double? rdsOn4_5V; // Ω
  final double? rdsOn2_5V; // Ω
  final double? totalGateCharge; // nC
  final double? gateSourceCharge; // nC
  final double? gateDrainCharge; // nC
  final double? inputCapacitance; // pF
  final double? outputCapacitance; // pF
  final double? reverseTransferCapacitance; // pF
  final double? riseTime; // ns
  final double? fallTime; // ns
  final double? turnOnDelay; // ns
  final double? turnOffDelay; // ns
  final double rthJunctionCase; // °C/W
  final double? rthJunctionAmbient; // °C/W
  final double? pdMax; // W
  final String? channelType; // N or P

  Mosfet({
    required super.id,
    required super.partNumber,
    required super.manufacturer,
    required super.description,
    required super.package,
    super.category = 'MOSFET',
    super.quantity,
    super.storageLocation,
    super.supplier,
    super.purchaseDate,
    super.cost,
    super.datasheetPath,
    super.photoPath,
    super.notes,
    required this.vdsMax,
    required this.idMax,
    this.idPulseMax,
    this.rdsOn10V,
    this.rdsOn4_5V,
    this.rdsOn2_5V,
    this.totalGateCharge,
    this.gateSourceCharge,
    this.gateDrainCharge,
    this.inputCapacitance,
    this.outputCapacitance,
    this.reverseTransferCapacitance,
    this.riseTime,
    this.fallTime,
    this.turnOnDelay,
    this.turnOffDelay,
    required this.rthJunctionCase,
    this.rthJunctionAmbient,
    this.pdMax,
    this.channelType = 'N',
  });

  /// Get RDS(on) at specified VGS.
  double rdsOnAtVgs(double vgs) {
    if (vgs >= 10 && rdsOn10V != null) return rdsOn10V!;
    if (vgs >= 4.5 && rdsOn4_5V != null) return rdsOn4_5V!;
    if (vgs >= 2.5 && rdsOn2_5V != null) return rdsOn2_5V!;
    return rdsOn10V ?? rdsOn4_5V ?? rdsOn2_5V ?? 0.1;
  }

  bool get isLogicLevel => rdsOn4_5V != null || rdsOn2_5V != null;

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'partNumber': partNumber,
    'manufacturer': manufacturer,
    'description': description,
    'package': package,
    'category': category,
    'quantity': quantity,
    'vdsMax': vdsMax,
    'idMax': idMax,
    'rdsOn10V': rdsOn10V,
    'rdsOn4_5V': rdsOn4_5V,
    'totalGateCharge': totalGateCharge,
    'rthJunctionCase': rthJunctionCase,
    'channelType': channelType,
  };
}
