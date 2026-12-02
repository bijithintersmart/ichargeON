import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/kyc/domain/entities/enums.dart';

class AppTheme {
  static final Color primaryColor = Color(0xFF6ABE55);
  static final Color secondaryColor = Color(0xFF4A9C3A);

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryColor,
      colorScheme: ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
      ),
      scaffoldBackgroundColor: Colors.white,
      textTheme: TextTheme(
        titleMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: Colors.grey[700],
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: primaryColor.withValues(alpha: 0.4)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: primaryColor.withValues(alpha: 0.4)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: primaryColor, width: 1.5),
        ),
      ),
    );
  }
}

class KycBottomSheet {
  static Future<Map<String, dynamic>?> show(
    BuildContext context, {
    String? fullname,
    String? proofNumber,
    ProofType? type,
  }) {
    final nameController = TextEditingController(text: fullname);
    final docNumberController = TextEditingController(text: proofNumber);
    final formKey = GlobalKey<FormState>();
    ValueNotifier<ProofType?> selectedProofNotifier = ValueNotifier(type);

    String? validateDocumentNumber(String? value, ProofType? type) {
      if (value == null || value.isEmpty) {
        return "Please enter your ${type?.toName() ?? "document"} number";
      }
      final aadhaarRegex = RegExp(r'^\d{4}\s\d{4}\s\d{4}$');
      final dlRegex = RegExp(r'^[A-Z]{2}-\d{2}-\d{1,11}$');

      switch (type) {
        case ProofType.aadhar:
          return aadhaarRegex.hasMatch(value) ? null : "Invalid Aadhaar format";
        case ProofType.drivingLicense:
          return dlRegex.hasMatch(value) ? null : "Invalid License format";
        case null:
          return "Select proof type";
      }
    }

    void formatDocumentNumber(
        TextEditingController controller, ProofType type) {
      String text = controller.text.toUpperCase();

      switch (type) {
        case ProofType.aadhar:
          text = text.replaceAll(RegExp(r'\D'), '');
          if (text.length > 12) text = text.substring(0, 12);
          text = text.replaceAllMapped(
            RegExp(r'(\d{4})(\d{0,4})(\d{0,4})'),
            (match) => "${match[1]} ${match[2] ?? ""} ${match[3] ?? ""}".trim(),
          );
          break;
        case ProofType.drivingLicense:
          text = text.replaceAll(RegExp(r'[^A-Z0-9]'), '');
          if (text.length > 15) text = text.substring(0, 15);
          text = text.replaceAllMapped(
            RegExp(r'([A-Z]{2})(\d{2})(\d{0,11})'),
            (match) => "${match[1]}-${match[2]}-${match[3]}"
                .replaceAll(RegExp(r'-$'), ''),
          );
          break;
      }

      controller.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }

    return showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      barrierColor: Colors.black.withValues(alpha: .7),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 16,
                right: 16,
                top: 16,
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('KYC Verification',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                          textAlign: TextAlign.start),
                      SizedBox(height: 8),
                      Text(
                        'Please provide accurate KYC details',
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.start,
                      ),
                      SizedBox(height: 16),
                      TextFormField(
                        controller: nameController,
                        keyboardType: TextInputType.name,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: 'Full Name',
                          prefixIcon: Icon(Icons.person_outline, size: 20),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? "Name is required" : null,
                        style: TextStyle(fontSize: 14),
                      ),
                      SizedBox(height: 12),
                      ValueListenableBuilder<ProofType?>(
                        valueListenable: selectedProofNotifier,
                        builder: (context, selectedProof, _) {
                          return DropdownButtonFormField<ProofType>(
                            initialValue: selectedProof,
                            hint: NormalText(text: 'Select proof type'),
                            decoration: InputDecoration(
                              labelText: 'Proof Type',
                              prefixIcon: Icon(Icons.document_scanner_outlined,
                                  size: 20),
                            ),
                            items: ProofType.values.map((type) {
                              return DropdownMenuItem(
                                value: type,
                                child: Text(type.toName(),
                                    style: TextStyle(fontSize: 14)),
                              );
                            }).toList(),
                            validator: (value) =>
                                value == null ? "Select proof type" : null,
                            onChanged: (value) {
                              selectedProofNotifier.value = value;
                              docNumberController.clear();
                            },
                            style: TextStyle(fontSize: 14),
                          );
                        },
                      ),
                      SizedBox(height: 12),
                      ValueListenableBuilder<ProofType?>(
                        valueListenable: selectedProofNotifier,
                        builder: (context, selectedProof, _) {
                          return TextFormField(
                            controller: docNumberController,
                            keyboardType: selectedProof == ProofType.aadhar
                                ? TextInputType.number
                                : TextInputType.name,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText:
                                  '${selectedProof?.toName() ?? "Document"} Number',
                              hintText: selectedProof?.placeholder ??
                                  "Select proof type",
                              prefixIcon: Icon(Icons.numbers, size: 20),
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r"[A-Za-z0-9\s\-]"),
                              ),
                            ],
                            onChanged: (value) {
                              if (selectedProof != null) {
                                formatDocumentNumber(
                                    docNumberController, selectedProof);
                              }
                            },
                            validator: (value) =>
                                validateDocumentNumber(value, selectedProof),
                            style: TextStyle(fontSize: 14),
                          );
                        },
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            Navigator.pop(context, {
                              "name": nameController.text.trim(),
                              "proof_type": selectedProofNotifier.value,
                              "document_number": docNumberController.text
                                  .trim()
                                  .replaceAll(RegExp(r"[\s-]"), ""),
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Submit',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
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
