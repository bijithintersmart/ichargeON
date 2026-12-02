import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ichargeon/core/theme/app_colors.dart';
import 'package:shorebird_code_push/shorebird_code_push.dart';

class UpdateDialog extends StatefulWidget {
  const UpdateDialog({
    required this.version,
    this.description,
    this.isForceUpdate = false,
    super.key,
  });
  final String version;
  final String? description;
  final bool isForceUpdate;

  @override
  State<UpdateDialog> createState() => _UpdateDialogState();
}

class _UpdateDialogState extends State<UpdateDialog> {
  final _updater = ShorebirdUpdater();
  bool _isDownloading = false;
  double _downloadProgress = 0.0;
  String _statusMessage = '';

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => !widget.isForceUpdate && !_isDownloading,
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.system_update,
                color: AppColors.secondary,
                size: 28,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Update Available',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Version ${widget.version} is now available!',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            if (widget.description != null) ...[
              const SizedBox(height: 12),
              Text(
                widget.description!,
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
            ],
            const SizedBox(height: 16),
            if (_isDownloading) ...[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _statusMessage,
                    style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: _downloadProgress,
                      minHeight: 8,
                      backgroundColor: Colors.grey[200],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.secondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(_downloadProgress * 100).toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.amber.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.amber[700],
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.isForceUpdate
                            ? 'This update is required to continue.'
                            : 'The app will restart after downloading the update.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.amber[900],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actions: _isDownloading
            ? []
            : [
                if (!widget.isForceUpdate)
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Later'),
                  ),
                ElevatedButton(
                  onPressed: _downloadAndRestartApp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Update Now',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
      ),
    );
  }

  Future<void> _downloadAndRestartApp() async {
    setState(() {
      _isDownloading = true;
      _statusMessage = 'Preparing update...';
      _downloadProgress = 0.1;
    });

    try {
      setState(() {
        _statusMessage = 'Downloading update...';
        _downloadProgress = 0.5;
      });

      await _updater.update();

      setState(() {
        _statusMessage = 'Update downloaded! Restarting app...';
        _downloadProgress = 1.0;
      });

      await Future.delayed(const Duration(milliseconds: 500));

      unawaited(SystemNavigator.pop());
    } on UpdateException {
      if (mounted) {
        setState(() {
          _isDownloading = false;
          _statusMessage = '';
          _downloadProgress = 0.0;
        });

        // AppMessenger.showSnackBar(
        //   context,
        //   message: 'Failed to download update: ${e.message}',
        //   backgroundColor: Colors.red,
        // );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isDownloading = false;
          _statusMessage = '';
          _downloadProgress = 0.0;
        });

        // AppMessenger.showSnackBar(
        //   context,
        //   message: 'An error occurred: $e',
        //   backgroundColor: Colors.red,
        // );
      }
    }
  }
}

Future<void> checkAndShowUpdateDialog(
  BuildContext context, {
  bool isForceUpdate = false,
}) async {
  final updater = ShorebirdUpdater();

  try {
    final status = await updater.checkForUpdate();

    if (status == UpdateStatus.outdated && context.mounted) {
      final currentPatch = await updater.readCurrentPatch();
      final currentPatchNumber = currentPatch?.number ?? 0;
      final nextPatchNumber = currentPatchNumber + 1;
      if (context.mounted) {
        await showDialog(
          context: context,
          barrierDismissible: !isForceUpdate,
          builder: (context) => UpdateDialog(
            version: 'Patch $nextPatchNumber',
            description:
                'New improvements and bug fixes are available. Please restart the app to apply the latest changes.',
            isForceUpdate: isForceUpdate,
          ),
        );
      }
    }
  } catch (e, stackTrace) {
    log('Update error in shore bird', error: e, stackTrace: stackTrace);
  }
}
