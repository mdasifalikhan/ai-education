import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/code_block.dart';
import '../../data/content/modules_data.dart';
import '../../data/models/models.dart';
import '../../providers/bookmark_provider.dart';
import '../../providers/progress_provider.dart';
import '../../providers/recently_viewed_provider.dart';

class LessonDetailScreen extends ConsumerStatefulWidget {
  final Lesson lesson;

  const LessonDetailScreen({super.key, required this.lesson});

  @override
  ConsumerState<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends ConsumerState<LessonDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Record as recently viewed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(recentlyViewedProvider.notifier).addLesson(widget.lesson.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bookmarks = ref.watch(bookmarkProvider);
    final isBookmarked = bookmarks.contains(widget.lesson.id);
    final progress = ref.watch(progressProvider);
    final module = findModuleForLesson(widget.lesson.id);
    final isCompleted = module != null &&
        (progress[module.id]?.contains(widget.lesson.id) ?? false);

    // Find next lesson
    Lesson? nextLesson;
    if (module != null) {
      final idx =
          module.lessons.indexWhere((l) => l.id == widget.lesson.id);
      if (idx >= 0 && idx < module.lessons.length - 1) {
        nextLesson = module.lessons[idx + 1];
      }
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App bar
          SliverAppBar(
            pinned: true,
            expandedHeight: 0,
            title: Text(
              module?.title ?? '',
              style: theme.textTheme.titleMedium,
            ),
            actions: [
              IconButton(
                icon: Icon(
                  isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: isBookmarked ? AppColors.warning : null,
                ),
                onPressed: () {
                  ref
                      .read(bookmarkProvider.notifier)
                      .toggle(widget.lesson.id);
                },
              ),
            ],
          ),

          // Lesson header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.md,
                AppSpacing.screenPadding,
                AppSpacing.xxl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.lesson.title,
                    style: theme.textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.schedule_rounded,
                          size: 14,
                          color: isDark
                              ? AppColors.darkTextTertiary
                              : AppColors.lightTextTertiary),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.lesson.estimatedMinutes} min read',
                        style: theme.textTheme.labelSmall,
                      ),
                      if (isCompleted) ...[
                        const SizedBox(width: AppSpacing.md),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.success.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.check_circle_rounded,
                                  size: 12, color: AppColors.success),
                              SizedBox(width: 4),
                              Text(
                                'Completed',
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.success),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Content sections
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final section = widget.lesson.sections[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenPadding,
                  ),
                  child: _buildSection(theme, isDark, section),
                );
              },
              childCount: widget.lesson.sections.length,
            ),
          ),

          // Bottom actions
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.xxl),
                  Divider(
                    color: isDark
                        ? AppColors.darkDivider
                        : AppColors.lightDivider,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  // Mark complete button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (module == null) return;
                        if (isCompleted) {
                          ref
                              .read(progressProvider.notifier)
                              .markIncomplete(module.id, widget.lesson.id);
                        } else {
                          ref
                              .read(progressProvider.notifier)
                              .markComplete(module.id, widget.lesson.id);
                        }
                      },
                      icon: Icon(
                        isCompleted
                            ? Icons.replay_rounded
                            : Icons.check_circle_outline_rounded,
                        size: 20,
                      ),
                      label: Text(isCompleted
                          ? 'Mark as Incomplete'
                          : 'Mark as Complete'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isCompleted
                            ? (isDark
                                ? AppColors.darkCardElevated
                                : AppColors.lightCardElevated)
                            : AppColors.primary,
                        foregroundColor:
                            isCompleted ? theme.textTheme.bodyMedium?.color : Colors.white,
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                      ),
                    ),
                  ),
                  // Next lesson
                  if (nextLesson != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  LessonDetailScreen(lesson: nextLesson!),
                            ),
                          );
                        },
                        icon: const Icon(
                            Icons.arrow_forward_rounded, size: 20),
                        label: Text('Next: ${nextLesson.title}'),
                        style: OutlinedButton.styleFrom(
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                          ),
                          side: BorderSide(
                            color: AppColors.primary.withValues(alpha: 0.4),
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.huge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(ThemeData theme, bool isDark, ContentSection section) {
    switch (section.type) {
      case 'heading':
        return Padding(
          padding:
              const EdgeInsets.only(top: AppSpacing.xxl, bottom: AppSpacing.sm),
          child: Text(section.content, style: theme.textTheme.headlineMedium),
        );

      case 'text':
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Text(
            section.content,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.7,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        );

      case 'code':
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: CodeBlock(
            code: section.content,
            language: section.language ?? 'python',
          ),
        );

      case 'list':
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: (section.items ?? []).map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark
                              ? AppColors.darkTextTertiary
                              : AppColors.lightTextTertiary,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        item,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.6,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        );

      case 'tip':
      case 'bestPractice':
        return _buildCalloutCard(
          theme,
          isDark,
          icon: Icons.lightbulb_outline_rounded,
          color: AppColors.success,
          title: section.title ?? 'Tip',
          content: section.content,
        );

      case 'warning':
        return _buildCalloutCard(
          theme,
          isDark,
          icon: Icons.warning_amber_rounded,
          color: AppColors.warning,
          title: section.title ?? 'Warning',
          content: section.content,
        );

      case 'commonMistake':
        return _buildCalloutCard(
          theme,
          isDark,
          icon: Icons.error_outline_rounded,
          color: AppColors.error,
          title: section.title ?? 'Common Mistake',
          content: section.content,
        );

      default:
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Text(section.content, style: theme.textTheme.bodyMedium),
        );
    }
  }

  Widget _buildCalloutCard(
    ThemeData theme,
    bool isDark, {
    required IconData icon,
    required Color color,
    required String title,
    required String content,
  }) {
    return Padding(
      padding:
          const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.lg),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          color: color.withValues(alpha: isDark ? 0.1 : 0.06),
          border: Border(
            left: BorderSide(color: color, width: 3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: color),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(color: color),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              content,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
