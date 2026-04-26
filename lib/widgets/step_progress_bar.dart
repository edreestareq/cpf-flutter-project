import 'package:flutter/material.dart';
import 'package:flutter_application_5/core/theme/trip_mate_theme.dart';

class StepProgressBar extends StatelessWidget {
  final int current;
  final int total;

  const StepProgressBar({
    super.key,
    required this.current,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(total, (i) {
        final filled = i < current;
        final active = i == current - 1;
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            height: 4,
            decoration: BoxDecoration(
              color: filled
                  ? TripMateTheme.primary
                  : (active
                        ? TripMateTheme.primary.withOpacity(0.4)
                        : const Color(0xFFE0E0E0)),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}
