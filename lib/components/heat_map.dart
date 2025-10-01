import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';

class CustomHeatMap extends StatelessWidget {
  final DateTime? startDate;
  final Map<DateTime, int>? datasets;
  const CustomHeatMap({super.key, this.startDate, this.datasets});

  @override
  Widget build(BuildContext context) {
    return HeatMap(
      startDate: startDate,
      endDate: DateTime.now(),
      datasets: datasets,
      colorMode: ColorMode.color,
      defaultColor: Theme.of(context).colorScheme.secondary.withOpacity(0.1),
      textColor: Theme.of(context).colorScheme.inversePrimary,
      showText: true,
      showColorTip: false,
      scrollable: false,
      size: 50,
      colorsets: const {
        1: Colors.lime,
        2: Colors.lightGreenAccent,
        3: Colors.lightGreen,
        4: Colors.green,
        5: Colors.blue,
      },
    );
  }
}
