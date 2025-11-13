import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CircleIcon extends StatelessWidget {
  const CircleIcon({super.key, required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Make circle size responsive based on available space
        final availableSize = constraints.biggest.shortestSide;
        final circleSize = (availableSize * 0.7).clamp(60.0, 100.0);
        final iconSize = (circleSize * 0.35).clamp(24.0, 36.0);

        return Container(
          width: circleSize,
          height: circleSize,
          decoration: BoxDecoration(
            color: cs.primaryContainer.withOpacity(0.6),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: iconSize,
            color: cs.primary.withOpacity(0.25),
          ),
        );
      },
    );
  }
}
