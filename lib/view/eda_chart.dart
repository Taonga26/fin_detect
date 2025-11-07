import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class EDAChart extends StatelessWidget {
  final Map<String, dynamic> eda;
  const EDAChart({super.key, required this.eda});

  @override
  Widget build(BuildContext context) {
    if (eda['dates'].isEmpty) return const Text("No EDA data available");

    final dates = List<String>.from(eda['dates']);
    final series = Map<String, List<dynamic>>.from(eda['series']);

    return SizedBox(
      height: 300,
      child: LineChart(
        LineChartData(
          lineBarsData: series.entries.map((entry) {
            final points = <FlSpot>[];
            for (int i = 0; i < entry.value.length; i++) {
              final val = entry.value[i];
              if (val != null) points.add(FlSpot(i.toDouble(), val.toDouble()));
            }
            return LineChartBarData(
              spots: points,
              isCurved: true,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(show: false),
            );
          }).toList(),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }
}
