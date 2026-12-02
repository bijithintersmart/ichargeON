import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:mesh_gradient/mesh_gradient.dart';

class AnimatedGradeientWidget extends StatefulWidget {
  final BorderRadiusGeometry? borderRadius;
  final double? width;
  final double? height;
  final double? blur;
  final double? speed;
  final String? text;
  final TextStyle? textStyle;
  final int seed;
  final List<Color>? colors;

  const AnimatedGradeientWidget({
    super.key,
    this.borderRadius,
    this.width,
    this.height,
    this.blur,
    this.speed,
    this.text,
    this.textStyle,
    this.seed = 0,
    this.colors,
  });

  @override
  State<AnimatedGradeientWidget> createState() =>
      _AnimatedGradeientWidgetState();
}
class _AnimatedGradeientWidgetState extends State<AnimatedGradeientWidget> {
  late final double frequency;
  late final double amplitude;

  @override
  void initState() {
    super.initState();
    final random = Random(widget.seed);
    frequency = random.nextDouble() * 1.5;
    amplitude = random.nextDouble() * 10;
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: ClipRRect(
        clipBehavior: Clip.hardEdge,
        borderRadius: widget.borderRadius ??
            const BorderRadius.only(
              topRight: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
        child: Stack(
          children: [
            SizedBox(
              width: widget.width ?? 200,
              height: widget.height ?? 50,
              child: AnimatedMeshGradient(
                colors: widget.colors ??
                    const [
                      Color(0xff242424),
                      Color(0xff6ABE55),
                      Color(0xff6ABE55),
                      Color(0xff315827),
                    ],
                options: AnimatedMeshGradientOptions(
                  speed: widget.speed ?? 1,
                  frequency: frequency,
                  amplitude: amplitude,
                ),
              ),
            ),
            BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: widget.blur ?? 5,
                sigmaY: widget.blur ?? 5,
              ),
              child: Container(
                width: widget.width ?? 200,
                height: widget.height ?? 50,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
            Container(
              width: widget.width ?? 200,
              height: widget.height ?? 50,
              color: Colors.black.withValues(alpha: .3),
            ),
            Positioned.fill(
              child: Center(
                child: NormalText(
                  text: widget.text ?? "Mark Dispute",
                  maxLine: 1,
                  style: widget.textStyle ??
                      const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontFamily: AppStringsConstants.fontFamily,
                        fontWeight: FontWeight.bold,
                        height: 1.53,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
