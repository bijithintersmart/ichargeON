import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

class PowerHoursDialog extends StatefulWidget {
  final Function(int) onHoursSelected;
  final int initialHours;
  final double basePrice;
  final List<int> hourOptions;

  const PowerHoursDialog({
    super.key,
    required this.onHoursSelected,
    this.initialHours = 1,
    required this.basePrice,
    this.hourOptions = const [1, 2, 3, 4, 5, 6, 8, 10, 12],
  });

  static Future<int?> show(
    BuildContext context, {
    int initialHours = 1,
    required double basePrice,
    List<int> hourOptions = const [1, 2, 3, 4, 5, 6, 8, 10, 12],
  }) async {
    return showDialog<int>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: .7),
      builder: (BuildContext context) {
        return PowerHoursDialog(
          basePrice: basePrice,
          initialHours: initialHours,
          hourOptions: hourOptions,
          onHoursSelected: (hours) {
            Navigator.of(context).pop(hours);
          },
        );
      },
    );
  }

  @override
  State<PowerHoursDialog> createState() => _PowerHoursDialogState();
}

class _PowerHoursDialogState extends State<PowerHoursDialog>
    with SingleTickerProviderStateMixin {
  late int selectedHours;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    selectedHours = widget.initialHours;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double calculateRentalPrice(int hours) {
    return widget.basePrice * hours;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 5,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 24,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            NormalText(
              text: "Power Hours",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            NormalText(
              text: "How many hours do you need to rent the power bank?",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 15),
            _buildPriceSection(context),
            const SizedBox(height: 15),
            Center(child: _buildCircularHourSelector()),
            const SizedBox(height: 30),
            _buildActionButtons()
          ],
        ),
      ).animate().scaleXY(
            duration: 400.ms,
            curve: Curves.easeOutBack,
            begin: 0.8,
            end: 1.0,
          ),
    );
  }

  Widget _buildCircularHourSelector() {
    return SizedBox(
      height: 200,
      width: 200,
      child: LayoutBuilder(builder: (context, constraints) {
        final centerX = constraints.maxWidth / 2;
        final centerY = constraints.maxHeight / 2;
        final radius = constraints.maxWidth * 0.4;
        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: constraints.maxWidth,
              height: constraints.maxHeight,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context)
                    .colorScheme
                    .surfaceContainerHighest
                    .withValues(alpha: 0.3),
                border: Border.all(
                  color: Theme.of(context)
                      .colorScheme
                      .primary
                      .withValues(alpha: 0.2),
                  width: 2,
                ),
              ),
            ),
            Container(
              width: constraints.maxWidth * 0.9,
              height: constraints.maxHeight * 0.9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Theme.of(context)
                        .colorScheme
                        .primaryContainer
                        .withValues(alpha: 0.1),
                    Theme.of(context)
                        .colorScheme
                        .primaryContainer
                        .withValues(alpha: 0.05),
                  ],
                  stops: const [0.7, 1.0],
                ),
              ),
            ),
            ...List.generate(widget.hourOptions.length, (index) {
              final hour = widget.hourOptions[index];
              final angle = 2 * pi * index / widget.hourOptions.length - pi / 2;
              final isSelected = hour == selectedHours;
              final x = centerX + radius * cos(angle);
              final y = centerY + radius * sin(angle);
              final chipWidth = 50.0;
              final chipHeight = 32.0;
              return Positioned(
                left: x - chipWidth / 2,
                top: y - chipHeight / 2,
                width: chipWidth,
                height: chipHeight,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedHours = hour;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withValues(alpha: 0.4),
                                blurRadius: 8,
                                spreadRadius: 0,
                              )
                            ]
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        "$hour hr",
                        style: TextStyle(
                          color: isSelected
                              ? Theme.of(context).colorScheme.onPrimary
                              : Theme.of(context).colorScheme.onSurfaceVariant,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.primaryContainer,
                boxShadow: [
                  BoxShadow(
                    color:
                        Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.2),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Center(
                child: NormalText(
                  text: "$selectedHours",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildPriceSection(BuildContext context) {
    final rentalPrice = calculateRentalPrice(selectedHours);

    return LayoutBuilder(
      builder: (context, constraints) {
        const cardWidth = 160.0;
        const dividerSpace = 24.0;
        final isHorizontal =
            (cardWidth * 2 + dividerSpace) <= constraints.maxWidth;
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context)
                .colorScheme
                .surfaceContainerHighest
                .withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color:
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
              width: 1.5,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: isHorizontal
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: _buildPriceCard(
                        context,
                        icon: Icons.monetization_on_outlined,
                        label: 'Current Price',
                        price: widget.basePrice,
                        iconColor: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    Container(
                      height: 40,
                      width: 1,
                      color: Theme.of(context)
                          .colorScheme
                          .outline
                          .withValues(alpha: 0.3),
                      margin: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    Expanded(
                      child: _buildPriceCard(
                        context,
                        icon: Icons.receipt_long_outlined,
                        label: 'Total Price',
                        price: rentalPrice,
                        iconColor: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                )
              : Column(
                  children: [
                    _buildPriceCard(
                      context,
                      icon: Icons.monetization_on_outlined,
                      label: 'Current Price',
                      price: widget.basePrice,
                      iconColor: Theme.of(context).colorScheme.secondary,
                    ),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: Theme.of(context)
                          .colorScheme
                          .outline
                          .withValues(alpha: 0.3),
                      margin: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    _buildPriceCard(
                      context,
                      icon: Icons.receipt_long_outlined,
                      label: 'Total Price',
                      price: rentalPrice,
                      iconColor: Theme.of(context).colorScheme.primary,
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _buildPriceCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required double price,
    required Color iconColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: iconColor.withValues(alpha: 0.1),
            boxShadow: [
              BoxShadow(
                color: iconColor.withValues(alpha: 0.2),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Text(
              "${AppStringsConstants.rupees}${price.toStringAsFixed(2)}",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const NormalText(
            text: 'Cancel',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Colors.white,
              fontFamily: AppStringsConstants.fontFamily,
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton.icon(
          onPressed: () {
            widget.onHoursSelected(selectedHours);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).colorScheme.onPrimary,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          label: NormalText(
            text: 'Confirm',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Colors.white,
              fontFamily: AppStringsConstants.fontFamily,
            ),
          ),
        )
      ],
    );
  }
}

/*
Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildPriceCard(
                  context,
                  icon: Icons.price_check_rounded,
                  label: 'Current Price',
                  price: widget.basePrice,
                  iconColor: Theme.of(context).colorScheme.secondary,
                ),
                Container(
                  height: 20,
                  width: 4,
                  color: Theme.of(context).colorScheme.outline.withValues(alpha:0.3),
            ),
                _buildPriceCard(
                  context,
                  icon: Icons.calculate_rounded,
                  label: 'Total Price',
                  price: calculateRentalPrice(selectedHours),
                  iconColor: Theme.of(context).colorScheme.primary,
            ),
              ],
            ),
Widget _buildPriceCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required double price,
    required Color iconColor,
  }) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha:0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              Text(
                "${AppStringsConstants.rupees}${price.toStringAsFixed(2)}",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
*/