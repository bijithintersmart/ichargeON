part of '../pages/qr_view_screen.dart';

class QRViewSheet extends StatelessWidget {
  final bool isReturn;
  const QRViewSheet({super.key, this.isReturn = false});

  @override
  Widget build(BuildContext context) {
    return DraggableSheet(
      title: "Scan QR code to ${isReturn ? "return" : "rent"} power bank",
      hideDragHandler: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              'assets/lotties/qr_scanner.json',
              width: 120,
              fit: BoxFit.cover,
            ),
            NormalText(
              text:
                  "Use your phone to scan the QR code for renting the power bank.",
              align: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10),
            NormalText(
              text:
                  "Make sure the QR code is fully visible in the frame to continue.",
              align: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.grey,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
