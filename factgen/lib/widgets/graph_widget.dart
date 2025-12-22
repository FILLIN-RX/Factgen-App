import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class StaticBarChartSmall extends StatelessWidget {
  const StaticBarChartSmall({super.key});

  static const double barWidth = 6;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AspectRatio(
      aspectRatio: 1.6,
      child: BarChart(
        swapAnimationDuration: Duration.zero,
        BarChartData(
          maxY: 20,
           barTouchData: BarTouchData(
        enabled: true,
        touchTooltipData: BarTouchTooltipData(

          tooltipBorderRadius: BorderRadius.circular(12),
          tooltipPadding: const EdgeInsets.all(8),
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            final label = rodIndex == 0 ? 'Income' : 'Expense';

            return BarTooltipItem(
              '$label\n${rod.toY.toStringAsFixed(1)}K',
              const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            );
          },
        ),
      ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),

          titlesData: FlTitlesData(
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),

            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 10,
                reservedSize: 28,
                getTitlesWidget: _leftTitles,
              ),
            ),

            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 22,
                getTitlesWidget: _bottomTitles,
              ),
            ),
          ),

          barGroups: _buildBarGroups(colorScheme),
        ),
      ),
    );
  }

  // --- TITRES GAUCHE ---
  Widget _leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(fontSize: 10, color: Color(0xff7589a2));

    switch (value.toInt()) {
      case 0:
        return SideTitleWidget(meta: meta, child: Text('1K', style: style));
      case 10:
        return SideTitleWidget(meta: meta, child: Text('5K', style: style));
      case 20:
        return SideTitleWidget(meta: meta, child: Text('10K', style: style));
      default:
        return const SizedBox.shrink();
    }
  }

  // --- TITRES BAS ---
  Widget _bottomTitles(double value, TitleMeta meta) {
    const labels = ['Mn', 'Te', 'Wd', 'Th', 'Fr', 'St', 'Su'];

    if (value < 0 || value >= labels.length) {
      return const SizedBox.shrink();
    }

    return SideTitleWidget(
      meta: meta,
      child: Text(
        labels[value.toInt()],
        style: const TextStyle(fontSize: 10, color: Color(0xff7589a2)),
      ),
    );
  }

  // --- BAR GROUPS ---
  List<BarChartGroupData> _buildBarGroups(ColorScheme scheme) {
    return [
      _makeGroup(0, 5, 12, scheme),
      _makeGroup(1, 16, 12, scheme),
      _makeGroup(2, 18, 5, scheme),
      _makeGroup(3, 20, 16, scheme),
      _makeGroup(4, 17, 6, scheme),
      _makeGroup(5, 19, 2, scheme),
      _makeGroup(6, 10, 2, scheme),
    ];
  }

  BarChartGroupData _makeGroup(
    int x,
    double y1,
    double y2,
    ColorScheme scheme,
  ) {
    return BarChartGroupData(
      x: x,
      barsSpace: 4,
      barRods: [
        BarChartRodData(
          toY: y1,
          color: scheme.primary,
          width: barWidth,
          borderRadius: BorderRadius.circular(2),
        ),
        BarChartRodData(
          toY: y2,
          color: scheme.secondary,
          width: barWidth,
          borderRadius: BorderRadius.circular(2),
        ),
      ],
    );
  }
}
