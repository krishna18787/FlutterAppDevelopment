import 'package:flutter/material.dart';
import 'package:my_app/src/core/formatters/app_date_formatter.dart';
import 'package:my_app/src/core/design_system/tokens/app_colors.dart';
import 'package:my_app/src/core/design_system/tokens/app_spacing.dart';
import 'package:my_app/src/core/design_system/widgets/app_surface_card.dart';
import 'package:my_app/src/l10n/generated/app_localizations.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).languageCode;
    final today = AppDateFormatter.fullDate(DateTime.now(), locale: locale);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text(l10n.homeGreeting, style: textTheme.displaySmall),
          const SizedBox(height: AppSpacing.xs),
          Text(today, style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(l10n.homeDescription, style: textTheme.bodyLarge),
          const SizedBox(height: AppSpacing.lg),
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.todayScore,
                  style: textTheme.titleMedium?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '84%',
                  style: textTheme.displayLarge?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  l10n.todayScoreDescription,
                  style: textTheme.bodyLarge?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: AppSurfaceCard(
                  child: _Metric(
                    title: l10n.focusBlocks,
                    value: '06',
                    color: AppColors.info,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: AppSurfaceCard(
                  child: _Metric(
                    title: l10n.meetings,
                    value: '03',
                    color: AppColors.coral,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          AppSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.nextUp, style: textTheme.titleLarge),
                const SizedBox(height: AppSpacing.md),
                _TimelineTile(
                  time: AppDateFormatter.shortTime(
                    DateTime.now(),
                    locale: locale,
                  ),
                  title: l10n.designCritique,
                  subtitle: l10n.designCritiqueSubtitle,
                ),
                const Divider(),
                _TimelineTile(
                  time: '11:00',
                  title: l10n.deepWorkSprint,
                  subtitle: l10n.deepWorkSprintSubtitle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.title,
    required this.value,
    required this.color,
  });

  final String title;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(value, style: textTheme.headlineLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(title, style: textTheme.bodyMedium),
      ],
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({
    required this.time,
    required this.title,
    required this.subtitle,
  });

  final String time;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 62, child: Text(time, style: textTheme.titleMedium)),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(subtitle, style: textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
