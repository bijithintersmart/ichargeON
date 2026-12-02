import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/complaint/domain/entities/enum.dart';

class IssueTypeSelector extends StatelessWidget {
  final IssueType? selectedIssueType;
  final Function(IssueType?) onSelectIssueType;

  const IssueTypeSelector({
    required this.selectedIssueType,
    required this.onSelectIssueType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NormalText(
          text: 'Select Issue Type',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.white70,
              ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: getIssueType().map((issueType) {
            return ChoiceChip(
              checkmarkColor: Colors.white,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(issueType.icon, size: 18, color: Colors.white),
                  const SizedBox(width: 8),
                  NormalText(
                    text: issueType.name,
                    style: TextStyle(
                      color: selectedIssueType == issueType
                          ? Colors.white
                          : Colors.white70,
                    ),
                  ),
                ],
              ),
              selected: selectedIssueType == issueType,
              onSelected: (bool selected) {
                onSelectIssueType(selected ? issueType : null);
              },
              selectedColor: AppColors.secondary.withValues(alpha: 0.6),
              backgroundColor: Colors.grey[800],
              labelStyle: TextStyle(
                color: selectedIssueType == issueType
                    ? Colors.white
                    : Colors.white70,
              ),
            ).animate().fadeIn(duration: 300.ms);
          }).toList(),
        ),
      ],
    );
  }
}
