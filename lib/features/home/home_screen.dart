import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/section_header.dart';
import '../../data/content/modules_data.dart';

import '../../providers/progress_provider.dart';
import '../../providers/recently_viewed_provider.dart';
import '../learning/lesson_detail_screen.dart';
import '../learning/module_list_screen.dart';
import '../projects/projects_screen.dart';
import '../resources/resources_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final progress = ref.watch(progressProvider);
    final recentlyViewed = ref.watch(recentlyViewedProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Greeting & Search ──
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.lg,
                  AppSpacing.screenPadding,
                  AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getGreeting(),
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Ready to learn AI?',
                      style: theme.textTheme.displayMedium,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    // Search bar
                    TextField(
                      controller: _searchController,
                      onChanged: (v) => setState(() => _searchQuery = v),
                      decoration: InputDecoration(
                        hintText: 'Search topics, lessons...',
                        prefixIcon: Icon(
                          Icons.search_rounded,
                          color: isDark
                              ? AppColors.darkTextTertiary
                              : AppColors.lightTextTertiary,
                        ),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.close_rounded, size: 20),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _searchQuery = '');
                                },
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Search Results ──
            if (_searchQuery.isNotEmpty) ...[
              _buildSearchResults(theme, isDark),
            ] else ...[
              // ── Continue Learning ──
              if (recentlyViewed.isNotEmpty) ...[
                const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap)),
                SliverToBoxAdapter(
                  child: SectionHeader(
                    title: 'Continue Learning',
                    subtitle: 'Pick up where you left off',
                  ),
                ),
                SliverToBoxAdapter(
                  child: _buildContinueLearning(
                      theme, isDark, recentlyViewed, progress),
                ),
              ],

              // ── Learning Paths ──
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap)),
              const SliverToBoxAdapter(
                child: SectionHeader(
                  title: 'Learning Paths',
                  subtitle: 'Structured modules from beginner to advanced',
                ),
              ),
              SliverToBoxAdapter(
                child: _buildModuleCarousel(theme, isDark, progress),
              ),

              // ── Quick Actions ──
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap)),
              const SliverToBoxAdapter(
                child: SectionHeader(title: 'Quick Access'),
              ),
              SliverToBoxAdapter(
                child: _buildQuickActions(theme, isDark),
              ),

              // ── Your Progress ──
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap)),
              const SliverToBoxAdapter(
                child: SectionHeader(title: 'Your Progress'),
              ),
              SliverToBoxAdapter(
                child: _buildProgressOverview(theme, isDark, progress),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.massive)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults(ThemeData theme, bool isDark) {
    final query = _searchQuery.toLowerCase();
    final matchingLessons = getAllLessons()
        .where((l) =>
            l.title.toLowerCase().contains(query) ||
            l.subtitle.toLowerCase().contains(query))
        .toList();
    final matchingModules = allModules
        .where((m) =>
            m.title.toLowerCase().contains(query) ||
            m.description.toLowerCase().contains(query))
        .toList();

    if (matchingLessons.isEmpty && matchingModules.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.huge),
          child: Column(
            children: [
              Icon(Icons.search_off_rounded,
                  size: 48,
                  color: isDark
                      ? AppColors.darkTextTertiary
                      : AppColors.lightTextTertiary),
              const SizedBox(height: AppSpacing.md),
              Text('No results found',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  )),
            ],
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index < matchingModules.length) {
            final module = matchingModules[index];
            return _SearchResultTile(
              title: module.title,
              subtitle: '${module.lessons.length} lessons • ${module.difficulty}',
              icon: module.icon,
              gradientColors: AppColors.moduleGradients[module.colorIndex],
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ModuleListScreen(),
                ),
              ),
            );
          }
          final lesson = matchingLessons[index - matchingModules.length];
          final module = findModuleForLesson(lesson.id);
          return _SearchResultTile(
            title: lesson.title,
            subtitle: module?.title ?? '',
            icon: Icons.article_outlined,
            gradientColors: module != null
                ? AppColors.moduleGradients[module.colorIndex]
                : AppColors.moduleGradients[0],
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LessonDetailScreen(lesson: lesson),
              ),
            ),
          );
        },
        childCount: matchingModules.length + matchingLessons.length,
      ),
    );
  }

  Widget _buildContinueLearning(
    ThemeData theme,
    bool isDark,
    List<String> recentlyViewed,
    Map<String, Set<String>> progress,
  ) {
    final lastLessonId = recentlyViewed.first;
    final lesson = findLessonById(lastLessonId);
    if (lesson == null) return const SizedBox.shrink();
    final module = findModuleForLesson(lastLessonId);
    if (module == null) return const SizedBox.shrink();

    final completed = progress[module.id]?.length ?? 0;
    final total = module.totalLessons;
    final pct = total > 0 ? completed / total : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => LessonDetailScreen(lesson: lesson),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.moduleGradients[module.colorIndex][0]
                    .withValues(alpha: isDark ? 0.25 : 0.12),
                AppColors.moduleGradients[module.colorIndex][1]
                    .withValues(alpha: isDark ? 0.15 : 0.06),
              ],
            ),
            border: Border.all(
              color: AppColors.moduleGradients[module.colorIndex][0]
                  .withValues(alpha: 0.2),
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  gradient: LinearGradient(
                    colors: AppColors.moduleGradients[module.colorIndex],
                  ),
                ),
                child: Icon(module.icon, color: Colors.white, size: 26),
              ),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      module.title,
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: pct,
                              backgroundColor: isDark
                                  ? Colors.white.withValues(alpha: 0.1)
                                  : Colors.black.withValues(alpha: 0.08),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColors.moduleGradients[module.colorIndex][0],
                              ),
                              minHeight: 4,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          '${(pct * 100).round()}%',
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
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

  Widget _buildModuleCarousel(
    ThemeData theme,
    bool isDark,
    Map<String, Set<String>> progress,
  ) {
    return SizedBox(
      height: 195,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
        itemCount: allModules.length,
        itemBuilder: (context, index) {
          final module = allModules[index];
          final completed = progress[module.id]?.length ?? 0;
          final total = module.totalLessons;
          final pct = total > 0 ? completed / total : 0.0;
          final colors = AppColors.moduleGradients[module.colorIndex];

          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ModuleListScreen(initialModuleId: module.id),
              ),
            ),
            child: Container(
              width: 170,
              margin: EdgeInsets.only(
                  right: index < allModules.length - 1 ? AppSpacing.md : 0),
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colors[0].withValues(alpha: isDark ? 0.3 : 0.15),
                    colors[1].withValues(alpha: isDark ? 0.15 : 0.06),
                  ],
                ),
                border: Border.all(
                  color: colors[0].withValues(alpha: isDark ? 0.25 : 0.15),
                  width: 0.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: LinearGradient(colors: colors),
                    ),
                    child: Icon(module.icon, color: Colors.white, size: 22),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    module.title,
                    style: theme.textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Text(
                    '${module.totalLessons} lessons',
                    style: theme.textTheme.labelSmall,
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      value: pct,
                      backgroundColor: isDark
                          ? Colors.white.withValues(alpha: 0.1)
                          : Colors.black.withValues(alpha: 0.08),
                      valueColor: AlwaysStoppedAnimation<Color>(colors[0]),
                      minHeight: 3,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickActions(ThemeData theme, bool isDark) {
    final actions = [
      _QuickAction('Projects', Icons.rocket_launch_rounded, AppColors.accent,
          () {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const ProjectsScreen()));
      }),
      _QuickAction('Resources', Icons.library_books_rounded, AppColors.success,
          () {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const ResourcesScreen()));
      }),
      _QuickAction(
          'Bookmarks', Icons.bookmark_rounded, AppColors.warning, () {}),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Row(
        children: actions.map((action) {
          return Expanded(
            child: GestureDetector(
              onTap: action.onTap,
              child: Container(
                margin: EdgeInsets.only(
                    right: action != actions.last ? AppSpacing.sm : 0),
                padding: const EdgeInsets.symmetric(
                    vertical: AppSpacing.lg, horizontal: AppSpacing.md),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  color: isDark ? AppColors.darkCard : AppColors.lightCard,
                  border: Border.all(
                    color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                    width: 0.5,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: action.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child:
                          Icon(action.icon, color: action.color, size: 20),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      action.label,
                      style: theme.textTheme.labelMedium,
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

  Widget _buildProgressOverview(
    ThemeData theme,
    bool isDark,
    Map<String, Set<String>> progress,
  ) {
    final totalLessons = allModules.fold<int>(0, (s, m) => s + m.totalLessons);
    final completedLessons =
        progress.values.fold<int>(0, (s, set) => s + set.length);
    final pct = totalLessons > 0 ? completedLessons / totalLessons : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          border: Border.all(
            color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 64,
              height: 64,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: pct,
                    strokeWidth: 6,
                    backgroundColor: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : Colors.black.withValues(alpha: 0.06),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    strokeCap: StrokeCap.round,
                  ),
                  Center(
                    child: Text(
                      '${(pct * 100).round()}%',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color:
                            isDark ? Colors.white : AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Overall Progress',
                      style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    '$completedLessons of $totalLessons lessons completed',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${allModules.length} modules available',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  _QuickAction(this.label, this.icon, this.color, this.onTap);
}

class _SearchResultTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _SearchResultTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenPadding,
        vertical: AppSpacing.xs,
      ),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(colors: gradientColors),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
      title: Text(title, style: theme.textTheme.titleMedium),
      subtitle: Text(subtitle, style: theme.textTheme.bodySmall),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
      onTap: onTap,
    );
  }
}
