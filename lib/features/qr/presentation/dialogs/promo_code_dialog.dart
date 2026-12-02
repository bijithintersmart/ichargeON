import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/features/qr/domain/entities/enum.dart';
import 'package:ichargeon/features/qr/presentation/bloc/qr_bloc.dart';

class PromoCodeBottomSheet extends StatefulWidget {
  final Function(String promoCode)? onApply;
  final VoidCallback? onSkip;
  final BatteryDeviceType type;

  const PromoCodeBottomSheet(
      {super.key, this.onApply, this.onSkip, required this.type});

  static Future<void> show(
    BuildContext context, {
    required BatteryDeviceType type,
    Function(String promoCode)? onApply,
    VoidCallback? onSkip,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => PromoCodeBottomSheet(
        onApply: onApply,
        onSkip: onSkip,
        type: type,
      ),
    );
  }

  @override
  State<PromoCodeBottomSheet> createState() => _PromoCodeBottomSheetState();
}

class _PromoCodeBottomSheetState extends State<PromoCodeBottomSheet> {
  final TextEditingController _promoController = TextEditingController();
  bool _isFieldEmpty = true;
  @override
  void initState() {
    super.initState();
    _promoController.addListener(() {
      setState(() {
        _isFieldEmpty = _promoController.text.trim().isEmpty;
      });
    });
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QrBloc, QrState>(
      builder: (context, state) {
        return SafeArea(
          bottom: true,
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: 24,
                    right: 24,
                    top: 24,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF6ABE55)
                                  .withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.local_offer_rounded,
                              color: Color(0xFF6ABE55),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Have a Promo Code?",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontFamily: AppStringsConstants.fontFamily,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    letterSpacing: -0.5,
                                    height: 1.2,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Rent without paying deposit",
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontFamily: AppStringsConstants.fontFamily,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF6ABE55),
                                    letterSpacing: 0.1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      TextFormField(
                        controller: _promoController,
                        textCapitalization: TextCapitalization.characters,
                        autofocus: true,
                        forceErrorText: state.refferalErrorCode,
                        onChanged: (value) {
                          context
                              .read<QrBloc>()
                              .add(QrEvent.clearReferralError());
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter a Promo Code";
                          }

                          if (!RegExp(r'^[A-Z0-9]{4,12}$').hasMatch(value)) {
                            return "Promo code must be 4–20 characters (A–Z & 0–9 only)";
                          }

                          return null;
                        },
                        style: const TextStyle(
                          fontFamily: AppStringsConstants.fontFamily,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                              RegExp(r'[A-Za-z0-9]')),
                          UpperCaseTextInputFormatter(),
                        ],
                        decoration: InputDecoration(
                          hintText: "Enter promo code",
                          hintStyle: TextStyle(
                            fontFamily: AppStringsConstants.fontFamily,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.white.withValues(alpha: 0.35),
                            letterSpacing: 0.3,
                          ),
                          filled: true,
                          fillColor: Colors.white.withValues(alpha: 0.06),
                          prefixIcon: Icon(
                            Icons.confirmation_number_outlined,
                            color:
                                const Color(0xFF6ABE55).withValues(alpha: 0.7),
                            size: 22,
                          ),
                          suffixIcon: _promoController.text.isNotEmpty
                              ? IconButton(
                                  icon: Icon(
                                    Icons.cancel,
                                    color: Colors.white.withValues(alpha: 0.4),
                                    size: 20,
                                  ),
                                  onPressed: () {
                                    _promoController.clear();
                                  },
                                )
                              : null,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: Colors.white.withValues(alpha: 0.08),
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: Color(0xFF6ABE55),
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6ABE55).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF6ABE55)
                                    .withValues(alpha: 0.2),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check_circle,
                                color: Color(0xFF6ABE55),
                                size: 16,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text(
                                "No deposit needed when you apply this code",
                                style: TextStyle(
                                  fontFamily: AppStringsConstants.fontFamily,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          if (widget.type.isLocal)
                            Expanded(
                              child: SizedBox(
                                height: 54,
                                child: OutlinedButton(
                                  onPressed: () {
                                    widget.onSkip?.call();
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor:
                                        Colors.white.withValues(alpha: 0.9),
                                    side: BorderSide(
                                      color:
                                          Colors.white.withValues(alpha: 0.15),
                                      width: 1.5,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: const Text(
                                    "Skip",
                                    style: TextStyle(
                                      fontFamily:
                                          AppStringsConstants.fontFamily,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: SizedBox(
                              height: 54,
                              child: ElevatedButton(
                                onPressed: state.isRefferalChecking ||
                                        _isFieldEmpty ||
                                        _promoController.text.trim().length < 2
                                    ? null
                                    : () {
                                        widget.onApply?.call(
                                            _promoController.text.trim());
                                      },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF6ABE55),
                                  foregroundColor: Colors.white,
                                  disabledBackgroundColor:
                                      Colors.white.withValues(alpha: 0.1),
                                  disabledForegroundColor:
                                      Colors.white.withValues(alpha: 0.3),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 0,
                                ),
                                child: state.isRefferalChecking
                                    ? CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                AppColors.secondary),
                                      )
                                    : const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            "Apply Code",
                                            style: TextStyle(
                                              fontFamily: AppStringsConstants
                                                  .fontFamily,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 0.1,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(
                                            Icons.arrow_forward_rounded,
                                            size: 18,
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class UpperCaseTextInputFormatter extends TextInputFormatter {
  final bool allowOnlyAlphanumeric;

  UpperCaseTextInputFormatter({this.allowOnlyAlphanumeric = false});

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text.toUpperCase();

    if (allowOnlyAlphanumeric) {
      text = text.replaceAll(RegExp(r'[^A-Z0-9]'), '');
    }

    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
