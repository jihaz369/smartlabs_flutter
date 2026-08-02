/// Base class for all electronic components.
abstract class ElectronicComponent {
  final String id;
  final String partNumber;
  final String manufacturer;
  final String description;
  final String package;
  final String category;
  final int quantity;
  final String? storageLocation;
  final String? supplier;
  final DateTime? purchaseDate;
  final double? cost;
  final String? datasheetPath;
  final String? photoPath;
  final String? notes;

  ElectronicComponent({
    required this.id,
    required this.partNumber,
    required this.manufacturer,
    required this.description,
    required this.package,
    required this.category,
    this.quantity = 0,
    this.storageLocation,
    this.supplier,
    this.purchaseDate,
    this.cost,
    this.datasheetPath,
    this.photoPath,
    this.notes,
  });

  Map<String, dynamic> toMap();
}
