import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ichargeon/core/constant/app_assets.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/app_utils/custom_icons_icons.dart';
// import 'package:ichargeon/core/utils/app_utils/extension.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/bg_scaffold.dart';

import 'package:ichargeon/core/utils/common_widgets.dart/input_field_widget.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/primary_button.dart';
import 'package:ichargeon/features/authentication/data/model/user/user_model.dart';
import 'package:ichargeon/features/authentication/presentation/bloc/authentication_bloc.dart';
import 'package:ichargeon/features/qr/presentation/dialogs/promo_code_dialog.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

class OneTimeSetup extends StatefulWidget {
  const OneTimeSetup({super.key, required this.userData});

  final UserModel userData;

  @override
  State<OneTimeSetup> createState() => _OneTimeSetupState();
}

class _OneTimeSetupState extends State<OneTimeSetup> {
  late TextEditingController dobController;
  late TextEditingController emailController;
  final formKey = GlobalKey<FormState>();
  XFile? image;
  final imagePicker = ImagePicker();
  bool isChecked = false;
  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController refferalController;

  bool _isPicking = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    dobController.dispose();
    refferalController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController(text: widget.userData.email);
    phoneController = TextEditingController(text: widget.userData.mobile);
    dobController = TextEditingController();
    refferalController = TextEditingController();
  }

  // Future<void> _selectDate(BuildContext context) async {
  //   final today = DateTime.now();
  //   final minAllowedDate = DateTime(
  //     today.year - 15,
  //     today.month,
  //     today.day,
  //   );

  //   DateTime? pickedDate = await showDatePicker(
  //     context: context,
  //     initialDatePickerMode: DatePickerMode.year,
  //     initialEntryMode: DatePickerEntryMode.calendarOnly,
  //     initialDate: minAllowedDate,
  //     firstDate: DateTime(1950),
  //     lastDate: minAllowedDate, 
  //   );

  //   if (pickedDate != null) {
  //     dobController.text = DateFormat("dd/MM/yyyy").format(pickedDate);
  //   }
  // }

  Future<void> _selectImage() async {
    if (!mounted) return;

    if (_isPicking) return;

    _isPicking = true;

    try {
      final picked = await imagePicker.pickImage(
        source: ImageSource.gallery,
      );

      if (!mounted) return;

      if (picked != null) {
        setState(() {
          image = picked;
        });
      }
    } on PlatformException catch (e) {
      if (e.code == 'already_active') {
        debugPrint("Image picker already active. Ignoring duplicate request.");
        return;
      }
      debugPrint("PlatformException: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to pick image. Please try again."),
          ),
        );
      }
    } catch (e) {
      debugPrint("Image selection error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to pick image. Please try again."),
          ),
        );
      }
    } finally {
      _isPicking = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BgScaffold(
        resizeToAvoidBottomInset: true,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 80),
                  SvgPicture.asset(AppSvgs.logoWithText),
                  SizedBox(
                    height: 30,
                  ),
                  Text(
                    "This is a one-time setup. Please review your details carefully.",
                    style: TextStyle(
                        color: AppColors.white,
                        fontSize: 15,
                        letterSpacing: 1,
                        fontFamily: AppStringsConstants.fontFamily),
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: Container(
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(100),
                            child: image != null
                                ? CircleAvatar(
                                    radius: 50,
                                    child: Image.file(
                                      File(image!.path),
                                      width: 105,
                                      height: 105,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : Container(
                                    width: 105,
                                    height: 105,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.darkShade,
                                    ),
                                    child: Icon(
                                      CustomIcons.person,
                                      size: 40,
                                    ),
                                  ),
                          ),
                          Positioned(
                            bottom: -10,
                            right: -10,
                            child: IconButton(
                              style: IconButton.styleFrom(
                                backgroundColor: AppColors.secondaryDark,
                              ),
                              onPressed: () {
                                if (image == null) {
                                  _selectImage();
                                } else {
                                  setState(() {
                                    image = null;
                                  });
                                }
                              },
                              icon: Icon(
                                  image != null ? Icons.delete : Icons.edit),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  InputField(
                    controller: nameController,
                    maxLine: 1,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    inputFormatters: [AlphabetSpaceFormatter()],
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Name is required";
                      }
                      final name = value.trim();
                      if (name.length < 2) {
                        return "Name must be at least 3 characters";
                      }
                      if (!RegExp(r"^[a-zA-Z ]+$").hasMatch(name)) {
                        return "Name can only contain letters";
                      }
                      return null;
                    },
                    onChanged: (value) {
                      String cleaned = value.replaceAll(RegExp(r'\s+'), ' ');
                      if (cleaned.startsWith(" ")) {
                        cleaned = cleaned.trimLeft();
                      }
                      if (cleaned != value) {
                        nameController.value = TextEditingValue(
                          text: cleaned,
                          selection:
                              TextSelection.collapsed(offset: cleaned.length),
                        );
                      }
                    },
                    labelText: "Name *",
                  ),
                  SizedBox(height: 20),
                  InputField(
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    maxLine: 1,
                    controller: emailController,
                    labelText: "Email",
                    validator: (value) {
                      if (value != null && value.isNotEmpty) {
                        final email = value.trim();
                        final emailRegex = RegExp(
                          r"^[a-zA-Z0-9]+([._%+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$",
                        );
                        if (!emailRegex.hasMatch(email)) {
                          return "Enter a valid email address";
                        }
                        if (email.contains(" ")) {
                          return "Email cannot contain spaces";
                        }
                        if (email.startsWith('.') || email.endsWith('.')) {
                          return "Email cannot start or end with a dot";
                        }
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  InputField(
                    controller: phoneController,
                    readOnly: true,
                    labelText: "Phone number",
                  ),
                  // SizedBox(height: 20),
                  // InputField(
                  //   autovalidateMode: AutovalidateMode.onUserInteraction,
                  //   maxLine: 1,
                  //   controller: dobController,
                  //   readOnly: true,
                  //   validator: (value) {
                  //     if (value == null || value.isEmpty) {
                  //       return "Please enter your DOB";
                  //     }
                  //     if (!value.isValidDOB) {
                  //       return "Please enter a valid DOB";
                  //     }
                  //     try {
                  //       final parts = value.split('/');
                  //       final dob = DateTime(
                  //         int.parse(parts[2]),
                  //         int.parse(parts[1]),
                  //         int.parse(parts[0]),
                  //       );
                  //       final today = DateTime.now();
                  //       int age = today.year - dob.year;
                  //       if (today.month < dob.month ||
                  //           (today.month == dob.month && today.day < dob.day)) {
                  //         age--;
                  //       }
                  //       if (age < 15) {
                  //         return "You must be at least 15 years old";
                  //       }
                  //     } catch (_) {
                  //       return "Invalid date format";
                  //     }
                  //     return null;
                  //   },
                  //   onTap: () => _selectDate(context),
                  //   labelText: "Date of Birth *",
                  // ),
                  SizedBox(height: 20),
                  InputField(
                    controller: refferalController,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                      UpperCaseTextInputFormatter(),
                    ],
                    validator: (String? value) {
                      final code = value?.trim() ?? '';
                      if (code.isEmpty) {
                        return null;
                      }
                      final regex = RegExp(r'^[A-Za-z0-9]{6,20}$');
                      if (!regex.hasMatch(code)) {
                        return 'Enter a valid referral code (6–20 letters or numbers).';
                      }
                      return null;
                    },
                    labelText: "Refferal Code",
                    hintText: 'Enter referral code (optional)',
                  ),
                  SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: isChecked,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value ?? false;
                          });
                        },
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            text: "By continuing, you agree to our ",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: AppStringsConstants.fontFamily,
                              letterSpacing: .8,
                              height: 1.5,
                            ),
                            children: [
                              TextSpan(
                                text: "Terms & Conditions",
                                style: TextStyle(
                                    color: AppColors.secondary,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: AppStringsConstants.fontFamily),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () async {
                                    await launchUrl(Uri.parse(
                                        "https://www.ichargeon.com/terms-conditions"));
                                  },
                              ),
                              TextSpan(text: " and "),
                              TextSpan(
                                text: "Privacy Policy",
                                style: TextStyle(
                                    color: AppColors.secondary,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: AppStringsConstants.fontFamily),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () async {
                                    await launchUrl(Uri.parse(
                                        "https://www.ichargeon.com/privacy-policy"));
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  PrimaryButton.color(
                    backgroundColor: AppColors.secondary,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        if (!isChecked) {
                          scaffoldToast(
                              "Please agree to the terms and condition before proceeding.");
                          return;
                        }
                        AppLoader.easyLoader();
                        File? profileImage;
                        if (image != null) {
                          profileImage = File(image!.path);
                        }
                        context.read<AuthenticationBloc>().add(
                              AuthenticationEvent.registerUser(
                                name: nameController.text.trim(),
                                dob: dobController.text.trim(),
                                profileImage: profileImage,
                                email: emailController.text.trim(),
                                refferal: refferalController.text.trim(),
                                context: context,
                              ),
                            );
                      }
                    },
                    child: NormalText(text: "Create Profile"),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DateTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String text = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (text.length > 8) {
      text = text.substring(0, 8);
    }

    String formattedText = '';
    for (int i = 0; i < text.length; i++) {
      formattedText += text[i];
      if ((i == 1 || i == 3) && i < text.length - 1) {
        formattedText += '/';
      }
    }

    return TextEditingValue(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

class AlphabetSpaceFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;
    text = text.replaceAll(RegExp(r'[^A-Za-z ]'), '');
    text = text.replaceFirst(RegExp(r'^ +'), '');
    text = text.replaceAll(RegExp(r'\s+'), ' ');
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
