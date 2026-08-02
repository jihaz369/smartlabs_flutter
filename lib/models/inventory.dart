import 'component.dart';

/// Inventory aggregate model.
class Inventory {
  final List<ElectronicComponent> components;
  final DateTime lastUpdated;

  Inventory({
    required this.components,
    required this.lastUpdated,
  });

  int get totalComponents => components.length;
  int get totalQuantity => components.fold(0, (sum, c) => sum + c.quantity);
  int get lowStockCount => components.where((c) => c.quantity < 5).length;

  List<ElectronicComponent> getByCategory(String category) =>
      components.where((c) => c.category == category).toList();

  List<ElectronicComponent> search(String query) =>
      components.where((c) =>
        c.partNumber.toLowerCase().contains(query.toLowerCase()) ||
        c.description.toLowerCase().contains(query.toLowerCase()) ||
        c.manufacturer.toLowerCase().contains(query.toLowerCase()),
      ).toList();
}
