import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/features/home/data/models/home/home_model.dart';

class OngoingBottomBar extends StatefulWidget {
  final OnGoingRental rental;
  final VoidCallback onTap;

  const OngoingBottomBar({
    super.key,
    required this.rental,
    required this.onTap,
  });

  @override
  State<OngoingBottomBar> createState() => _OngoingBottomBarState();
}

class _OngoingBottomBarState extends State<OngoingBottomBar> {
  late final Timer _ticker = Timer.periodic(
    const Duration(seconds: 1),
    (_) => mounted ? setState(() {}) : null,
  );

  @override
  void initState() {
    super.initState();
    _ticker;
  }

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final used =
        now.difference(widget.rental.startTime).inMinutes.clamp(0, 1 << 30);
    final allowed = widget.rental.allowedHours * 60;
    final left = allowed - used;
    final hasLimit = allowed > 0;
    final overdue = hasLimit && left <= 0;
    final progress = hasLimit ? (used / allowed).clamp(0.0, 1.0) : 1.0;

    final color = AppColors.white;
    // final color = overdue
    //     ? Colors.redAccent
    //     : progress >= 0.75
    //         ? Colors.orangeAccent
    //         : AppColors.secondary;

    // final title = overdue ? 'RENTAL OVERDUE' : 'POWERBANK IN USE';
    final title = "RENT IN PROGRESS";
    final detail = !hasLimit
        ? '${_fmt(used)} used'
        : overdue
            ? '${_fmt(-left)} over time'
            : '${_fmt(left)} left';

    return Semantics(
      button: true,
      label: '$title, $detail. Tap to open rental.',
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary,
              blurRadius: 16,
              offset: Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                  child: Row(
                    children: [
                      OngoingPulse(
                        color: color,
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.16),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            overdue
                                ? Icons.battery_alert_rounded
                                : Icons.battery_charging_full_rounded,
                            color: color,
                            size: 26,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppStringsConstants.fontFamily,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              detail,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                fontFamily: AppStringsConstants.fontFamily,
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.chevron_right_rounded,
                          size: 20, color: Colors.white),
                    ],
                  ),
                ),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 3,
                  backgroundColor: AppColors.darkShade,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _fmt(int m) => m >= 60 ? '${m ~/ 60}h ${m % 60}m' : '${m}m';
}

/// Soft radar-style pulse: a ring expands and fades behind [child].
class OngoingPulse extends StatefulWidget {
  final Color color;
  final Widget child;
  final double maxScale;
  final double strokeWidth;
  final double alpha;
  const OngoingPulse({
    super.key,
    required this.color,
    required this.child,
    this.maxScale = 0.5,
    this.strokeWidth = 1.5,
    this.alpha = 0.55,
  });

  @override
  State<OngoingPulse> createState() => _OngoingPulseState();
}

class _OngoingPulseState extends State<OngoingPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final t = Curves.easeOut.transform(_c.value);
        return Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
                child: Transform.scale(
              scale: 1 + widget.maxScale * t,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color:
                        widget.color.withValues(alpha: widget.alpha * (1 - t)),
                    width: widget.strokeWidth,
                  ),
                ),
                child: const SizedBox.expand(),
              ),
            )),
            child!,
          ],
        );
      },
    );
  }
}
