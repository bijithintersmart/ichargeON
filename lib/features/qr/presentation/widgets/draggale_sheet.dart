import 'package:flutter/material.dart';
import 'package:ichargeon/core/theme/app_colors.dart';

class DraggableSheet extends StatelessWidget {
  final String title;
  final Widget child;
  final bool hideDragHandler;
  final bool hideTitle;
  DraggableSheet({
    super.key,
    this.title = 'Scan any QR code',
    this.child = const SizedBox.shrink(),
    this.hideDragHandler = false,
    this.hideTitle = false,
  });
  final _controller = DraggableScrollableController();
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: _controller,
      shouldCloseOnMinExtent: true,
      snap: true,
      snapAnimationDuration: Duration(milliseconds: 200),
      initialChildSize: 0.1,
      minChildSize: 0.1,
      maxChildSize: 0.4,
      expand: false,
      builder: (BuildContext context, ScrollController scrollController) {
        return SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          controller: scrollController,
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.greyShade,
                  borderRadius: BorderRadius.circular(10),
                ),
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: const SizedBox(
                  width: 40,
                  height: 5,
                ),
              ),
              if (!hideTitle) ...[
                const SizedBox(height: 6),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Divider(
                  color: AppColors.cardBorder.withValues(alpha: .8),
                  thickness: 2,
                )
              ],
              child
            ],
          ),
        );
      },
    );
  }
}
