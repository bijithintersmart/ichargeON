import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/authentication/presentation/pages/one_time_setup.dart';
import 'package:intl/intl.dart';

class EditFieldBottomSheet {
  static Future<void> show(
    BuildContext context, {
    required String field,
    required String initialValue,
    required String prefixIcon,
    required Function(String) onSave,
  }) {
    final TextEditingController controller =
        TextEditingController(text: initialValue);
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final FocusNode focusNode = FocusNode();
    TextInputType keyboardType = TextInputType.text;
    String? Function(String?)? validator;
    List<TextInputFormatter>? inputFormatters;
    void Function(String)? onChanged;
    void Function()? onTap;
    bool readOnly = false;
    final textInputAction = TextInputAction.done;

    switch (field.toLowerCase()) {
      case 'name':
        inputFormatters = [AlphabetSpaceFormatter()];
        validator = (value) {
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
        };
        onChanged = (value) {
          String cleaned = value.replaceAll(RegExp(r'\s+'), ' ');
          if (cleaned.startsWith(" ")) {
            cleaned = cleaned.trimLeft();
          }
          if (cleaned != value) {
            controller.value = TextEditingValue(
              text: cleaned,
              selection: TextSelection.collapsed(offset: cleaned.length),
            );
          }
        };
        readOnly = false;
        break;
      case 'email':
        readOnly = false;
        onTap = () {};
        keyboardType = TextInputType.emailAddress;
        validator = (value) {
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
        };
        break;
      case 'number':
        keyboardType = TextInputType.phone;
        readOnly = false;
        onTap = () {};
        validator = (value) {
          if (value!.isEmpty) {
            return "Please enter your $field";
          }
          if (!RegExp(r'^\d{10}\$').hasMatch(value)) {
            return "Please enter a valid 10-digit phone number";
          }
          return null;
        };
        break;
      case 'date of birth':
        keyboardType = TextInputType.datetime;
        onTap = () async {
          DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDatePickerMode: DatePickerMode.year,
            initialEntryMode: DatePickerEntryMode.calendarOnly,
            initialDate: DateTime.now(),
            firstDate: DateTime(1950),
            lastDate: DateTime.now(),
          );

          if (pickedDate != null) {
            String formattedDate = DateFormat("dd/MM/yyyy").format(pickedDate);
            controller.text = formattedDate;
          }
        };
        readOnly = true;
        validator = (value) {
          if (value!.isEmpty) {
            return "Please enter your $field";
          }
          return null;
        };
        break;
      default:
        readOnly = false;
        onTap = () {};
        validator = (value) {
          if (value!.isEmpty) {
            return "Please enter your $field";
          }
          return null;
        };
    }

    const green = Color(0xFF6ABE55);
    const surface = Color(0xFF161616);
    const fieldFill = Color(0xFF212121);

    void submit(BuildContext ctx) {
      if (formKey.currentState!.validate()) {
        onSave(controller.text.trim());
        Navigator.pop(ctx);
      }
    }

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        OutlineInputBorder border(Color c, [double w = 1]) =>
            OutlineInputBorder(
              borderSide: BorderSide(color: c, width: w),
              borderRadius: BorderRadius.circular(14),
            );
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                24,
                12,
                24,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            padding: const EdgeInsets.all(13),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: green.withValues(alpha: 0.12),
                              border: Border.all(
                                  color: green.withValues(alpha: 0.35)),
                            ),
                            child: SvgPicture.asset(
                              prefixIcon,
                              fit: BoxFit.contain,
                              colorFilter: const ColorFilter.mode(
                                  green, BlendMode.srcIn),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Update $field',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Enter your new ${field.toLowerCase()} below',
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        onTap: onTap,
                        readOnly: readOnly,
                        inputFormatters: inputFormatters,
                        textInputAction: textInputAction,
                        controller: controller,
                        onChanged: onChanged,
                        focusNode: focusNode,
                        keyboardType: keyboardType,
                        validator: validator,
                        cursorColor: green,
                        style: const TextStyle(fontSize: 15),
                        decoration: InputDecoration(
                          labelText: field,
                          filled: true,
                          fillColor: fieldFill,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 18),
                          floatingLabelStyle: const TextStyle(color: green),
                          suffixIcon: readOnly
                              ? const Icon(Icons.calendar_today_rounded,
                                  size: 18, color: Colors.white54)
                              : null,
                          border: border(Colors.white12),
                          enabledBorder: border(Colors.white12),
                          focusedBorder: border(green, 1.5),
                          errorBorder: border(Colors.redAccent),
                          focusedErrorBorder: border(Colors.redAccent, 1.5),
                        ),
                        onFieldSubmitted: (_) => submit(context),
                      ),
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                side: const BorderSide(color: Colors.white24),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const NormalText(
                                text: 'Cancel',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.white70,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 2,
                            child: ElevatedButton(
                              onPressed: () => submit(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: green,
                                elevation: 0,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: const NormalText(
                                text: 'Save changes',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
