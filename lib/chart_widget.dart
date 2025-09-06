import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ChartWidget extends StatelessWidget {
  final List<dynamic> sparkline;
  final bool isPositive;

  const ChartWidget({required this.sparkline, required this.isPositive});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              gridData: FlGridData(show: false),
              titlesData: FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: List.generate(
                    sparkline.length,
                    (i) => FlSpot(i.toDouble(), sparkline[i].toDouble()),
                  ),
                  isCurved: true,
                  dotData: FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    gradient: LinearGradient(
                      colors: isPositive
                          ? [Colors.green.withOpacity(0.3), Colors.transparent]
                          : [Colors.red.withOpacity(0.3), Colors.transparent],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  color: isPositive ? Colors.green : Colors.red,
                  barWidth: 2.5,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
