import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

class AttachmentsSection extends StatelessWidget {
  final PlatformFile? attachment;
  final VoidCallback? onDelete;
  final Function onPickFiles;

  const AttachmentsSection({
    this.attachment,
    this.onDelete,
    required this.onPickFiles,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[800]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                NormalText(
                  text: 'Attachments',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.white70,
                      ),
                ),
                TextButton.icon(
                  onPressed: () => onPickFiles(),
                  icon: Icon(Icons.attach_file, color: AppColors.secondary),
                  label: NormalText(
                    text: 'Add Attachments',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
          if (attachment != null)
            Builder(
              builder: (context) {
                final file = attachment;
                return ListTile(
                  leading:
                      const Icon(Icons.file_present, color: Colors.white70),
                  title: NormalText(
                    text: file?.name ?? "",
                    style: const TextStyle(color: Colors.white),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: onDelete
                  ),
                ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.2, end: 0);
              },
            ),
        ],
      ),
    );
  }
}
