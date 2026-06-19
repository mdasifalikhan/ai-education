import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('About', style: theme.textTheme.titleMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo & branding
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primary, AppColors.secondary],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.psychology_rounded,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'AI Education',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Version 1.0.0',
                    style: theme.textTheme.labelMedium,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xxxl),

            // Philosophy
            _AboutSection(
              isDark: isDark,
              icon: Icons.auto_awesome_rounded,
              iconColor: AppColors.primary,
              title: 'Our Philosophy',
              content:
                  'AI Education exists because learning AI shouldn\'t feel overwhelming. Too many resources are either too theoretical (heavy math, no practical value) or too shallow (copy-paste tutorials that don\'t teach understanding).\n\nWe believe in the middle path: practical concepts explained clearly, with real-world context and working code. Every lesson is written to answer "why does this matter?" before diving into "how does this work?"',
            ),

            const SizedBox(height: AppSpacing.lg),

            _AboutSection(
              isDark: isDark,
              icon: Icons.school_rounded,
              iconColor: AppColors.accent,
              title: 'Our Approach',
              content:
                  'We follow a structured learning path — each concept builds on the previous one. No jumping ahead to neural networks before understanding data preprocessing.\n\nEvery lesson includes:\n• Clear, human-written explanations\n• Working code examples you can run\n• Real-world context and applications\n• Common mistakes to avoid\n• Best practices from industry practitioners',
            ),

            const SizedBox(height: AppSpacing.lg),

            _AboutSection(
              isDark: isDark,
              icon: Icons.shield_rounded,
              iconColor: AppColors.success,
              title: 'Privacy by Design',
              content:
                  'This app was built with privacy as a first principle, not an afterthought. There are no accounts, no analytics, no tracking, and no cloud storage. Your data stays on your device.\n\nWe believe educational tools should respect their users. You shouldn\'t have to trade your privacy for knowledge.',
            ),

            const SizedBox(height: AppSpacing.lg),

            _AboutSection(
              isDark: isDark,
              icon: Icons.favorite_rounded,
              iconColor: AppColors.error,
              title: 'Built with Care',
              content:
                  'Every piece of content in this app was crafted with a focus on clarity and practical value. We\'re learners too, and we built the app we wished existed when we were starting our AI journey.\n\nIf this app helps even one person understand AI better, it was worth building.',
            ),

            const SizedBox(height: AppSpacing.huge),
          ],
        ),
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String content;

  const _AboutSection({
    required this.isDark,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              const SizedBox(width: AppSpacing.md),
              Text(title, style: theme.textTheme.headlineSmall),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            content,
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.65,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
