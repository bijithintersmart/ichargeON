part of '../pages/qr_view_screen.dart';

class QRScannerOverlay extends StatelessWidget {
  const QRScannerOverlay({super.key, required this.cutOutBottomOffset});

  final double cutOutBottomOffset;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        shape: OverlayShape(
          cutOutBottomOffset: cutOutBottomOffset,
          cutOutSize: context.screenWidth * 0.75,
        ),
      ),
    );
  }
}
