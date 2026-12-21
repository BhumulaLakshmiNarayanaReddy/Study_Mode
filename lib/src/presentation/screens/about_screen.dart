import 'package:flutter/material.dart';
import 'package:study_mode/src/core/design/design_system.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('About Study Mode', style: AppTypography.titleLarge),
      ),
      body: SingleChildScrollView(
        padding: AppSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: AppSpacing.xxxl),

            // App icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradientLight,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.3),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(Icons.psychology_outlined, size: 60, color: Colors.white),
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),

            // App name
            Text(
              'Study Mode',
              style: AppTypography.displayMedium.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // Version
            Text(
              'Version 1.0.0',
              style: AppTypography.bodyLarge.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: AppSpacing.xxxl),

            // Description
            Card(
              child: Padding(
                padding: AppSpacing.cardAll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About',
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Study Mode is a productivity application designed to help students and professionals concentrate by tracking phone usage, blocking distracting applications, and providing customizable focus timers.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Built with Flutter and native Android integration for reliable app blocking using Accessibility Services.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),

            // Features
            Card(
              child: Padding(
                padding: AppSpacing.cardAll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Features',
                      style: AppTypography.titleMedium.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _FeatureItem(icon: Icons.analytics_outlined, title: 'Screen Time Tracking', description: 'Monitor daily and weekly phone usage'),
                    _FeatureItem(icon: Icons.block_outlined, title: 'App Blocking', description: 'Block distracting apps during focus sessions'),
                    _FeatureItem(icon: Icons.timer_outlined, title: 'Focus Timer', description: 'Customizable Pomodoro-style sessions'),
                    _FeatureItem(icon: Icons.lock_outlined, title: 'Strict Mode', description: 'Prevent early session termination'),
                    _FeatureItem(icon: Icons.history_outlined, title: 'Focus History', description: 'Track progress over time'),
                    _FeatureItem(icon: Icons.flag_outlined, title: 'Daily Goals', description: 'Set and achieve productivity targets'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),

            // Strict Mode & Android Limitations
            Card(
              child: Padding(
                padding: AppSpacing.cardAll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.security_outlined, color: AppColors.warning, size: AppSpacing.iconMd),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          'Strict Mode & Android Limitations',
                          style: AppTypography.titleMedium.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'In Strict Mode, Study Mode hides pause and early-end controls, locks the blocked-app list, and disables bypass buttons on the blocking screen.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Unavoidable Android OS bypasses: For user safety, Android always allows booting into Safe Mode, force-stopping via ADB, or revoking Accessibility permissions in System Settings. On some OEMs (Xiaomi/MIUI, Samsung, OnePlus), aggressive battery optimization may also stop background services unless Study Mode is set to "No restrictions".',
                      style: AppTypography.bodySmall.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),

            // Permissions info
            Card(
              color: colorScheme.primaryContainer,
              child: Padding(
                padding: AppSpacing.cardAll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, color: colorScheme.primary),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          'Permissions',
                          style: AppTypography.titleMedium.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Study Mode requires Usage Access to track screen time and Accessibility Service to block apps. No personal data is collected or transmitted.',
                      style: AppTypography.bodyMedium.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xxxl),

            // Links
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.privacy_tip_outlined),
                  label: const Text('Privacy Policy'),
                ),
                const SizedBox(width: AppSpacing.lg),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.description_outlined),
                  label: const Text('Licenses'),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xxxl),

            // Copyright
            Text(
              '© 2024 Study Mode. All rights reserved.',
              style: AppTypography.bodySmall.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureItem({required this.icon, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Icon(icon, color: colorScheme.primary, size: AppSpacing.iconMd),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                Text(description, style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}