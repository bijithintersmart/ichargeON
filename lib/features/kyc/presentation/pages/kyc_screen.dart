import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_face_api/flutter_face_api.dart';
import 'package:go_router/go_router.dart';

import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_logger.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/drawer_icon.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/loading.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/features/kyc/domain/entities/enums.dart';
import 'package:ichargeon/features/kyc/presentation/bloc/kyc_bloc.dart';
import 'package:ichargeon/features/kyc/presentation/widgets/kyc_upload_widget.dart';

class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  final FaceSDK faceSdk = FaceSDK.instance;
  List<String> documentsList = [];
  Uint8List? kycImage;

  ProofType? proofType;
  String? fullName;
  String? proofNumber;

  @override
  void initState() {
    super.initState();
    _initializeFaceSDK();
    context.read<KycBloc>().add(KycEvent.getKycDetails());
  }

  Future<void> _initializeFaceSDK() async {
    var (success, error) = await faceSdk.initialize();
    if (!success) {
      if (GoRouter.of(context).canPop()) {
        GoRouter.of(context).pop();
        AppLogger.logError("${error?.code}: ${error?.message}");
      }
    } else {
      faceSdkCustomization();
    }
  }

  void faceSdkCustomization() {
    //onBoarding
    faceSdk.customization.colors.onboardingScreenBackground = AppColors.primary;
    faceSdk.customization.colors.onboardingScreenStartButtonBackground =
        AppColors.secondary;
    faceSdk.customization.colors.onboardingScreenStartButtonTitle =
        Colors.white;
    faceSdk.customization.colors.onboardingScreenMessageLabelsText =
        Colors.white;
    faceSdk.customization.colors.onboardingScreenSubtitleLabelText =
        Colors.white;
    faceSdk.customization.colors.onboardingScreenTitleLabelText = Colors.white;

    //cameraScreen
    faceSdk.customization.colors.successScreenBackground = AppColors.primary;
    faceSdk.customization.colors.cameraScreenStrokeActive = AppColors.secondary;
    faceSdk.customization.colors.cameraScreenSectorTarget =
        AppColors.secondary.withValues(alpha: .5);
    faceSdk.customization.colors.cameraScreenSectorActive =
        AppColors.secondaryDark;
    faceSdk.customization.colors.cameraScreenStrokeNormal = AppColors.secondary;
    faceSdk.customization.colors.cameraScreenFrontHintLabelBackground =
        AppColors.darkShade;
    faceSdk.customization.colors.cameraScreenFrontHintLabelText =
        AppColors.white;
    faceSdk.customization.colors.cameraScreenBackHintLabelBackground =
        AppColors.primary;

    //Processing
    faceSdk.customization.colors.processingScreenBackground = AppColors.primary;
    faceSdk.customization.colors.processingScreenProgress = AppColors.secondary;
    faceSdk.customization.colors.processingScreenTitleLabel = AppColors.white;

    //retry
    faceSdk.customization.colors.retryScreenBackground = AppColors.primary;
    faceSdk.customization.colors.retryScreenHintLabelsText = AppColors.white;
    faceSdk.customization.colors.retryScreenRetryButtonBackground =
        AppColors.secondary;
    faceSdk.customization.colors.retryScreenRetryButtonTitle = AppColors.white;
    faceSdk.customization.colors.retryScreenSubtitleLabelText = AppColors.white;
    faceSdk.customization.colors.retryScreenTitleLabelText = AppColors.white;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              if (GoRouter.of(context).canPop()) {
                GoRouter.of(context).pop();
              }
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          centerTitle: true,
          title: NormalText(
            text: 'Identity Verification',
            align: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          actions: const [DrawerIcon()],
        ),
        body: BlocBuilder<KycBloc, KycState>(
          builder: (context, state) {
            final kycData = state.maybeWhen(
              orElse: () => null,
              loaded: (_, __, kyc) => kyc,
            );
            Color statusColor;
            String statusText = kycData?.status.toUpperCase() ?? "pending";
            final isRejected = kycData?.status.toLowerCase() == "rejected";
            switch (kycData?.status.toLowerCase()) {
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
            if (state is Loading) {
              return AppLoaderWidget();
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Column(
                children: [
                  if (kycData == null || isRejected && state is KycLoaded)
                    KycUploadWidget(
                      faceSDK: faceSdk,
                    )
                  else
                    Card(
                      color: AppColors.darkShade,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                            color: AppColors.grey.withValues(alpha: .5)),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 12),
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
                                  "Your KYC is under review. Awaiting admin approval.",
                              style: const TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                NormalText(
                                  text: "Status: ",
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold),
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
                            SizedBox(height: 10),
                            if (kycData.rejectRemarks != null &&
                                kycData.status == "rejected")
                              NormalText(
                                text: "Reason: ${kycData.rejectRemarks}",
                                style: const TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.bold),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: BlocBuilder<KycBloc, KycState>(
          builder: (context, state) {
            final kycData = state.maybeWhen(
              orElse: () => null,
              loaded: (_, __, kyc) => kyc,
            );
            final isRejected = kycData?.status.toLowerCase() == "rejected";
            final isButtonEnabled = state.maybeWhen(
              loaded: (documents, selfie, kyc) {
                return documents.isNotEmpty &&
                    documents.length > 1 &&
                    selfie != null &&
                    (kyc == null || isRejected);
              },
              orElse: () => false,
            );
            if (!isButtonEnabled) {
              return SizedBox.shrink();
            }
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: PrimaryButton.color(
                backgroundColor: AppColors.secondary,
                onPressed: () async {
                  if (isRejected) {
                    context.read<KycBloc>().add(KycEvent.uploadRejectedKyc(
                        previousKycId: '${kycData?.id ?? -1}'));
                  } else {
                    context.read<KycBloc>().add(KycEvent.uploadKycDetails());
                  }
                },
                child: NormalText(
                  text: "Continue",
                  style: TextStyle(
                    fontFamily: AppStringsConstants.fontFamily,
                    color: AppColors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    letterSpacing: .9,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
