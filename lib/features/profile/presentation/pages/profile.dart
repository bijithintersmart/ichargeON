import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/core/constant/api_config.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/custom_icons_icons.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/cached_image_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/drawer_icon.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/error_screen.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/loading.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/spacing_widget.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';
import 'package:ichargeon/features/profile/presentation/widgets/profile_update_dialog.dart';
import 'package:ichargeon/features/profile/presentation/widgets/user_role_dialog.dart';
import 'package:ichargeon/skeleton.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? name;
  String? mobile;
  String? dob;
  String? email;
  bool corporateReferral = false;
  String? avatar;
  File? profileImg;
  bool isEdited = false;
  bool isSaving = false;
  bool _isPickingImage = false;
  final ImagePicker picker = ImagePicker();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthenticationBloc>().add(AuthenticationEvent.getUserData());
    });
  }

  String _getIconForField(String field) {
    switch (field.toLowerCase()) {
      case 'name':
        return AppSvgs.personFill;
      case 'number':
        return AppSvgs.phone;
      case 'email':
        return AppSvgs.email;
      case 'date of birth':
        return AppSvgs.cake;
      case 'corporate referral':
        return AppSvgs.referral;
      default:
        return AppSvgs.personFill;
    }
  }

  void _saveProfileData() {
    setState(() => isSaving = true);
    AppLoader.easyLoader();
    context.read<AuthenticationBloc>().add(
          AuthenticationEvent.registerUser(
            context: context,
            name: name ?? "",
            dob: dob ?? '',
            email: email,
            profileImage: profileImg,
            enableNavigation: false,
            refreshApi: true,
          ),
        );

    setState(() {
      isEdited = false;
      isSaving = false;
      profileImg = null;
    });
  }

  void onBackCallBack() {
    navigateNewScreen(context, Routes.HOME);
    navController.updateOnTap(null, index: 0);
  }

  Future<bool> handleProfileImage() async {
    if (_isPickingImage) return false;

    _isPickingImage = true;

    try {
      if (profileImg != null) {
        setState(() {
          profileImg = null;
          isEdited = true;
        });
        return true;
      }
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
      );

      if (picked != null) {
        setState(() {
          profileImg = File(picked.path);
          isEdited = true;
        });
        return true;
      }

      return false;
    } finally {
      _isPickingImage = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
      listener: (context, state) {
        state.whenOrNull(
          userData: (user) {
            setState(() {
              name = user.name;
              mobile = user.mobile;
              dob = user.dob;
              email = user.email;
              corporateReferral = user.referelApplied;
              avatar = user.avatar;
            });
          },
        );
      },
      builder: (context, state) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) onBackCallBack();
          },
          child: SafeArea(
            bottom: false,
            child: Scaffold(
              appBar: AppBar(
                leading: IconButton(
                  onPressed: () => onBackCallBack(),
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                ),
                centerTitle: true,
                title: NormalText(
                  text: "Profile",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                actions: [
                  if (isEdited)
                    TextButton(
                      onPressed: isSaving ? null : _saveProfileData,
                      child: Row(
                        children: [
                          isSaving
                              ? SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : Icon(Icons.save, color: Colors.white),
                          const SizedBox(width: 4),
                          NormalText(
                            text: "Save",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  DrawerIcon(),
                ],
              ),
              body: (state is AuthError)
                  ? ErrorScreen(
                      onPressed: () {
                        context
                            .read<AuthenticationBloc>()
                            .add(AuthenticationEvent.getUserData());
                      },
                      message: state.error ?? "Something went wrong",
                    )
                  : state is Loading
                      ? AppLoaderWidget(size: 70)
                      : RefreshIndicator.adaptive(
                          onRefresh: () async {
                            context
                                .read<AuthenticationBloc>()
                                .add(AuthenticationEvent.getUserData());
                            return Future.value();
                          },
                          child: SingleChildScrollView(
                            physics: AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 10),
                            child: Column(
                              children: [
                                SizedBox(height: kToolbarHeight),
                                _buildProfileImage(),
                                SpacingWidget(height: 25),
                                _buildProfileFields(),
                                SpacingWidget(height: 100),
                              ],
                            ).animate().fadeIn(duration: 350.ms),
                          ),
                        ),
            ),
          ),
        );
      },
    );
  }

  void showUserTypeDialog(BuildContext context, bool isCorporateUser) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.7),
      builder: (context) => UserTypeDialog(isCorporateUser: isCorporateUser),
    );
  }

  // ---------------- UI WIDGETS ----------------

  Widget _buildProfileImage() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            InkWell(
              onTap: () => handleProfileImage(),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.darkShade,
                ),
                child: profileImg != null
                    ? CircleAvatar(
                        radius: 60, backgroundImage: FileImage(profileImg!))
                    : CachedImageWidget(
                        width: 100,
                        key: ValueKey(avatar),
                        height: 100,
                        fit: BoxFit.cover,
                        imageUrl: ApiConfig.IMAGE_URL + (avatar ?? ""),
                        placeholder: (p0, p1) => CircleAvatar(
                          radius: 60,
                          backgroundColor: AppColors.darkShade,
                          child: AppImageLoader(),
                        ),
                        errorWidget: (_, __, ___) => CircleAvatar(
                          radius: 60,
                          backgroundColor: AppColors.secondary,
                          child: Icon(CustomIcons.person, size: 40),
                        ),
                        imageBuilder: (_, provider) =>
                            CircleAvatar(radius: 60, backgroundImage: provider),
                      ),
              ),
            ),
            Positioned(
              bottom: -5,
              right: -10,
              child: IconButton(
                style:
                    IconButton.styleFrom(backgroundColor: AppColors.darkShade),
                onPressed: () => handleProfileImage(),
                icon: Icon(
                  profileImg == null ? Icons.camera_alt : CustomIcons.delete,
                  size: 25,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GestureDetector(
          // onTap: () => showUserTypeDialog(context, corporateReferral),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: corporateReferral
                  ? Color(0xFFFFD700).withValues(alpha: .12)
                  : Color(0xFF6ABE55).withValues(alpha: .12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: corporateReferral
                    ? Color(0xFFFFD700).withValues(alpha: .4)
                    : Color(0xFF6ABE55).withValues(alpha: .4),
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  corporateReferral
                      ? Icons.business_center
                      : Icons.person_outline,
                  size: 15,
                  color:
                      corporateReferral ? Color(0xFFFFD700) : Color(0xFF6ABE55),
                ),
                const SizedBox(width: 6),
                NormalText(
                  text:
                      corporateReferral ? "Corporate User" : "Individual User",
                  style: TextStyle(
                    color: corporateReferral
                        ? Color(0xFFFFD700)
                        : Color(0xFF6ABE55),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileFields() {
    return Column(
      children: [
        ProfileCard(
          title: "Name",
          subTitle: name ?? "Not Provided",
          image: AppSvgs.personFill,
          onEdit: () async {
            await EditFieldBottomSheet.show(
              context,
              prefixIcon: _getIconForField("Name"),
              field: "Name",
              initialValue: name ?? "",
              onSave: (value) {
                setState(() {
                  name = value;
                  isEdited = true;
                });
              },
            );
          },
        ),
        SpacingWidget(),
        ProfileCard(
          hideEdit: true,
          title: "Number",
          subTitle: mobile ?? "Not Provided",
          image: AppSvgs.phone,
          onEdit: () {},
        ),
        SpacingWidget(),
        ProfileCard(
          title: "Email",
          subTitle: email ?? "Not Provided",
          image: AppSvgs.email,
          onEdit: () async {
            await EditFieldBottomSheet.show(
              context,
              prefixIcon: _getIconForField("Email"),
              field: "Email",
              initialValue: email ?? "",
              onSave: (value) {
                setState(() {
                  email = value;
                  isEdited = true;
                });
              },
            );
          },
        ),
        SpacingWidget(),
        // ProfileCard(
        //   title: "Date of Birth",
        //   subTitle: dob ?? "Not Provided",
        //   image: AppSvgs.cake,
        //   onEdit: () async {
        //     await EditFieldBottomSheet.show(
        //       context,
        //       prefixIcon: _getIconForField("Date of Birth"),
        //       field: "Date of Birth",
        //       initialValue: dob ?? "",
        //       onSave: (value) {
        //         setState(() {
        //           dob = value;
        //           isEdited = true;
        //         });
        //       },
        //     );
        //   },
        // ),
        // SpacingWidget(),
        // if (UserVerificationMethods.REFERRAL_ENABLED)
        //   ProfileCard(
        //     hideEdit: true,
        //     title: "Corporate Referral",
        //     subTitle: corporateReferral ?? "Not Provided",
        //     image: AppSvgs.referral,
        //     onEdit: () {},
        //   ),
      ],
    );
  }
}

class ProfileCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final String? desc;
  final String image;
  final bool hideEdit;
  final VoidCallback onEdit;

  const ProfileCard({
    super.key,
    required this.title,
    required this.subTitle,
    this.desc,
    this.hideEdit = false,
    required this.image,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: AppColors.navTabColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(width: 1.2, color: AppColors.darkShade),
      ),
      child: ListTile(
        titleAlignment: ListTileTitleAlignment.center,
        leading: Container(
          width: 40,
          height: 40,
          decoration: ShapeDecoration(
            shape: CircleBorder(),
            color: AppColors.darkShade,
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: SvgPicture.asset(image),
          ),
        ),
        title: NormalText(
          text: title,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 14,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NormalText(
              text: subTitle,
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            if (desc != null)
              NormalText(
                text: desc!,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.4),
                  fontSize: 12,
                ),
              ),
          ],
        ),
        trailing: hideEdit
            ? null
            : IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.darkShade,
                ),
                onPressed: onEdit,
                icon: Icon(Icons.edit, color: Colors.white, size: 20),
              ),
      ),
    );
  }
}
