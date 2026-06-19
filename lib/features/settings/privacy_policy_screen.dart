import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          children: [
            Text(
              'Privacy Policy',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Last Updated: June 2026',
              style: theme.textTheme.labelMedium?.copyWith(
                color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            _buildSection(
              theme,
              title: '1. Introduction',
              content: 'Welcome to AI Education. We are committed to protecting your privacy. This Privacy Policy explains our practices regarding the information collected when you use our mobile application.',
            ),
            _buildSection(
              theme,
              title: '2. Offline & Privacy-First Philosophy',
              content: 'AI Education is designed to be a fully offline-capable learning application. We do not require account creation, logins, or cloud synchronization. All of your learning progress, bookmarked lessons, quiz scores, and app preferences remain stored entirely on your device and are never sent to any remote server.',
            ),
            _buildSection(
              theme,
              title: '3. Advertisements & Third-Party SDKs',
              content: 'To support the development of this educational resource, this application integrates the Google Mobile Ads (AdMob) SDK to display advertisements. AdMob may process certain data, such as:\n\n'
                  '• Device identifiers (e.g., Android Advertising ID or iOS IDFA)\n'
                  '• IP address (used for general location estimation)\n'
                  '• App diagnostic and usage data (for ad performance reporting)\n\n'
                  'No personal identifiers, name, email address, or phone number are collected or shared by the application developer.',
            ),
            _buildSection(
              theme,
              title: '4. Local Storage',
              content: 'This application utilizes local device storage (Shared Preferences) to store your personal bookmarks, learning module completion progress, and theme choices. You can wipe this local data at any time by clearing the application cache or uninstalling the app.',
            ),
            _buildSection(
              theme,
              title: '5. Children\'s Privacy',
              content: 'Since our application does not collect any personal data, it complies with privacy laws protecting children. We do not knowingly collect or request personal information from children under 13.',
            ),
            _buildSection(
              theme,
              title: '6. Changes to this Privacy Policy',
              content: 'We may update our Privacy Policy from time to time. Any changes will be posted on this page with an updated "Last Updated" date.',
            ),
            _buildSection(
              theme,
              title: '7. Contact Us',
              content: 'If you have any questions or suggestions about this Privacy Policy, do not hesitate to contact us at:\n\n'
                  'Email: asifalikhan@programmer.net',
            ),
            const SizedBox(height: AppSpacing.massive),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(ThemeData theme, {required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            content,
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
