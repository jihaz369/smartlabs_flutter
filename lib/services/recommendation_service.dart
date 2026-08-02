import '../database/inventory_db.dart';
import '../core/ai/ai_engine.dart';
import '../models/mosfet.dart';

/// Service wrapping the AI engine with inventory integration.
class RecommendationService {
  final InventoryDatabase _inventoryDb;
  AIEngine? _aiEngine;

  RecommendationService(this._inventoryDb);

  Future<void> refreshInventory() async {
    final components = await _inventoryDb.getAllComponents();
    _aiEngine = AIEngine(inventory: components);
  }

  Future<MosfetRecommendation> recommendMosfet({
    required double vIn,
    required double vOut,
    required double current,
    required double frequency,
    double maxTemp = 100,
    String? preferredPackage,
  }) async {
    if (_aiEngine == null) await refreshInventory();
    return _aiEngine!.recommendMosfet(
      vIn: vIn,
      vOut: vOut,
      current: current,
      frequency: frequency,
      maxTemp: maxTemp,
      preferredPackage: preferredPackage,
    );
  }
}
