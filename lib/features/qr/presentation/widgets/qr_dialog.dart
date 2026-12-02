import 'package:flutter/material.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

class QRErrorDialog extends StatelessWidget {
  final String? message;
  final VoidCallback? onTryAgain;

  const QRErrorDialog({
    super.key,
    this.message =
        "Invalid QR Code or Duplicate Scan Detected. Please try again with a valid QR code.",
    this.onTryAgain,
  }); 

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 10,
      insetPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Color(0xFF1E1E1E),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Color(0xFF2D2D2D),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(Icons.qr_code_scanner,
                        color: AppColors.secondary, size: 22),
                  ),
                  SizedBox(width: 12),
                  const NormalText(
                    text: "QR Code Error",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text: 'Reason: ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        letterSpacing: .6,
                        color: Colors.white70,
                      ),
                      children: [
                        TextSpan(
                          text: message ??
                              "The QR code you scanned is not valid. Please try again.",
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 17,
                            letterSpacing: .6,
                            color: Colors.white70,
                          ),
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFF2D2D2D),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.grey.withValues(alpha: 0.2),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Possible causes:",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[400],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 12),
                        _buildErrorItem(Icons.qr_code_2,
                            "Invalid QR code format.",
                            Colors.red.shade300),
                        Divider(
                            height: 16,
                            thickness: 0.5,
                            color: Colors.grey.withValues(alpha: 0.2)),
                        _buildErrorItem(
                            Icons.link_off,
                            "Device ID is invalid or the device has been disconnected.",
                            Colors.orange.shade300),
                        Divider(
                            height: 16,
                            thickness: 0.5,
                            color: Colors.grey.withValues(alpha: 0.2)),
                        _buildErrorItem(Icons.center_focus_weak,
                            "The QR code may not be properly aligned.",
                            Colors.blue.shade300),
                        Divider(
                            height: 16,
                            thickness: 0.5,
                            color: Colors.grey.withValues(alpha: 0.2)),
                        _buildErrorItem(
                            Icons.block,
                            "QR code already scanned - each code can only be used once",
                            Colors.purple.shade300),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Row(
                children: [
                  // Expanded(
                  //   child: ElevatedButton(
                  //     onPressed: () {
                  //       Navigator.of(context).pop();
                  //       Navigator.of(context).pushNamedAndRemoveUntil(
                  //           '/home', (route) => false);
                  //     },
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: Color(0xFF2D2D2D),
                  //       elevation: 2,
                  //       shadowColor: Colors.black38,
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(12),
                  //         side: BorderSide(
                  //             color: Colors.grey.withValues(alpha:0.2)),
                  //       ),
                  //       padding: EdgeInsets.symmetric(vertical: 14),
                  //     ),
                  //     child: Row(
                  //       mainAxisSize: MainAxisSize.min,
                  //       children: [
                  //         Icon(Icons.home,
                  //             size: 16, color: Colors.white70),
                  //         SizedBox(width: 8),
                  //         NormalText(
                  //           text: "Go Home",
                  //           style: TextStyle(
                  //             fontWeight: FontWeight.w600,
                  //             color: Colors.white70,
                  //             fontSize: 15,
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  // SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        //onTryAgain?.call();
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        elevation: 2,
                        shadowColor: AppColors.secondary.withValues(alpha: 0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: NormalText(
                        text: "Try Again",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildErrorItem(IconData icon, String text, Color iconColor) {
  return Row(
    children: [
      Container(
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: iconColor.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Icon(icon, size: 16, color: iconColor),
      ),
      SizedBox(width: 12),
      Expanded(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.white70,
          ),
        ),
      ),
    ],
  );
}
