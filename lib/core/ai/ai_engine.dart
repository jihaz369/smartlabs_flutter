import 'dart:math';
import '../models/component.dart';
import '../models/mosfet.dart';

/// AI Electronics Engineer engine.
/// Provides component recommendations based on design constraints and inventory.
class AIEngine {
  final List<ElectronicComponent> _inventory;

  AIEngine({required List<ElectronicComponent> inventory}) : _inventory = inventory;

  /// Recommend a MOSFET for a given application.
  MosfetRecommendation recommendMosfet({
    required double vIn,
    required double vOut,
    required double current,
    required double frequency,
    double maxTemp = 100,
    String? preferredPackage,
  }) {
    final candidates = _inventory.whereType<Mosfet>().toList();

    if (candidates.isEmpty) {
      return MosfetRecommendation(
        partNumber: 'IRLZ44N',
        reason: 'No inventory match. Suggesting common logic-level MOSFET.',
        gateDriver: 'TC4420',
        gateResistor: 15,
        flybackDiode: 'MBR20100',
        estimatedTemp: 46,
        estimatedEfficiency: 96,
        warnings: ['No MOSFETs found in inventory. Add components for better recommendations.'],
      );
    }

    // Score each candidate
    Mosfet? best;
    double bestScore = double.negativeInfinity;

    for (final m in candidates) {
      double score = 0;

      // Voltage margin (must exceed V_in)
      if (m.vdsMax < vIn * 1.3) continue; // Hard filter
      score += (m.vdsMax - vIn) * 0.1;

      // Current capability
      if (m.idMax < current * 1.5) continue;
      score += (m.idMax - current) * 0.5;

      // RDS(on) at operating current
      final rdsOn = m.rdsOnAtVgs(vIn >= 10 ? 10 : 5);
      final conductionLoss = current * current * rdsOn;
      score -= conductionLoss * 10;

      // Thermal
      final tempRise = conductionLoss * m.rthJunctionAmbient;
      if (tempRise > maxTemp - 25) continue;
      score -= tempRise * 0.5;

      // Package preference
      if (preferredPackage != null && m.package == preferredPackage) score += 50;

      // Gate charge (lower is better for high frequency)
      if (m.totalGateCharge != null) {
        score -= m.totalGateCharge! * frequency * 1e-6;
      }

      if (score > bestScore) {
        bestScore = score;
        best = m;
      }
    }

    if (best == null) {
      return MosfetRecommendation(
        partNumber: 'No suitable MOSFET',
        reason: 'No inventory MOSFET meets the electrical requirements.',
        warnings: ['Consider adding higher-rated MOSFETs to inventory.'],
      );
    }

    final rdsOn = best.rdsOnAtVgs(vIn >= 10 ? 10 : 5);
    final conductionLoss = current * current * rdsOn;
    final switchingLoss = best.totalGateCharge != null
        ? 0.5 * vIn * current * best.totalGateCharge! * frequency
        : 0;
    final totalLoss = conductionLoss + switchingLoss;
    final tempRise = totalLoss * best.rthJunctionAmbient;
    final efficiency = (vOut * current) / (vIn * current + totalLoss) * 100;

    final warnings = <String>[];
    if (best.vdsMax < vIn * 1.5) {
      warnings.add('${best.partNumber} VDS margin is tight. Consider higher voltage rating.');
    }
    if (tempRise > 60) {
      warnings.add('High thermal rise estimated. Ensure adequate heatsinking.');
    }

    return MosfetRecommendation(
      partNumber: best.partNumber,
      reason: 'Best match: low RDS(on) (${(rdsOn * 1000).toStringAsFixed(2)} mΩ), adequate voltage/current margins.',
      gateDriver: vIn < 10 ? 'TC4420' : 'UCC27511',
      gateResistor: (10 + 50 / (best.totalGateCharge ?? 30)).clamp(5, 100).toInt(),
      flybackDiode: current > 5 ? 'MBR20100' : 'SS34',
      estimatedTemp: (25 + tempRise).clamp(25, 150),
      estimatedEfficiency: efficiency.clamp(50, 99.9),
      warnings: warnings,
      selectedMosfet: best,
    );
  }
}

class MosfetRecommendation {
  final String partNumber;
  final String reason;
  final String? gateDriver;
  final int? gateResistor;
  final String? flybackDiode;
  final double? estimatedTemp;
  final double? estimatedEfficiency;
  final List<String> warnings;
  final Mosfet? selectedMosfet;

  MosfetRecommendation({
    required this.partNumber,
    required this.reason,
    this.gateDriver,
    this.gateResistor,
    this.flybackDiode,
    this.estimatedTemp,
    this.estimatedEfficiency,
    this.warnings = const [],
    this.selectedMosfet,
  });
}
