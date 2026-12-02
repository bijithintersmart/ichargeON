import 'package:cunning_document_scanner/cunning_document_scanner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_face_api/flutter_face_api.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/app_utils/dialogs.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/loading.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/features/kyc/domain/entities/enums.dart';

import '../bloc/kyc_bloc.dart';

class KycUploadWidget extends StatefulWidget {
  const KycUploadWidget({
    super.key,
    required this.faceSDK,
    this.proofType,
  });

  final FaceSDK faceSDK;
  final ProofType? proofType;

  @override
  State<KycUploadWidget> createState() => _KycUploadWidgetState();
}

class _KycUploadWidgetState extends State<KycUploadWidget> {
  void showRetakeDialog(VoidCallback onRetake) {
    ShowDialogs.alertDialog(context,
        alertWidget: AlertDialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: AppColors.secondary, width: 2),
          ),
          title: Row(
            children: [
              SvgPicture.asset(
                AppSvgs.camera,
                colorFilter:
                    ColorFilter.mode(AppColors.secondary, BlendMode.srcIn),
                width: 25,
                height: 25,
              ),
              SizedBox(width: 10),
              NormalText(
                text: "Take a New Photo",
                style: TextStyle(
                  letterSpacing: .9,
                  fontSize: 18,
                  fontFamily: AppStringsConstants.fontFamily,
                  fontWeight: FontWeight.bold,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
          content: NormalText(
            text:
                "Would you like to replace your current photo with a new one?",
            style: TextStyle(
              letterSpacing: .9,
              fontSize: 14,
              fontFamily: AppStringsConstants.fontFamily,
              fontWeight: FontWeight.w500,
              color: Colors.white70,
            ),
          ),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white30),
              ),
              child: TextButton(
                onPressed: () {
                  if (GoRouter.of(context).canPop()) {
                    GoRouter.of(context).pop();
                  }
                },
                style: TextButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: NormalText(
                  text: "Keep Current",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.secondary,
              ),
              child: TextButton(
                onPressed: () async {
                  onRetake();
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: NormalText(
                  text: "Take New Photo",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
          contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        ));
  }

  Future<void> getUserSelfie() async {
    var result = await widget.faceSDK.startLiveness(
      config: LivenessConfig(
        livenessType: LivenessType.PASSIVE,
        closeButtonEnabled: true,
        attemptsCount: 3,
        copyright: false,
        locationTrackingEnabled: false,
        cameraSwitchEnabled: true,
      ),
    );
    AppLogger.logDebug("result :${result.image}");
    AppLogger.logError("result :${result.error}");
    if (result.image != null && mounted) {
      context.read<KycBloc>().add(KycEvent.captureSelfie(result.image!));
    } else {
      scaffoldToast(
          "There is an issue retrieving your selfie. Please try again.");
    }
  }

  Widget _buildFileListTile(String filePath, VoidCallback onDelete) {
    return ListTile(
      leading: SvgPicture.asset(AppSvgs.tick),
      title: NormalText(text: filePath.split('/').last),
      trailing: IconButton(
        onPressed: onDelete,
        icon: SvgPicture.asset(AppSvgs.delete),
      ),
    );
  }

  Widget _buildVerificationCard({
    required String title,
    required String subtitle,
    required VoidCallback onPressed,
    required Widget icon,
    required String buttonText,
    List<Widget>? additionalWidgets,
  }) {
    return Card(
      color: AppColors.darkShade,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.grey.withValues(alpha: .5)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NormalText(
                text: title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 5),
            NormalText(text: subtitle, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 16),
            PrimaryButton.icon(
              icon: icon,
              onPressed: onPressed,
              backgroundColor: AppColors.white,
              child: NormalText(
                text: buttonText,
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: AppStringsConstants.fontFamily,
                  color: AppColors.black,
                ),
              ),
            ),
            if (additionalWidgets != null) ...[
              const SizedBox(height: 15),
              ...additionalWidgets,
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<KycBloc, KycState>(
          builder: (context, state) {
            final kycData = state.maybeWhen(
              loaded: (_, __, kyc) => kyc,
              orElse: () => null,
            );
            if (kycData == null || state is Loading) {
              return SizedBox.shrink();
            }
            Color statusColor;
            String statusText = kycData.status.toUpperCase();
            final bool isRejected = kycData.status.toLowerCase() == "rejected";

            switch (kycData.status.toLowerCase()) {
              case "verified":
                statusColor = Colors.green;
                break;
              case "pending":
                statusColor = Colors.orange;
                break;
              case "rejected":
                statusColor = Colors.red;
                break;
              default:
                statusColor = Colors.grey;
            }
            return Card(
              color: AppColors.darkShade,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: AppColors.grey.withValues(alpha: .5)),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NormalText(
                      text: "KYC Verification Status",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    NormalText(
                      text:
                          "Your KYC verification is currently in the following status:",
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        NormalText(
                          text: "Status: ",
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: statusColor),
                          ),
                          child: NormalText(
                            text: statusText,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: statusColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (kycData.rejectRemarks != null && isRejected)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          NormalText(
                            text: "Reason: ${kycData.rejectRemarks}",
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    SizedBox(
                      height: 10,
                    )
                  ],
                ),
              ),
            );
          },
        ),
        BlocBuilder<KycBloc, KycState>(
          builder: (context, state) {
            final documentList = state.maybeWhen(
              loaded: (documents, _, __) => documents,
              orElse: () => [],
            );
            final selfieImage = state.maybeWhen(
              loaded: (_, selfie, __) => selfie,
              orElse: () => null,
            );
            if (state is Loading) {
              return AppLoaderWidget();
            }
            return Column(
              children: [
                const SizedBox(height: 20),
                _buildVerificationCard(
                  title: "Upload Your Verification Document",
                  subtitle:
                      "Upload your front and back side of your Aadhar or Driving licence",
                  onPressed: () async {
                    final pictures = await CunningDocumentScanner.getPictures(
                          noOfPages: 2,
                          isGalleryImportAllowed: true,
                        ) ??
                        [];
                    if (pictures.isNotEmpty &&
                        pictures.length == 2 &&
                        context.mounted) {
                      context
                          .read<KycBloc>()
                          .add(KycEvent.uploadDocuments(pictures));
                    } else {
                      scaffoldToast("Please upload both sides of your ids");
                    }
                  },
                  icon: SvgPicture.asset(AppSvgs.upload, width: 20, height: 20),
                  buttonText: "Add Your Files",
                  additionalWidgets: documentList.map((file) {
                    return _buildFileListTile(file, () {
                      final updatedList = List<String>.from(documentList)
                        ..remove(file);
                      context
                          .read<KycBloc>()
                          .add(KycEvent.uploadDocuments(updatedList));
                    });
                  }).toList(),
                ),
                const SizedBox(height: 20),
                _buildVerificationCard(
                    title: "Take Selfie For Verification",
                    subtitle: "Please take a clear selfie of yourself",
                    onPressed: () async {
                      try {
                        if (selfieImage == null) {
                          getUserSelfie();
                        } else {
                          showRetakeDialog(getUserSelfie);
                        }
                      } catch (e) {
                        AppLogger.logError(e);
                      }
                    },
                    icon:
                        SvgPicture.asset(AppSvgs.camera, width: 20, height: 20),
                    buttonText: selfieImage != null
                        ? "Selfie Uploaded"
                        : "Upload Selfie",
                    additionalWidgets: [
                      if (selfieImage != null)
                        _buildFileListTile(selfieImage.path, () {
                          context
                              .read<KycBloc>()
                              .add(KycEvent.captureSelfie(null));
                        })
                    ]),
              ],
            );
          },
        ),
      ],
    );
  }
}
