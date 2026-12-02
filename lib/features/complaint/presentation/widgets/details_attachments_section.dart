import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/complaint/data/models/ticket_model/ticket_model.dart';
import 'package:ichargeon/features/complaint/presentation/widgets/attachment_dialog.dart';

class AttachmentsSection extends StatelessWidget {
  final TicketModel ticket;

  const AttachmentsSection({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    log("data;${ticket.toJson()}");
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: NormalText(
              text: 'Attachments',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          if (ticket.imageUrl == null && ticket.attachment == null)
            const Padding(
              padding: EdgeInsets.all(16),
              child: NormalText(
                  text: 'No attachments',
                  style: TextStyle(color: Colors.white70)),
            )
          else
            ListTile(
              leading: Icon(Icons.attach_file, color: AppColors.secondary),
              title: NormalText(
                text: ticket.attachment ?? "image",
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: AppStringsConstants.fontFamily,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.remove_red_eye, color: Colors.white70),
                onPressed: () => _showAttachmentPreview(
                    context, ticket.attachment ?? "", ticket.imageUrl ?? ""),
              ),
            ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.2, end: 0),
        ],
      ),
    ).animate().fadeIn(duration: 500.ms, delay: 400.ms);
  }

  void _showAttachmentPreview(
      BuildContext context, String attachment, String imageUrl) {
    ShowDialogs.alertDialog(context,
        alertWidget: AttachmentDialog(
          key: ValueKey(attachment),
          attachment: attachment,
          imageUrl: imageUrl,
        ));
  }
}
