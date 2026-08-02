import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../core/theme/landing_colors.dart';

class StatCounter extends StatefulWidget {
  const StatCounter({
    super.key,
    required this.value,
    required this.label,
    this.prefix = '',
    this.suffix = '',
    this.isDouble = false,
  });

  final num value;
  final String label;
  final String prefix;
  final String suffix;
  final bool isDouble;

  @override
  State<StatCounter> createState() => _StatCounterState();
}

class _StatCounterState extends State<StatCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _start() {
    if (!_started) {
      _started = true;
      _controller.forward();
    }
  }

  String _format(double v) {
    if (widget.isDouble) {
      return v.toStringAsFixed(1);
    }
    final int i = v.toInt();
    if (i >= 1000000) return '${(i / 1000000).toStringAsFixed(1)}M';
    if (i >= 1000) return '${(i / 1000).toStringAsFixed(0)}K';
    return i.toString();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('stat-${widget.label}'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.3) _start();
      },
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (_, __) {
              final current = widget.value.toDouble() * _animation.value;
              return Text(
                '${widget.prefix}${_format(current)}${widget.suffix}',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w800,
                  color: LandingColors.textPrimary,
                  letterSpacing: -1,
                ),
              );
            },
          ),
          const SizedBox(height: 6),
          Text(
            widget.label,
            style: const TextStyle(
              fontSize: 14,
              color: LandingColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
