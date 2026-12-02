import 'dart:io';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:ichargeon/core/utils/app_utils/app_loader.dart';
import 'package:ichargeon/core/utils/common_widgets.dart/normal_text.dart';
import 'package:ichargeon/features/complaint/domain/entities/enum.dart';
import 'package:ichargeon/features/complaint/presentation/bloc/complaint_bloc.dart';
import 'issue_type_selector.dart';
import 'attachments_section.dart';
import 'text_field_with_validation.dart';

class ComplaintForm extends StatefulWidget {
  const ComplaintForm({super.key});

  @override
  State<ComplaintForm> createState() => _ComplaintFormState();
}

class _ComplaintFormState extends State<ComplaintForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  IssueType? _selectedIssueType = IssueType.other;
  PlatformFile? _attachment;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _pickFiles() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.media,
    );

    if (result != null) {
      setState(() {
        _attachment = result.files.first;
      });
    }
  }

  void _submitComplaint() {
    if (_formKey.currentState!.validate()) {
      AppLoader.easyLoader();
      context.read<ComplaintBloc>().add(
            ComplaintEvent.submitComplaint(
              title: _titleController.text.trim(),
              description: _descriptionController.text.trim(),
              issueType: _selectedIssueType?.toJson() ?? "others",
              attachment: _attachment == null ? null : File(_attachment!.path!),
            ),
          );
      _titleController.clear();
      _descriptionController.clear();
      _selectedIssueType = null;
      _attachment = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFieldWithValidation(
              controller: _titleController,
              label: 'Title',
              icon: Icons.title,
              validator: (value) => value == null || value.isEmpty
                  ? 'Please enter a title'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFieldWithValidation(
              controller: _descriptionController,
              label: 'Description',
              icon: Icons.description,
              maxLines: 4,
              validator: (value) => value == null || value.isEmpty
                  ? 'Please enter a description'
                  : null,
            ),
            const SizedBox(height: 16),
            IssueTypeSelector(
              selectedIssueType: _selectedIssueType,
              onSelectIssueType: (issueType) {
                setState(() {
                  _selectedIssueType = issueType;
                });
              },
            ),
            const SizedBox(height: 16),
            AttachmentsSection(
              attachment: _attachment,
              onPickFiles: _pickFiles,
              onDelete: () {
                setState(() {
                  _attachment = null;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitComplaint,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.secondary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 5,
              ),
              child: const NormalText(
                text: 'Submit Complaint',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
