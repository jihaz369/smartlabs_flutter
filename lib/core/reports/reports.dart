import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter/services.dart';
import '../theme/colors.dart';

/// PDF report generator for engineering calculations.
class ReportGenerator {
  static Future<Uint8List> generateCalculationReport({
    required String title,
    required String module,
    required Map<String, String> inputs,
    required Map<String, String> results,
    List<String> warnings = const [],
    List<String> recommendations = const [],
    String? projectUrl,
    String? notes,
  }) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.jetBrainsMonoRegular();
    final fontBold = await PdfGoogleFonts.jetBrainsMonoBold();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          _buildHeader(title, module, fontBold),
          pw.SizedBox(height: 20),
          _buildSection('Input Parameters', inputs, font, fontBold),
          pw.SizedBox(height: 16),
          _buildSection('Results', results, font, fontBold),
          if (warnings.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            _buildWarningBox(warnings, font, fontBold),
          ],
          if (recommendations.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            _buildRecommendationBox(recommendations, font, fontBold),
          ],
          if (notes != null) ...[
            pw.SizedBox(height: 16),
            _buildNotes(notes, font),
          ],
          pw.SizedBox(height: 24),
          if (projectUrl != null) _buildQrFooter(projectUrl, font),
          _buildFooter(font),
        ],
      ),
    );

    return pdf.save();
  }

  static pw.Widget _buildHeader(String title, String module, pw.Font fontBold) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(16),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('12121A'),
        borderRadius: pw.BorderRadius.circular(8),
        border: pw.Border.all(color: PdfColor.fromHex('00F0FF'), width: 1.5),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'SMARTLAB AI ULTIMATE',
            style: pw.TextStyle(
              font: fontBold,
              fontSize: 10,
              color: PdfColor.fromHex('00F0FF'),
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
            title,
            style: pw.TextStyle(font: fontBold, fontSize: 22, color: PdfColors.white),
          ),
          pw.Text(
            'Module: $module',
            style: pw.TextStyle(font: fontBold, fontSize: 12, color: PdfColors.grey300),
          ),
          pw.Text(
            'Generated: ${DateTime.now().toIso8601String()}',
            style: pw.TextStyle(font: fontBold, fontSize: 10, color: PdfColors.grey400),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildSection(
    String title,
    Map<String, String> data,
    pw.Font font,
    pw.Font fontBold,
  ) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('1A1A28'),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            title,
            style: pw.TextStyle(font: fontBold, fontSize: 14, color: PdfColor.fromHex('00F0FF')),
          ),
          pw.SizedBox(height: 8),
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey800, width: 0.5),
            children: data.entries.map((e) => pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(6),
                  child: pw.Text(e.key, style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.grey300)),
                ),
                pw.Padding(
                  padding: const pw.EdgeInsets.all(6),
                  child: pw.Text(e.value, style: pw.TextStyle(font: fontBold, fontSize: 10, color: PdfColors.white)),
                ),
              ],
            )).toList(),
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildWarningBox(List<String> warnings, pw.Font font, pw.Font fontBold) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('331122'),
        borderRadius: pw.BorderRadius.circular(8),
        border: pw.Border.all(color: PdfColor.fromHex('FF3366'), width: 1),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('⚠ WARNINGS', style: pw.TextStyle(font: fontBold, fontSize: 12, color: PdfColor.fromHex('FF3366'))),
          pw.SizedBox(height: 4),
          ...warnings.map((w) => pw.Text('• $w', style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.white))),
        ],
      ),
    );
  }

  static pw.Widget _buildRecommendationBox(List<String> recs, pw.Font font, pw.Font fontBold) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('113322'),
        borderRadius: pw.BorderRadius.circular(8),
        border: pw.Border.all(color: PdfColor.fromHex('00FF88'), width: 1),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('💡 RECOMMENDATIONS', style: pw.TextStyle(font: fontBold, fontSize: 12, color: PdfColor.fromHex('00FF88'))),
          pw.SizedBox(height: 4),
          ...recs.map((r) => pw.Text('• $r', style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.white))),
        ],
      ),
    );
  }

  static pw.Widget _buildNotes(String notes, pw.Font font) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('1A1A28'),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text('Notes', style: pw.TextStyle(font: font, fontSize: 12, color: PdfColors.grey300)),
          pw.SizedBox(height: 4),
          pw.Text(notes, style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.white)),
        ],
      ),
    );
  }

  static pw.Widget _buildQrFooter(String url, pw.Font font) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text('Project QR Code', style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.grey400)),
        pw.BarcodeWidget(
          barcode: pw.Barcode.qrCode(),
          data: url,
          width: 60,
          height: 60,
          color: PdfColors.white,
        ),
      ],
    );
  }

  static pw.Widget _buildFooter(pw.Font font) {
    return pw.Container(
      alignment: pw.Alignment.center,
      padding: const pw.EdgeInsets.only(top: 16),
      child: pw.Text(
        'SmartLab AI Ultimate v11.0 — MIT License',
        style: pw.TextStyle(font: font, fontSize: 8, color: PdfColors.grey500),
      ),
    );
  }
}

class PdfGoogleFonts {
  static Future<pw.Font> jetBrainsMonoRegular() async {
    final font = await rootBundle.load('assets/fonts/JetBrainsMono-Regular.ttf');
    return pw.Font.ttf(font);
  }

  static Future<pw.Font> jetBrainsMonoBold() async {
    final font = await rootBundle.load('assets/fonts/JetBrainsMono-Bold.ttf');
    return pw.Font.ttf(font);
  }
}
