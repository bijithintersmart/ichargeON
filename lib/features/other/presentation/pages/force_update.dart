import 'package:flutter/material.dart';

import 'package:ichargeon/core/constant/app_strings.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/features/other/data/models/maintenance_model.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ForceUpdateScreen extends StatefulWidget {
  final MaintenanceModel? data;
  const ForceUpdateScreen({super.key, this.data});

  @override
  State<ForceUpdateScreen> createState() => _ForceUpdateScreenState();
}

class _ForceUpdateScreenState extends State<ForceUpdateScreen> {
  static const Color _primary = Color(0xFF6ABE55);

  @override
  void initState() {
    getInfo();
    super.initState();
  }

  String currentVersion = "1.0.0";
  Future<void> getInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (!mounted) return;
    setState(() => currentVersion = packageInfo.version);
  }

  @override
  Widget build(BuildContext context) {
    final newVersion = widget.data?.appVersion ?? currentVersion;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: const Color(0xFF121212),
        body: SafeArea(
          child: Column(
            children: [
              // Scrollable content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHero(),
                      const SizedBox(height: 32),
                      const Text(
                        'Update Required',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'A new version of ${AppStringsConstants.appName} is ready, with security improvements and important fixes. Update to keep charging without interruption.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white.withValues(alpha: 0.65),
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 28),
                      _buildWhatsNew(),
                    ],
                  ),
                ),
              ),
              // Pinned footer
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'v$currentVersion  →  v$newVersion',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: launchStoreUrl,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.black,
                        elevation: 0,
                        minimumSize: const Size.fromHeight(54),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Update Now',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHero() {
    return Center(
      child: Container(
        height: 140,
        width: 140,
        decoration: BoxDecoration(
          color: _primary.withValues(alpha: 0.08),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            height: 88,
            width: 88,
            decoration: BoxDecoration(
              color: _primary.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.system_update, color: _primary, size: 44),
          ),
        ),
      ),
    );
  }

  Widget _buildWhatsNew() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "What's New",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          _buildUpdateFeature(
            icon: Icons.security,
            title: 'Better security',
            description: 'Stronger protection for your account and payments',
          ),
          const SizedBox(height: 20),
          _buildUpdateFeature(
            icon: Icons.bug_report,
            title: 'Fixes & stability',
            description:
                'Smoother payments and more reliable rentals',
          ),
        ],
      ),
    );
  }

  Widget _buildUpdateFeature({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _primary.withValues(alpha: 0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: _primary, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.4,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
