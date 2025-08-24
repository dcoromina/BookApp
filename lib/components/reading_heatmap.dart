import 'package:flutter/material.dart';

class ReadingHeatmap extends StatelessWidget {
  const ReadingHeatmap({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Reading Activity',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Last 365 days',
                style: TextStyle(
                  fontSize: 14,
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildReadingHeatmap(context),
          const SizedBox(height: 12),
          _buildHeatmapLegend(context),
        ],
      ),
    );
  }

  Widget _buildReadingHeatmap(BuildContext context) {
    // Generate sample reading data for the last 365 days
    final readingData = _generateSampleReadingData();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Weekday labels
          Row(
            children: [
              const SizedBox(width: 20), // Space for alignment
              ...['Mon', 'Wed', 'Fri'].map((day) => Expanded(
                    child: Text(
                      day,
                      style: TextStyle(
                        fontSize: 12,
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.6),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )),
            ],
          ),
          const SizedBox(height: 8),
          // Heatmap grid
          ...List.generate(
              53,
              (weekIndex) => Row(
                    children: [
                      // Month labels (only show for first week of each month)
                      SizedBox(
                        width: 20,
                        child: weekIndex % 4 == 0
                            ? Text(
                                _getMonthLabel(weekIndex),
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.6),
                                ),
                              )
                            : null,
                      ),
                      // Days of the week
                      ...List.generate(7, (dayIndex) {
                        final dataIndex = weekIndex * 7 + dayIndex;
                        // Ensure we don't exceed the array bounds
                        if (dataIndex >= readingData.length) {
                          return Expanded(
                            child: Container(
                              margin: const EdgeInsets.all(1),
                              height: 12,
                              decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          );
                        }
                        final dayData = readingData[dataIndex];
                        return Expanded(
                          child: Container(
                            margin: const EdgeInsets.all(1),
                            height: 12,
                            decoration: BoxDecoration(
                              color: _getHeatmapColor(dayData),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        );
                      }),
                    ],
                  )),
        ],
      ),
    );
  }

  Widget _buildHeatmapLegend(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Less',
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
        const SizedBox(width: 8),
        ...List.generate(
            5,
            (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getHeatmapColor(index),
                    borderRadius: BorderRadius.circular(2),
                  ),
                )),
        const SizedBox(width: 8),
        Text(
          'More',
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  List<int> _generateSampleReadingData() {
    final List<int> data = [];
    final random = DateTime.now().millisecondsSinceEpoch;

    for (int i = 0; i < 365; i++) {
      // Generate realistic reading patterns
      final day = DateTime.now().subtract(Duration(days: 365 - i));

      // More reading on weekends
      final isWeekend =
          day.weekday == DateTime.saturday || day.weekday == DateTime.sunday;

      // Seasonal variations (more reading in winter, less in summer)
      final month = day.month;
      final seasonalFactor = month >= 12 || month <= 2
          ? 1.5
          : month >= 6 && month <= 8
              ? 0.7
              : 1.0;

      // Random base reading activity
      final baseActivity = (random + i) % 100;

      // Calculate reading intensity (0-4)
      int intensity = 0;
      if (baseActivity < 30) {
        intensity = 0; // No reading
      } else if (baseActivity < 50) {
        intensity = 1; // Light reading
      } else if (baseActivity < 70) {
        intensity = 2; // Moderate reading
      } else if (baseActivity < 85) {
        intensity = 3; // Heavy reading
      } else {
        intensity = 4; // Very heavy reading
      }

      // Apply modifiers
      if (isWeekend) intensity = (intensity * 1.2).round();
      intensity = (intensity * seasonalFactor).round();

      // Clamp to 0-4 range
      intensity = intensity.clamp(0, 4);

      data.add(intensity);
    }

    return data;
  }

  Color _getHeatmapColor(int intensity) {
    switch (intensity) {
      case 0:
        return Colors.grey.withOpacity(0.1);
      case 1:
        return const Color(0xFF9BE9A8);
      case 2:
        return const Color(0xFF40C463);
      case 3:
        return const Color(0xFF30A14E);
      case 4:
        return const Color(0xFF216E39);
      default:
        return Colors.grey.withOpacity(0.1);
    }
  }

  String _getMonthLabel(int weekIndex) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final monthIndex =
        (weekIndex / 4.33).floor(); // Approximate weeks per month
    return monthIndex < months.length ? months[monthIndex] : '';
  }
}
