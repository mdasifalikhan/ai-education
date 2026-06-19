import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../providers/theme_provider.dart';
import '../projects/projects_screen.dart';
import '../resources/resources_screen.dart';
import 'about_screen.dart';
import 'privacy_policy_screen.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final currentTheme = ref.watch(themeProvider);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            AppSpacing.lg,
            AppSpacing.screenPadding,
            AppSpacing.massive,
          ),
          children: [
            Text('More', style: theme.textTheme.displayMedium),
            const SizedBox(height: AppSpacing.xxl),

            // Quick Links
            _SectionTitle(title: 'Quick Links', isDark: isDark),
            _SettingsTile(
              icon: Icons.rocket_launch_rounded,
              iconColor: AppColors.accent,
              title: 'Build Real Projects',
              subtitle: 'Hands-on project walkthroughs',
              isDark: isDark,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ProjectsScreen())),
            ),
            _SettingsTile(
              icon: Icons.library_books_rounded,
              iconColor: AppColors.success,
              title: 'Resources',
              subtitle: 'Documentation, tools, and learning materials',
              isDark: isDark,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ResourcesScreen())),
            ),

            const SizedBox(height: AppSpacing.xxl),

            // Appearance
            _SectionTitle(title: 'Appearance', isDark: isDark),
            _ThemeSelector(
              currentTheme: currentTheme,
              isDark: isDark,
              onChanged: (mode) {
                ref.read(themeProvider.notifier).setTheme(mode);
              },
            ),

            const SizedBox(height: AppSpacing.xxl),

            // App
            _SectionTitle(title: 'App', isDark: isDark),
            _SettingsTile(
              icon: Icons.info_outline_rounded,
              iconColor: AppColors.primary,
              title: 'About AI Education',
              subtitle: 'Philosophy, approach, and version info',
              isDark: isDark,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AboutScreen())),
            ),
            _SettingsTile(
              icon: Icons.share_rounded,
              iconColor: AppColors.secondary,
              title: 'Share App',
              subtitle: 'Recommend to a friend',
              isDark: isDark,
              onTap: () {
                Share.share(
                  'Check out AI Education — a modern learning platform for AI and Machine Learning! 🧠',
                );
              },
            ),
            _SettingsTile(
              icon: Icons.star_outline_rounded,
              iconColor: AppColors.warning,
              title: 'Rate App',
              subtitle: 'Help us improve',
              isDark: isDark,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Coming soon!')),
                );
              },
            ),
            _SettingsTile(
              icon: Icons.system_update_outlined,
              iconColor: AppColors.info,
              title: 'Check for Updates',
              subtitle: 'You\'re on the latest version',
              isDark: isDark,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('You\'re running the latest version!')),
                );
              },
            ),

            const SizedBox(height: AppSpacing.xxl),

            // Privacy
            _SectionTitle(title: 'Privacy', isDark: isDark),
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                color: AppColors.success.withValues(alpha: isDark ? 0.08 : 0.05),
                border: Border(
                  left: const BorderSide(color: AppColors.success, width: 3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.shield_outlined,
                          size: 18, color: AppColors.success),
                      const SizedBox(width: 8),
                      Text(
                        'Privacy First',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(color: AppColors.success),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'This app doesn\'t collect, store, or transmit any personal data. No analytics, no tracking, no cloud storage. All your progress, bookmarks, and settings are stored locally on your device and never leave it.',
                    style: theme.textTheme.bodySmall?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _SettingsTile(
              icon: Icons.privacy_tip_rounded,
              iconColor: AppColors.success,
              title: 'Privacy Policy',
              subtitle: 'Read our policy and SDK disclosures',
              isDark: isDark,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final bool isDark;

  const _SectionTitle({required this.title, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool isDark;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            border: Border.all(
              color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 19),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    Text(subtitle, style: theme.textTheme.labelSmall),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: isDark
                    ? AppColors.darkTextTertiary
                    : AppColors.lightTextTertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeSelector extends StatelessWidget {
  final AppThemeMode currentTheme;
  final bool isDark;
  final void Function(AppThemeMode) onChanged;

  const _ThemeSelector({
    required this.currentTheme,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    final options = [
      (AppThemeMode.system, Icons.brightness_auto_rounded, 'System'),
      (AppThemeMode.light, Icons.light_mode_rounded, 'Light'),
      (AppThemeMode.dark, Icons.dark_mode_rounded, 'Dark'),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
          width: 0.5,
        ),
      ),
      child: Row(
        children: options.map((opt) {
          final isSelected = opt.$1 == currentTheme;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(opt.$1),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusSm),
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.12)
                      : Colors.transparent,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      opt.$2,
                      size: 18,
                      color: isSelected
                          ? AppColors.primary
                          : (isDark
                              ? AppColors.darkTextTertiary
                              : AppColors.lightTextTertiary),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      opt.$3,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected
                            ? AppColors.primary
                            : (isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
