import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/content/interview_data.dart';
import '../../data/models/models.dart';

class InterviewScreen extends StatefulWidget {
  const InterviewScreen({super.key});

  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends State<InterviewScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _difficulties = ['All', 'Beginner', 'Intermediate', 'Advanced'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _difficulties.length, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final selectedDifficulty = _difficulties[_tabController.index];
    final questions = selectedDifficulty == 'All'
        ? allInterviewQuestions
        : getInterviewsByDifficulty(selectedDifficulty);

    return Scaffold(
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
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
                    Text('Interview Prep',
                        style: theme.textTheme.displayMedium),
                    const SizedBox(height: 4),
                    Text(
                      '${allInterviewQuestions.length} questions to prepare you for AI interviews',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: TabBar(
                controller: _tabController,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelColor: AppColors.primary,
                unselectedLabelColor: isDark
                    ? AppColors.darkTextTertiary
                    : AppColors.lightTextTertiary,
                labelStyle: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600),
                unselectedLabelStyle: const TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w500),
                indicatorColor: AppColors.primary,
                indicatorWeight: 2,
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenPadding),
                tabs: _difficulties
                    .map((d) => Tab(text: d))
                    .toList(),
              ),
            ),
          ],
          body: ListView.builder(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenPadding,
              AppSpacing.lg,
              AppSpacing.screenPadding,
              AppSpacing.massive,
            ),
            itemCount: questions.length,
            itemBuilder: (context, index) {
              return _InterviewCard(
                question: questions[index],
                isDark: isDark,
                index: index,
              );
            },
          ),
        ),
      ),
    );
  }
}

class _InterviewCard extends StatefulWidget {
  final InterviewQuestion question;
  final bool isDark;
  final int index;

  const _InterviewCard({
    required this.question,
    required this.isDark,
    required this.index,
  });

  @override
  State<_InterviewCard> createState() => _InterviewCardState();
}

class _InterviewCardState extends State<_InterviewCard> {
  bool _showAnswer = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final q = widget.question;

    Color diffColor;
    switch (q.difficulty) {
      case 'Beginner':
        diffColor = AppColors.success;
        break;
      case 'Intermediate':
        diffColor = AppColors.warning;
        break;
      case 'Advanced':
        diffColor = AppColors.error;
        break;
      default:
        diffColor = AppColors.info;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          color: widget.isDark ? AppColors.darkCard : AppColors.lightCard,
          border: Border.all(
            color: _showAnswer
                ? AppColors.primary.withValues(alpha: 0.3)
                : (widget.isDark
                    ? AppColors.darkDivider
                    : AppColors.lightDivider),
            width: 0.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Question
            InkWell(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              onTap: () => setState(() => _showAnswer = !_showAnswer),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      margin: const EdgeInsets.only(top: 2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: diffColor.withValues(alpha: 0.12),
                      ),
                      child: Center(
                        child: Text(
                          '${widget.index + 1}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: diffColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            q.question,
                            style: theme.textTheme.titleLarge
                                ?.copyWith(height: 1.4),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: diffColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  q.difficulty,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: diffColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              Text(
                                q.category,
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: _showAnswer ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: widget.isDark
                            ? AppColors.darkTextTertiary
                            : AppColors.lightTextTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Answer
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity, height: 0),
              secondChild: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(
                      color: widget.isDark
                          ? AppColors.darkDivider
                          : AppColors.lightDivider,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Answer',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      q.answer,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.65,
                        color: widget.isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                    if (q.tips.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.lg),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm),
                          color: AppColors.accent.withValues(alpha: 0.08),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.tips_and_updates_outlined,
                                    size: 16, color: AppColors.accent),
                                const SizedBox(width: 6),
                                Text(
                                  'Interview Tips',
                                  style: theme.textTheme.titleMedium
                                      ?.copyWith(color: AppColors.accent),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            ...q.tips.map((tip) => Padding(
                                  padding: const EdgeInsets.only(
                                      bottom: AppSpacing.xs),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text('• ',
                                          style: TextStyle(
                                              color: AppColors.accent)),
                                      Expanded(
                                        child: Text(
                                          tip,
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(height: 1.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                )),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              crossFadeState: _showAnswer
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
