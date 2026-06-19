import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/content/modules_data.dart';
import '../../data/models/models.dart';
import '../../providers/progress_provider.dart';
import 'lesson_detail_screen.dart';

class ModuleListScreen extends ConsumerStatefulWidget {
  final String? initialModuleId;

  const ModuleListScreen({super.key, this.initialModuleId});

  @override
  ConsumerState<ModuleListScreen> createState() => _ModuleListScreenState();
}

class _ModuleListScreenState extends ConsumerState<ModuleListScreen> {
  String _selectedDifficulty = 'All';
  String? _expandedModuleId;

  @override
  void initState() {
    super.initState();
    _expandedModuleId = widget.initialModuleId;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final progress = ref.watch(progressProvider);

    final difficulties = ['All', 'Beginner', 'Intermediate', 'Advanced'];
    final filteredModules = _selectedDifficulty == 'All'
        ? allModules
        : allModules.where((m) => m.difficulty == _selectedDifficulty).toList();

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.lg,
                  AppSpacing.screenPadding,
                  AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Learning Paths', style: theme.textTheme.displayMedium),
                    const SizedBox(height: 4),
                    Text(
                      '${allModules.length} modules • ${getAllLessons().length} lessons',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),

            // Difficulty filter chips
            SliverToBoxAdapter(
              child: SizedBox(
                height: 44,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.screenPadding),
                  itemCount: difficulties.length,
                  itemBuilder: (context, index) {
                    final d = difficulties[index];
                    final selected = d == _selectedDifficulty;
                    return Padding(
                      padding: EdgeInsets.only(
                          right:
                              index < difficulties.length - 1 ? AppSpacing.sm : 0),
                      child: FilterChip(
                        label: Text(d),
                        selected: selected,
                        onSelected: (v) =>
                            setState(() => _selectedDifficulty = d),
                        labelStyle: TextStyle(
                          color: selected
                              ? Colors.white
                              : (isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary),
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w500,
                          fontSize: 13,
                        ),
                        showCheckmark: false,
                      ),
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),

            // Module list
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final module = filteredModules[index];
                  final isExpanded = _expandedModuleId == module.id;
                  final completed = progress[module.id]?.length ?? 0;
                  final total = module.totalLessons;
                  final pct = total > 0 ? completed / total : 0.0;

                  return _ModuleCard(
                    module: module,
                    isExpanded: isExpanded,
                    progress: pct,
                    completedCount: completed,
                    isDark: isDark,
                    onToggle: () {
                      setState(() {
                        _expandedModuleId =
                            isExpanded ? null : module.id;
                      });
                    },
                    onLessonTap: (lesson) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => LessonDetailScreen(lesson: lesson),
                        ),
                      );
                    },
                    completedLessons: progress[module.id] ?? {},
                  );
                },
                childCount: filteredModules.length,
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.massive)),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final LearningModule module;
  final bool isExpanded;
  final double progress;
  final int completedCount;
  final bool isDark;
  final VoidCallback onToggle;
  final void Function(Lesson) onLessonTap;
  final Set<String> completedLessons;

  const _ModuleCard({
    required this.module,
    required this.isExpanded,
    required this.progress,
    required this.completedCount,
    required this.isDark,
    required this.onToggle,
    required this.onLessonTap,
    required this.completedLessons,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppColors.moduleGradients[module.colorIndex];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.sm,
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          border: Border.all(
            color: isExpanded
                ? colors[0].withValues(alpha: 0.4)
                : (isDark ? AppColors.darkDivider : AppColors.lightDivider),
            width: 0.5,
          ),
        ),
        child: Column(
          children: [
            // Module header
            InkWell(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              onTap: onToggle,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(colors: colors),
                      ),
                      child: Icon(module.icon, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(module.title,
                              style: theme.textTheme.titleLarge),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              _DifficultyBadge(
                                  difficulty: module.difficulty,
                                  isDark: isDark),
                              const SizedBox(width: AppSpacing.sm),
                              Text(
                                '${module.totalLessons} lessons',
                                style: theme.textTheme.labelSmall,
                              ),
                              if (completedCount > 0) ...[
                                const SizedBox(width: AppSpacing.sm),
                                Text(
                                  '• $completedCount done',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: AppColors.success,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: isDark
                            ? AppColors.darkTextTertiary
                            : AppColors.lightTextTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Progress bar
            if (!isExpanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.md),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: isDark
                        ? Colors.white.withValues(alpha: 0.06)
                        : Colors.black.withValues(alpha: 0.05),
                    valueColor: AlwaysStoppedAnimation<Color>(colors[0]),
                    minHeight: 3,
                  ),
                ),
              ),
            // Expanded lessons
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity, height: 0),
              secondChild: Column(
                children: [
                  Divider(
                    height: 0.5,
                    color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                  ),
                  ...module.lessons.asMap().entries.map((entry) {
                    final i = entry.key;
                    final lesson = entry.value;
                    final isCompleted =
                        completedLessons.contains(lesson.id);

                    return InkWell(
                      onTap: () => onLessonTap(lesson),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isCompleted
                                    ? AppColors.success.withValues(alpha: 0.15)
                                    : (isDark
                                        ? Colors.white.withValues(alpha: 0.06)
                                        : Colors.black.withValues(alpha: 0.05)),
                              ),
                              child: Center(
                                child: isCompleted
                                    ? const Icon(Icons.check_rounded,
                                        size: 16, color: AppColors.success)
                                    : Text(
                                        '${i + 1}',
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    lesson.title,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                      decoration: isCompleted
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: isCompleted
                                          ? (isDark
                                              ? AppColors.darkTextTertiary
                                              : AppColors.lightTextTertiary)
                                          : null,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    '${lesson.estimatedMinutes} min',
                                    style: theme.textTheme.labelSmall,
                                  ),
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
                    );
                  }),
                ],
              ),
              crossFadeState: isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ],
        ),
      ),
    );
  }
}

class _DifficultyBadge extends StatelessWidget {
  final String difficulty;
  final bool isDark;

  const _DifficultyBadge({required this.difficulty, required this.isDark});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (difficulty) {
      case 'Beginner':
        color = AppColors.success;
        break;
      case 'Intermediate':
        color = AppColors.warning;
        break;
      case 'Advanced':
        color = AppColors.error;
        break;
      default:
        color = AppColors.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        difficulty,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
