part of '../pages/qr_view_screen.dart';

class QRViewAppBar extends StatelessWidget implements PreferredSizeWidget {
  const QRViewAppBar({
    super.key,
    required this.onBackPressed,
    // required this.onTorchToggle,
    // required this.torchEnabled,
  });

  final VoidCallback onBackPressed;
  // final VoidCallback onTorchToggle;
  // final bool torchEnabled;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      leadingWidth: 80,
      leading: Padding(
        padding: const EdgeInsets.all(10),
        child: IconButton(
          onPressed: onBackPressed,
          style: IconButton.styleFrom(
            padding: EdgeInsets.zero,
            shape: const CircleBorder(),
            backgroundColor: Colors.white,
          ),
          icon: const Icon(Icons.arrow_back, size: 20, color: Colors.black),
        ),
      ),
      actions: [
        // Padding(
        //   padding: const EdgeInsets.all(10),
        //   child: IconButton(
        //     onPressed: onTorchToggle,
        //     style: IconButton.styleFrom(
        //       padding: EdgeInsets.zero,
        //       shape: const CircleBorder(),
        //       backgroundColor: Colors.white,
        //     ),
        //     icon: Icon(
        //       torchEnabled ? Icons.flash_on : Icons.flash_off,
        //       size: 20,
        //       color: Colors.black,
        //     ),
        //   ),
        // ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
