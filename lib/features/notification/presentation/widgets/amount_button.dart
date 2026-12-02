import 'package:flutter/material.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/features/notification/domain/usecases/config.dart';

class ActionButtons extends StatelessWidget {
  final String? type;
  final VoidCallback onClose;
  final VoidCallback? onPrimaryAction;
  final Animation<double> fadeAnimation;

  const ActionButtons({
    super.key,
    required this.type,
    required this.onClose,
    required this.onPrimaryAction,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF6ABE55);
    // final shouldShowCloseButton =
    //     NotificationConfigService.shouldShowCloseButton(type);
    final actionButtonText =
        NotificationConfigService.getActionButtonText(type);

    return FadeTransition(
      opacity: fadeAnimation,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onPrimaryAction,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 4,
            ),
            child: Text(
              actionButtonText,
              style: const TextStyle(
                fontFamily: AppStringsConstants.fontFamily,
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
        // shouldShowCloseButton
        // ? Row(
        //     children: [
        //       Expanded(
        //         child: OutlinedButton(
        //           onPressed: onClose,
        //           style: OutlinedButton.styleFrom(
        //             foregroundColor: Colors.white70,
        //             padding: const EdgeInsets.symmetric(vertical: 14),
        //             side: BorderSide(
        //               color: Colors.white.withValues(alpha:0.3),
        //               width: 1.5,
        //             ),
        //             shape: RoundedRectangleBorder(
        //               borderRadius: BorderRadius.circular(10),
        //             ),
        //             elevation: 2,
        //           ),
        //           child: const Text(
        //             'CLOSE',
        //             style: TextStyle(
        //               fontFamily: AppStringsConstants.fontFamily,
        //               fontWeight: FontWeight.w600,
        //               color: Colors.white,
        //               fontSize: 14.5,
        //               letterSpacing: 1.0,
        //             ),
        //           ),
        //         ),
        //       ),
        //       const SizedBox(width: 14),
        //       Expanded(
        //         child: ElevatedButton(
        //           onPressed: onPrimaryAction,
        //           style: ElevatedButton.styleFrom(
        //             backgroundColor: primaryColor,
        //             foregroundColor: Colors.white,
        //             padding: const EdgeInsets.symmetric(vertical: 14),
        //             shape: RoundedRectangleBorder(
        //               borderRadius: BorderRadius.circular(10),
        //             ),
        //             elevation: 4,
        //           ),
        //           child: Text(
        //             actionButtonText,
        //             style: const TextStyle(
        //               fontFamily: AppStringsConstants.fontFamily,
        //               fontWeight: FontWeight.w600,
        //               color: Colors.white,
        //               fontSize: 14.5,
        //               letterSpacing: 1.0,
        //             ),
        //           ),
        //         ),
        //       ),
        //     ],
        //   )
        // :
           
      ),
    );
  }
}
