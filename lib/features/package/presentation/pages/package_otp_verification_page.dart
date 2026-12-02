// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:ichargeon/core/constant/app_strings.dart';
// import 'package:ichargeon/core/theme/app_colors.dart';
// import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
// import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
// import 'package:ichargeon/core/utils/common_widgets.dart/bg_scaffold.dart';
// import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
// import 'package:ichargeon/features/package/presentation/bloc/package_bloc.dart';
// import 'package:ichargeon/features/package/presentation/dialog/otp_verification_dialog.dart';

// class PackageOtpVerificationPage extends StatefulWidget {
//   final String packageId;
//   final String deviceId;

//   const PackageOtpVerificationPage({
//     super.key,
//     required this.packageId,
//     required this.deviceId,
//   });

//   @override
//   State<PackageOtpVerificationPage> createState() =>
//       _PackageOtpVerificationPageState();
// }

// class _PackageOtpVerificationPageState
//     extends State<PackageOtpVerificationPage> {
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<PackageBloc, PackageState>(
//       listener: (context, state) {
//         state.whenOrNull(
//           error: (error) {
//             if (error != null) {
//               EasyLoading.dismiss();
//               ShowDialogs.alertDialog(
//                 context,
//                 title: const Text("Error"),
//                 content: Text(error),
//                 actions: [
//                   TextButton(
//                     onPressed: () => Navigator.of(context).pop(),
//                     child: const Text("OK"),
//                   ),
//                 ],
//               );
//             }
//           },
//           otpVerificationFailed: (error, packageList) {
//             EasyLoading.dismiss();
//             ShowDialogs.alertDialog(
//               context,
//               title: const Text("OTP Verification Failed"),
//               content: Text(error),
//               actions: [
//                 TextButton(
//                   onPressed: () => Navigator.of(context).pop(),
//                   child: const Text("OK"),
//                 ),
//               ],
//             );
//           },
//           otpVerified: (boxId, packageId) {
//             EasyLoading.dismiss();
//             // OTP verification successful
//             // In this page context, you can handle success differently
//             // For example, show a success message or navigate to next step
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text("OTP verified successfully!"),
//                 backgroundColor: Colors.green,
//               ),
//             );
//           },
//         );
//       },
//       builder: (context, state) {
//         return BgScaffold(
//           imageBgColor: AppColors.black.withValues(alpha: .65),
//           body: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(
//                     color: AppColors.darkShade,
//                     borderRadius: BorderRadius.circular(24),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withValues(alpha: 0.3),
//                         blurRadius: 15,
//                         spreadRadius: 2,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                     border: Border.all(
//                       color: AppColors.secondary.withValues(alpha: 0.3),
//                       width: 1.5,
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: AppColors.secondary.withValues(alpha: 0.1),
//                           shape: BoxShape.circle,
//                         ),
//                         child: Icon(
//                           Icons.verified_user_rounded,
//                           color: AppColors.secondary,
//                           size: 48,
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       NormalText(
//                         text: "Verify Your Phone",
//                         style: TextStyle(
//                           fontFamily: AppStringsConstants.fontFamily,
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.secondary,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       NormalText(
//                         text:
//                             "To proceed with the package rental, please verify your phone number",
//                         style: TextStyle(
//                           fontFamily: AppStringsConstants.fontFamily,
//                           fontSize: 16,
//                           color: AppColors.grey,
//                           height: 1.4,
//                         ),
//                         align: TextAlign.center,
//                       ),
//                       const SizedBox(height: 30),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 12, horizontal: 12),
//                         decoration: BoxDecoration(
//                           color: AppColors.secondary.withValues(alpha: 0.05),
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: NormalText(
//                           text: "Enter the OTP sent to your vendor",
//                           align: TextAlign.center,
//                           style: TextStyle(
//                             fontFamily: AppStringsConstants.fontFamily,
//                             fontSize: 16,
//                             color: AppColors.white.withValues(alpha: 0.9),
//                             height: 1.5,
//                             letterSpacing: 0.2,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 30),
//                       ElevatedButton(
//                         onPressed: () {
//                           // Show OTP verification dialog
//                           _showOtpVerificationDialog(context);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.secondary,
//                           foregroundColor: Colors.black,
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           elevation: 4,
//                           shadowColor:
//                               AppColors.secondary.withValues(alpha: 0.5),
//                         ),
//                         child: const Text(
//                           "Verify Phone Number",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 0.5,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 // Info text
//                 NormalText(
//                   text:
//                       "By proceeding, you agree to receive OTP verification messages on your phone. Standard messaging rates may apply.",
//                   style: TextStyle(
//                     fontFamily: AppStringsConstants.fontFamily,
//                     fontSize: 12,
//                     color: AppColors.grey,
//                     height: 1.4,
//                   ),
//                   align: TextAlign.center,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _showOtpVerificationDialog(BuildContext context) {
//     OtpVerificationDialogHelper.show(
//       context,
//       onOtpVerified: (otp) {
//         // Verify the OTP using BLoC
//         AppLoader.easyLoader();
//         context.read<PackageBloc>().add(
//               PackageEvent.verifyPackageOtp(
//                 deviceId: widget.deviceId,packageId: widget.packageId,
//                 otp: otp,
//               ),
//             );
//       },
//       onSendOtp: () {
//         // Send OTP using BLoC
//         context.read<PackageBloc>().add(
//               PackageEvent.sendPackageOtp(
//                 deviceId: widget.deviceId,
//                 packageId: widget.packageId,
//               ),
//             );
//       },
//     ).then((value) {
//       if (value != null) {
//         // OTP was entered and sent to verification
//       }
//     });
//   }
// }
