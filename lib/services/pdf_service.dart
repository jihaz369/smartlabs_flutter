import 'dart:typed_data';
import 'package:flutter/services.dart';
import '../core/reports/reports.dart';
import 'package:printing/printing.dart';

/// Service for generating and sharing PDF reports.
class PdfService {
  Future<void> generateAndShare({
    required String title,
    required String module,
    required Map<String, String> inputs,
    required Map<String, String> results,
    List<String> warnings = const [],
    List<String> recommendations = const [],
    String? projectUrl,
    String? notes,
  }) async {
    final pdfData = await ReportGenerator.generateCalculationReport(
      title: title,
      module: module,
      inputs: inputs,
      results: results,
      warnings: warnings,
      recommendations: recommendations,
      projectUrl: projectUrl,
      notes: notes,
    );

    await Printing.sharePdf(bytes: pdfData, filename: '${title.replaceAll(' ', '_')}_report.pdf');
  }

  Future<void> printReport({
    required String title,
    required String module,
    required Map<String, String> inputs,
    required Map<String, String> results,
    List<String> warnings = const [],
    List<String> recommendations = const [],
    String? projectUrl,
    String? notes,
  }) async {
    final pdfData = await ReportGenerator.generateCalculationReport(
      title: title,
      module: module,
      inputs: inputs,
      results: results,
      warnings: warnings,
      recommendations: recommendations,
      projectUrl: projectUrl,
      notes: notes,
    );

    await Printing.layoutPdf(onLayout: (_) => pdfData);
  }
}
