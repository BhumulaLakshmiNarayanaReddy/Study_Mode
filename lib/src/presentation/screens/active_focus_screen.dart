import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/focus_session.dart';

class ActiveFocusScreen extends ConsumerStatefulWidget {
  const ActiveFocusScreen({super.key});

  @override
  ConsumerState<ActiveFocusScreen> createState() => _ActiveFocusScreenState();
}

class _ActiveFocusScreenState extends ConsumerState<ActiveFocusScreen>
    with WidgetsBindingObserver {
  static const _channel = MethodChannel('study_mode/native');

  Timer? _pollTimer;
  Timer? _breakTimer;
  int _sessionId = -1;
  int _totalDuration = 25 * 60;
  int _remainingSeconds = 25 * 60;
  int _blockedAppsCount = 0;
  bool _isPaused = false;
  bool _isStrictMode = false;
  bool _allowPause = true;
  bool _hasCompletedNavigated = false;
  bool _isOnBreak = false;
  int _breakRemainingSeconds = 0;
  int _shortBreakDuration = 5 * 60;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadShortBreakDuration();
    _syncSessionState();
    _pollTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _syncSessionState();
    });
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _breakTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _loadShortBreakDuration() async {
    try {
      final settings = await ref.read(getUserSettingsProvider).call();
      if (!mounted) return;
      setState(() => _shortBreakDuration = settings.shortBreakDuration);
    } catch (_) {}
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _syncSessionState();
    }
  }

  Future<void> _syncSessionState() async {
    try {
      final state = await _channel.invokeMapMethod<String, dynamic>('getSessionState');
      if (state == null || !mounted) return;

      final isActive = state['isActive'] as bool? ?? false;
      final sessionId = (state['sessionId'] as num?)?.toInt() ?? -1;
      final remainingMs = (state['remainingMs'] as num?)?.toInt() ?? 0;
      final totalDurationMs = (state['totalDurationMs'] as num?)?.toInt() ?? (25 * 60 * 1000);
      final isPaused = state['isPaused'] as bool? ?? false;
      final isStrict = state['isStrict'] as bool? ?? false;
      final allowPause = state['allowPause'] as bool? ?? true;
      final blocked = (state['blockedPackages'] as List?) ?? [];
      final lastCompletedId = (state['lastCompletedSessionId'] as num?)?.toInt() ?? -1;

      if (!isActive) {
        // Only navigate to completion if THIS session just completed (not a stale ID)
        if (!_hasCompletedNavigated && _sessionId != -1 && lastCompletedId == _sessionId) {
          _hasCompletedNavigated = true;
          await _markSessionCompleted(_sessionId);
          if (mounted) {
            context.go('/focus/completion');
          }
        }
        // If session not active but lastCompletedId != -1 and not our session, just clear state
        else if (_hasCompletedNavigated || lastCompletedId != -1) {
          setState(() {
            _sessionId = -1;
            _remainingSeconds = 0;
            _isPaused = false;
            _isStrictMode = false;
            _allowPause = true;
            _blockedAppsCount = 0;
            _hasCompletedNavigated = false;
          });
        }
        return;
      }

      setState(() {
        _sessionId = sessionId;
        _totalDuration = (totalDurationMs / 1000).round().clamp(1, 86400);
        _remainingSeconds = (remainingMs / 1000).ceil().clamp(0, _totalDuration);
        _isPaused = isPaused;
        _isStrictMode = isStrict;
        _allowPause = allowPause && !isStrict;
        _blockedAppsCount = blocked.length;
      });
    } catch (_) {}
  }

  Future<void> _startBreak() async {
    if (_isStrictMode || _isOnBreak) return;
    setState(() {
      _isOnBreak = true;
      _breakRemainingSeconds = _shortBreakDuration;
    });
    // Pause the focus session while on break
    try {
      await _channel.invokeMethod('pauseFocusSession');
    } catch (_) {}
    _breakTimer?.cancel();
    _breakTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _breakRemainingSeconds--);
      if (_breakRemainingSeconds <= 0) {
        _endBreak();
      }
    });
  }

  Future<void> _endBreak() async {
    _breakTimer?.cancel();
    _breakTimer = null;
    if (!mounted) return;
    setState(() {
      _isOnBreak = false;
      _breakRemainingSeconds = 0;
    });
    // Resume the focus session
    try {
      await _channel.invokeMethod('resumeFocusSession');
      await _syncSessionState();
    } catch (_) {}
  }

  Future<void> _markSessionCompleted(int sessionId) async {
    if (sessionId <= 0) return;
    try {
      final repo = ref.read(focusRepositoryProvider);
      final existing = await repo.getSession(sessionId);
      if (existing != null && existing.status.type != SessionStatusType.completed) {
        await repo.updateSession(existing.copyWith(
          endTime: DateTime.now(),
          actualDuration: existing.plannedDuration,
          status: const SessionStatus.completed(),
        ));
      }
    } catch (_) {}
  }

  String _formatTime(int seconds) {
    final hours = seconds ~/ 3600;
    final mins = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    if (hours > 0) {
      return '${hours}:${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final progress = _totalDuration > 0
        ? (_remainingSeconds / _totalDuration).clamp(0.0, 1.0)
        : 0.0;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          if (_isStrictMode) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Strict Mode is active — session cannot be ended early.'),
              ),
            );
          } else {
            _showExitConfirmation();
          }
        }
      },
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: Padding(
            padding: AppSpacing.screenAll,
            child: Column(
              children: [
                // Header
                Row(
                  children: [
                    if (!_isStrictMode)
                      IconButton(
                        onPressed: _showExitConfirmation,
                        icon: const Icon(Icons.close),
                        tooltip: 'End Session',
                      )
                    else
                      const SizedBox(width: 48),
                    Expanded(
                      child: Text(
                        _isStrictMode ? 'Strict Focus' : 'Focus Session',
                        style: AppTypography.titleLarge.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),

                const SizedBox(height: AppSpacing.xxxl),

                // Circular timer
                Expanded(
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 280,
                          height: 280,
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 12,
                            backgroundColor: colorScheme.surfaceContainerHighest,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              _isStrictMode ? AppColors.warning : AppColors.accent,
                            ),
                            strokeCap: StrokeCap.round,
                          ),
                        ),
                        SizedBox(
                          width: 216,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  _formatTime(_remainingSeconds),
                                  maxLines: 1,
                                  style: AppTypography.timerDisplay.copyWith(
                                    color: colorScheme.onSurface,
                                    fontWeight: FontWeight.w700,
                                    fontFeatures: const [FontFeature.tabularFigures()],
                                  ),
                                ),
                              ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              _isPaused
                                  ? 'Paused'
                                  : '${((1 - progress) * 100).toStringAsFixed(0)}% complete',
                              style: AppTypography.timerLabel.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            if (_isStrictMode) ...[
                              const SizedBox(height: AppSpacing.md),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.md,
                                  vertical: AppSpacing.xs,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.warningContainer,
                                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Flexible(
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.lock, size: AppSpacing.iconSm, color: AppColors.warning),
                                          const SizedBox(width: AppSpacing.xs),
                                          Text(
                                            'Strict Mode',
                                            style: AppTypography.labelMedium.copyWith(
                                              color: AppColors.warning,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                       )
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: AppSpacing.xxxl),

                // Session info
                Container(
                  padding: AppSpacing.cardAll,
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainer,
                    borderRadius: AppSpacing.cardBorderRadius,
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _InfoItem(
                        icon: Icons.timer_outlined,
                        label: 'Duration',
                        value: _formatTime(_totalDuration),
                      ),
                      _InfoItem(
                        icon: Icons.block_outlined,
                        label: 'Blocked Apps',
                        value: '$_blockedAppsCount apps',
                      ),
                      _InfoItem(
                        icon: Icons.repeat_outlined,
                        label: 'Mode',
                        value: _isStrictMode ? 'Strict' : 'Normal',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xxl),

                // Controls
                if (_isStrictMode)
                  Container(
                    width: double.infinity,
                    padding: AppSpacing.cardAll,
                    decoration: BoxDecoration(
                      color: AppColors.warningContainer.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(color: AppColors.warning.withValues(alpha: 0.5)),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.sm,
                      children: [
                        Icon(Icons.lock_outline, color: AppColors.warning),
                        Text(
                          'Strict Mode active — controls locked until timer ends',
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.warning,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Row(
                    children: [
                      if (_allowPause) ...[
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _togglePause,
                            icon: Icon(_isPaused ? Icons.play_arrow : Icons.pause),
                            label: Text(_isPaused ? 'Resume' : 'Pause'),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 56),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                      ],
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _showExitConfirmation,
                          icon: const Icon(Icons.stop),
                          label: const Text('End Session'),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.warning,
                            minimumSize: const Size(double.infinity, 56),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                // Take a Break button (hidden during Strict Mode and while on break)
                if (!_isStrictMode && !_isOnBreak && _allowPause) ...[
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: _startBreak,
                      icon: const Icon(Icons.coffee_outlined),
                      label: const Text('Take a Break'),
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                      ),
                    ),
                  ),
                ],

                // Break countdown indicator
                if (_isOnBreak) ...[
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    width: double.infinity,
                    padding: AppSpacing.cardAll,
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.coffee, color: AppColors.success),
                            const SizedBox(width: AppSpacing.sm),
                            Flexible(
                              child: Text(
                                'Short Break: ${_formatTime(_breakRemainingSeconds.clamp(0, 999999))} remaining',
                                style: AppTypography.bodyLarge.copyWith(
                                  color: AppColors.success,
                                  fontWeight: FontWeight.w600,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        TextButton.icon(
                          onPressed: _endBreak,
                          icon: const Icon(Icons.play_arrow, size: 18),
                          label: const Text('Resume Focus Early'),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: AppSpacing.lg),

                // Motivational text
                Text(
                  'Stay focused. You\'re doing great!',
                  style: AppTypography.bodyMedium.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _togglePause() async {
    if (_isStrictMode || !_allowPause) return;
    try {
      await _channel.invokeMethod(_isPaused ? 'resumeFocusSession' : 'pauseFocusSession');
      await _syncSessionState();
    } catch (_) {}
  }

  void _showExitConfirmation() {
    if (_isStrictMode) return;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('End Focus Session?'),
        content: const Text(
          'Your progress so far will be saved, and blocked apps will be unlocked. Are you sure?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Continue Focus'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(context);
              try {
                await _channel.invokeMethod('stopFocusSession');
                if (_sessionId > 0) {
                  final repo = ref.read(focusRepositoryProvider);
                  final existing = await repo.getSession(_sessionId);
                  if (existing != null) {
                    await repo.updateSession(existing.copyWith(
                      endTime: DateTime.now(),
                      actualDuration: (_totalDuration - _remainingSeconds).clamp(0, _totalDuration),
                      status: const SessionStatus.cancelled(),
                    ));
                  }
                }
              } catch (_) {}
              if (mounted) {
                context.go('/focus/completion');
              }
            },
            style: FilledButton.styleFrom(backgroundColor: AppColors.warning),
            child: const Text('End Session'),
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Icon(icon, color: colorScheme.onSurfaceVariant, size: AppSpacing.iconMd),
        const SizedBox(height: AppSpacing.xs),
        Text(value, style: AppTypography.labelLarge.copyWith(color: colorScheme.onSurface)),
        Text(label, style: AppTypography.bodySmall.copyWith(color: colorScheme.onSurfaceVariant)),
      ],
    );
  }
}