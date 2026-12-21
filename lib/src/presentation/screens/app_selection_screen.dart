import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:study_mode/src/core/design/design_system.dart';
import 'package:study_mode/src/core/services/schedule_service.dart';
import 'package:study_mode/src/core/services/service_locator.dart';
import 'package:study_mode/src/domain/entities/app_info.dart';

class AppSelectionScreen extends ConsumerStatefulWidget {
  const AppSelectionScreen({super.key});

  @override
  ConsumerState<AppSelectionScreen> createState() => _AppSelectionScreenState();
}

class _AppSelectionScreenState extends ConsumerState<AppSelectionScreen> {
  static const _channel = MethodChannel('study_mode/native');

  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  List<AppInfo> _allApps = [];
  final Set<String> _selectedPackages = {};
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isStrictLocked = false;

  @override
  void initState() {
    super.initState();
    _loadApps();
  }

  Future<void> _loadApps() async {
    setState(() => _isLoading = true);
    try {
      final state = await _channel.invokeMapMethod<String, dynamic>('getSessionState');
      final isActive = state?['isActive'] as bool? ?? false;
      final isStrict = state?['isStrict'] as bool? ?? false;

      final apps = await ref.read(getLaunchableAppsProvider)();
      final saved = await ref.read(getSelectedAppsProvider)();

      if (!mounted) return;
      setState(() {
        _isStrictLocked = isActive && isStrict;
        _allApps = apps;
        _selectedPackages
          ..clear()
          ..addAll(saved.where((a) => a.isBlocked).map((a) => a.packageName));
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  List<AppInfo> get _filteredApps {
    if (_searchQuery.isEmpty) return _allApps;
    final q = _searchQuery.toLowerCase();
    return _allApps
        .where((a) =>
            a.appName.toLowerCase().contains(q) ||
            a.packageName.toLowerCase().contains(q))
        .toList();
  }

  bool get _allFilteredSelected =>
      _filteredApps.isNotEmpty &&
      _filteredApps.every((a) => _selectedPackages.contains(a.packageName));

  void _toggleSelectAll() {
    if (_isStrictLocked) return;
    setState(() {
      if (_allFilteredSelected) {
        for (final app in _filteredApps) {
          _selectedPackages.remove(app.packageName);
        }
      } else {
        for (final app in _filteredApps) {
          _selectedPackages.add(app.packageName);
        }
      }
    });
  }

  Future<void> _saveAndContinue() async {
    if (_isStrictLocked) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Blocked apps cannot be changed during Strict Mode.'),
          ),
        );
      }
      return;
    }

    setState(() => _isSaving = true);
    try {
      final now = DateTime.now();
      final selected = _allApps
          .where((a) => _selectedPackages.contains(a.packageName))
          .map((a) => SelectedApp(
                packageName: a.packageName,
                appName: a.appName,
                iconPath: a.iconPath,
                selectedAt: now,
                isBlocked: true,
              ))
          .toList();

      await ref.read(updateSelectedAppsProvider)(selected);
      final packageList = _selectedPackages.toList();

      // Keep UserSettings and scheduled alarms in sync with selected blocked apps
      final settings = await ref.read(getUserSettingsProvider)();
      await ref.read(updateUserSettingsProvider)(
        settings.copyWith(blockedAppPackages: packageList),
      );
      await ref.read(scheduleServiceProvider).syncAllSchedules();

      await _channel.invokeMethod('updateBlockedPackages', {
        'packages': packageList,
      });

      if (mounted) {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go('/focus');
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save apps: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final filtered = _filteredApps;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('Select Apps to Block', style: AppTypography.titleLarge),
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/focus');
            }
          },
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        actions: [
          if (!_isStrictLocked)
            TextButton.icon(
              onPressed: _toggleSelectAll,
              icon: Icon(_allFilteredSelected
                  ? Icons.check_box
                  : Icons.check_box_outline_blank),
              label: Text(_allFilteredSelected ? 'Deselect All' : 'Select All'),
            ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: Column(
        children: [
          if (_isStrictLocked)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(
                  AppSpacing.lg, AppSpacing.sm, AppSpacing.lg, AppSpacing.sm),
              padding: AppSpacing.cardAll,
              decoration: BoxDecoration(
                color: AppColors.warningContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Row(
                children: [
                  Icon(Icons.lock, color: AppColors.warning),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Strict Mode is active. Blocked apps cannot be modified until your session ends.',
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Search bar
          Padding(
            padding: AppSpacing.screenHorizontal,
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search apps...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // Selected count
          Padding(
            padding: AppSpacing.screenHorizontal,
            child: Row(
              children: [
                Text(
                  '${_selectedPackages.length} apps selected',
                  style: AppTypography.bodyMedium.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                FilledButton.icon(
                  onPressed: (_isSaving || _isStrictLocked) ? null : _saveAndContinue,
                  icon: const Icon(Icons.check),
                  label: Text(_isSaving ? 'Saving...' : 'Save'),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // App list
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filtered.isEmpty
                    ? Center(
                        child: Text(
                          'No launchable apps found.',
                          style: AppTypography.bodyMedium.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final app = filtered[index];
                          final isSelected =
                              _selectedPackages.contains(app.packageName);
                          return _AppListItem(
                            appName: app.appName,
                            packageName: app.packageName,
                            icon: Icons.apps,
                            isSelected: isSelected,
                            enabled: !_isStrictLocked,
                            onTap: () {
                              if (_isStrictLocked) return;
                              setState(() {
                                if (isSelected) {
                                  _selectedPackages.remove(app.packageName);
                                } else {
                                  _selectedPackages.add(app.packageName);
                                }
                              });
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

class _AppListItem extends StatelessWidget {
  final String appName;
  final String packageName;
  final IconData icon;
  final bool isSelected;
  final bool enabled;
  final VoidCallback onTap;

  const _AppListItem({
    required this.appName,
    required this.packageName,
    required this.icon,
    required this.isSelected,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      onTap: enabled ? onTap : null,
      leading: CircleAvatar(
        backgroundColor: colorScheme.surfaceContainerHighest,
        child: Icon(Icons.apps, color: colorScheme.onSurfaceVariant),
      ),
      title: Text(appName, style: AppTypography.bodyLarge),
      trailing: Checkbox(
        value: isSelected,
        onChanged: enabled ? (_) => onTap() : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        ),
      ),
    );
  }
}