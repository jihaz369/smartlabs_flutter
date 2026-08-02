import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../core/graph/graph_engine.dart';

class ChartPanel extends StatelessWidget {
  final String title;
  final String xLabel;
  final String yLabel;
  final List<GraphPoint> points;
  final Color color;
  final bool logScale;
  final bool showGrid;

  const ChartPanel({
    super.key,
    required this.title,
    required this.xLabel,
    required this.yLabel,
    required this.points,
    required this.color,
    this.logScale = false,
    this.showGrid = true,
  });

  @override
  Widget build(BuildContext context) {
    final spots = points.map((p) => FlSpot(p.x, p.y)).toList();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: CyberTypography.headlineMedium),
          const SizedBox(height: 8),
          Text('$yLabel vs $xLabel', style: CyberTypography.bodyMedium),
          const SizedBox(height: 16),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: showGrid, drawVerticalLine: showGrid),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 50)),
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: true, border: Border.all(color: CyberColors.border)),
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    color: color,
                    barWidth: 2,
                    isCurved: true,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(show: true, color: color.withOpacity(0.1)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
