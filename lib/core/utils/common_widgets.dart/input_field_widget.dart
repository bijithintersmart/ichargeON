import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ichargeon/core/constant/app_strings.dart';

import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';

class InputField extends StatelessWidget {
  final String labelText;
  final TextEditingController? controller;
  final Widget? suffix;
  final Widget? preffix;
  final bool readOnly;
  final Color? fillColors;
  final int? maxLength;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final void Function(String)? onFieldSubmitted;
  final void Function(String?)? onSaved;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final bool? enabled;
  final double titleSpacing;
  final String title;
  final TextStyle? titleStyle;
  final TextInputAction? textInputAction;
  final bool hideLabel;
  final int? maxLine;
  final String? errorMessage;
  final String obscuringCharacter;
  final bool obscureText;
  final int? errorMaxLines;
  final String? hintText;
  final String? initialValue;
  final TextCapitalization textCapitalization;
  final AutovalidateMode? autovalidateMode;
  final FocusNode? focusNode;
  final InputDecoration? decoration;

  InputField({
    super.key,
    required this.labelText,
    this.controller,
    this.decoration,
    this.contentPadding,
    this.initialValue,
    this.textCapitalization = TextCapitalization.none,
    this.suffix,
    this.preffix,
    this.errorMaxLines,
    this.hintText,
    this.fillColors,
    this.readOnly = false,
    this.maxLength,
    this.keyboardType,
    this.onChanged,
    this.onTap,
    this.obscureText = false,
    this.obscuringCharacter = '•',
    this.onFieldSubmitted,
    this.onSaved,
    this.validator,
    this.inputFormatters,
    this.enabled,
    this.title = '',
    this.titleSpacing = 10,
    this.titleStyle,
    this.textInputAction,
    this.maxLine,
    this.errorMessage,
    this.hideLabel = false,
    this.autovalidateMode,
    this.focusNode,
  });

  final textStyle = TextStyle(
    color: AppColors.white,
    fontSize: 15,
    fontFamily: AppStringsConstants.fontFamily,
    fontWeight: FontWeight.w300,
    letterSpacing: 0.25,
  );
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(
      width: 2,
      color: AppColors.secondary,
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: NormalText(
              text: title,
              style: titleStyle ??
                  const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontFamily: AppStringsConstants.fontFamily,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        TextFormField(
          initialValue: initialValue,
          validator: validator,
          focusNode: focusNode,
          textAlignVertical: TextAlignVertical.center,
          textAlign: TextAlign.start,
          autovalidateMode: autovalidateMode,
          onChanged: onChanged,
          forceErrorText: errorMessage,
          textInputAction: textInputAction,
          obscureText: obscureText,
          obscuringCharacter: obscuringCharacter,
          controller: controller,
          maxLines: maxLine,
          keyboardType: keyboardType,
          readOnly: readOnly,
          inputFormatters: inputFormatters,
          onFieldSubmitted: onFieldSubmitted,
          onSaved: onSaved,
          style: textStyle,
          onTap: onTap,
          textCapitalization: textCapitalization,
          maxLength: maxLength,
          decoration: decoration ??
              InputDecoration(
                filled: true,
                prefixIcon: preffix,
                contentPadding: contentPadding,
                errorMaxLines: errorMaxLines ?? 3,
                counterText: '',
                suffixIcon: suffix,
                border: border,
                enabledBorder: border,
                errorBorder: border.copyWith(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    width: 2,
                    color: Colors.red,
                  ),
                ),
                focusedErrorBorder: border.copyWith(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    width: 2,
                    color: Colors.red,
                  ),
                ),
                focusedBorder: border,
                labelText: hideLabel ? null : labelText,
                labelStyle: textStyle,
                hintText: hintText ?? (hideLabel ? labelText : null),
                hintStyle: textStyle,
                fillColor: fillColors,
              ),
        ),
      ],
    );
  }
}
