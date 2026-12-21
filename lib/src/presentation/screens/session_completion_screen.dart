import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';

class SessionCompletionScreen extends ConsumerStatefulWidget {
  const SessionCompletionScreen({super.key});

  @override
  ConsumerState<SessionCompletionScreen> createState() => _SessionCompletionScreenState();
}

class _SessionCompletionScreenState extends ConsumerState<SessionCompletionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  int _focusDuration = 0;
  int _sessionsToday = 0;
  int _totalFocusToday = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.5, 1.0)),
    );

    _controller.forward();
    _loadSessionStats();
  }

  Future<void> _loadSessionStats() async {
    try {
      final repo = ref.read(focusRepositoryProvider);
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final endOfDay = DateTime(now.year, now.month, now.day, 23, 59, 59);

      final recentSessions = await repo.getRecentSessions(1);
      final lastSession = recentSessions.isNotEmpty ? recentSessions.first : null;

      final count = await repo.getCompletedSessionsCount(
        startDate: startOfDay,
        endDate: endOfDay,
      );
      final totalTime = await repo.getTotalFocusTime(
        startDate: startOfDay,
        endDate: endOfDay,
      );

      if (!mounted) return;
      setState(() {
        _focusDuration = lastSession?.actualDuration ?? lastSession?.plannedDuration ?? 0;
        _sessionsToday = count;
        _totalFocusToday = totalTime;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.go('/dashboard');
        }
      },
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: Padding(
            padding: AppSpacing.screenAll,
            child: Column(
              children: [
                const Spacer(),

                // Success animation
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: ScaleTransition(
                        scale: _scaleAnimation,
                        child: Column(
                          children: [
                            // Success icon
                            Container(
                              width: 140,
                              height: 140,
                              decoration: BoxDecoration(
                                gradient: AppColors.primaryGradientLight,
                                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.accent.withValues(alpha: 0.3),
                                    blurRadius: 40,
                                    offset: const Offset(0, 20),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.check_circle_outline,
                                size: 70,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xxl),

                            // Title
                            Text(
                              'Session Complete!',
                              style: AppTypography.headlineLarge.copyWith(
                                color: colorScheme.onSurface,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: AppSpacing.md),

                            // Subtitle
                            Text(
                              'You focused for ${_formatDuration(_focusDuration)}',
                              style: AppTypography.bodyLarge.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                const Spacer(),

                // Stats
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : Container(
                          padding: AppSpacing.cardAll,
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainer,
                            borderRadius: AppSpacing.cardBorderRadius,
                            border: Border.all(color: colorScheme.outlineVariant),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _CompletionStat(
                                icon: Icons.timer_outlined,
                                value: _formatDuration(_focusDuration),
                                label: 'This Session',
                                color: AppColors.accent,
                              ),
                              _CompletionStat(
                                icon: Icons.check_circle_outlined,
                                value: _sessionsToday.toString(),
                                label: 'Sessions Today',
                                color: AppColors.success,
                              ),
                              _CompletionStat(
                                icon: Icons.local_fire_department_outlined,
                                value: _formatDuration(_totalFocusToday),
                                label: 'Total Focus',
                                color: AppColors.warning,
                              ),
                            ],
                          ),
                        ),
                ),

                const SizedBox(height: AppSpacing.xxxl),

                // Actions
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: FilledButton.icon(
                          onPressed: () => context.go('/dashboard'),
                          icon: const Icon(Icons.dashboard_outlined),
                          label: Text('Back to Dashboard', style: AppTypography.buttonText),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: OutlinedButton.icon(
                          onPressed: () => context.go('/focus'),
                          icon: const Icon(Icons.replay_outlined),
                          label: Text('Start Another Session', style: AppTypography.buttonText),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CompletionStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _CompletionStat({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: Icon(icon, color: color, size: AppSpacing.iconMd),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(value, style: AppTypography.statValue.copyWith(fontSize: 20, color: colorScheme.onSurface)),
        Text(label, style: AppTypography.statLabel.copyWith(color: colorScheme.onSurfaceVariant)),
      ],
    );
  }
}