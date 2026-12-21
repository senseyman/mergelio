import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme.dart';
import '../../core/tokens.dart';
import '../../domain/git/insights.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/insights.dart';
import '../../state/settings_controller.dart';
import '../common/dialogs.dart';
import '../graph/commit_columns.dart';

Future<void> showRepoInsights(BuildContext context, String repoPath) =>
    showAppModal<void>(
      context: context,
      title: AppLocalizations.of(context).insTitle,
      icon: Icons.insights_outlined,
      width: 820,
      body: RepoInsightsPanel(repoPath: repoPath),
    );

/// How many contributors or files show before "show all".
const _folded = 10;

/// Who worked on a repository, when, and on which files — for a period of its
/// history and, when one is picked, for one person.
class RepoInsightsPanel extends ConsumerStatefulWidget {
  final String repoPath;
  const RepoInsightsPanel({super.key, required this.repoPath});

  @override
  ConsumerState<RepoInsightsPanel> createState() => _RepoInsightsPanelState();
}

class _RepoInsightsPanelState extends ConsumerState<RepoInsightsPanel> {
  var _period = InsightPeriod.all;
  String? _author;

  /// The picked author's name as it was when picked, for the filter chip in a
  /// period where they made no commits and so are not in the list.
  String? _authorName;
  var _allPeople = false;
  var _allFiles = false;

  /// What was last shown, kept on screen while the next period or author is
  /// being folded so the panel does not blank between choices.
  InsightSummary? _last;

  void _pickAuthor(String? key, [String? name]) => setState(() {
    final clear = key == null || key == _author;
    _author = clear ? null : key;
    _authorName = clear ? null : name;
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.tokens;
    final key = (repo: widget.repoPath, period: _period, author: _author);
    final async = ref.watch(insightSummaryProvider(key));
    final truncated =
        ref.watch(insightLogProvider(widget.repoPath)).valueOrNull?.truncated ??
        false;
    // A failure wins over what was shown before: the old numbers belong to a
    // different period or author than the chips now say.
    final fresh = async.hasError ? null : async.valueOrNull;
    if (fresh != null) _last = fresh;
    final summary = async.hasError ? null : fresh ?? _last;

    var authorName = _authorName;
    for (final c in summary?.contributors ?? const <ContributorStat>[]) {
      if (c.key == _author) authorName = c.name;
    }
    final controls = Wrap(
      spacing: 6,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final p in InsightPeriod.values)
          ChoiceChip(
            label: Text(
              _periodLabel(l, p),
              style: const TextStyle(fontSize: 12),
            ),
            selected: _period == p,
            onSelected: (_) => setState(() => _period = p),
          ),
        if (_author != null)
          InputChip(
            avatar: Icon(Icons.person_outline, size: 14, color: t.accent),
            label: Text(
              authorName ?? _author!,
              style: const TextStyle(fontSize: 12),
            ),
            deleteIcon: const Icon(Icons.close, size: 14),
            deleteButtonTooltipMessage: l.insShowEveryone,
            onDeleted: () => _pickAuthor(null),
          ),
      ],
    );

    if (summary == null) {
      if (async.hasError) {
        // The choices stay, so a failed period or author can be left.
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            controls,
            const SizedBox(height: 14),
            Text(
              l.insLoadFailed,
              style: TextStyle(color: t.danger, fontSize: 12.5),
            ),
            const SizedBox(height: 4),
            SelectableText(
              '${async.error}',
              style: TextStyle(color: t.textMuted, fontSize: 11.5),
            ),
            const SizedBox(height: 8),
            // Another period or author replays the same failed read, so
            // reading again has to be asked for.
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.refresh, size: 16),
                label: Text(l.insRetry),
                onPressed: () =>
                    ref.invalidate(insightLogProvider(widget.repoPath)),
              ),
            ),
          ],
        );
      }
      return const Center(
        child: SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    final numbers = NumberFormat.decimalPattern(l.localeName);

    final people = _allPeople
        ? summary.contributors
        : summary.contributors.take(_folded).toList();
    final files = _allFiles
        ? summary.files
        : summary.files.take(_folded).toList();

    final contributorsList = _Section(
      title: l.insContributors,
      children: [
        for (final c in people)
          _ShareRow(
            label: c.name,
            tooltip: c.email,
            count: c.commits,
            max: summary.contributors.first.commits,
            added: c.added,
            deleted: c.deleted,
            numbers: numbers,
            selected: c.key == _author,
            onTap: () => _pickAuthor(c.key, c.name),
            semanticsHint: l.insOnlyAuthor,
          ),
        if (summary.contributors.length > _folded)
          _FoldButton(
            expanded: _allPeople,
            total: summary.contributors.length,
            onPressed: () => setState(() => _allPeople = !_allPeople),
          ),
      ],
    );

    final filesList = _Section(
      title: l.insFiles,
      children: [
        for (final f in files)
          _ShareRow(
            label: f.path,
            tooltip: f.path,
            mono: true,
            count: f.commits,
            max: summary.files.first.commits,
            added: f.added,
            deleted: f.deleted,
            numbers: numbers,
          ),
        if (summary.files.length > _folded)
          _FoldButton(
            expanded: _allFiles,
            total: summary.files.length,
            onPressed: () => setState(() => _allFiles = !_allFiles),
          ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        controls,
        const SizedBox(height: 10),
        // Reserved even when idle, so the content below does not jump.
        SizedBox(
          height: 2,
          child: async.isLoading ? const LinearProgressIndicator() : null,
        ),
        const SizedBox(height: 10),
        if (summary.commits == 0)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              l.insEmpty,
              textAlign: TextAlign.center,
              style: TextStyle(color: t.textMuted, fontSize: 12.5),
            ),
          )
        else ...[
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _StatTile(
                label: l.insStatCommits,
                value: Text(
                  numbers.format(summary.commits),
                  style: AppFonts.disp(size: 20, color: t.textPrimary),
                ),
              ),
              _StatTile(
                label: l.insStatContributors,
                value: Text(
                  numbers.format(
                    _author == null ? summary.contributors.length : 1,
                  ),
                  style: AppFonts.disp(size: 20, color: t.textPrimary),
                ),
              ),
              _StatTile(
                label: l.insStatLines,
                value: _LinesText(
                  added: summary.added,
                  deleted: summary.deleted,
                  numbers: numbers,
                  size: 20,
                ),
              ),
              _StatTile(
                label: l.insStatFiles,
                value: Text(
                  numbers.format(summary.filesTouched),
                  style: AppFonts.disp(size: 20, color: t.textPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              Text(
                l.insActivity,
                style: TextStyle(
                  color: t.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(switch (summary.step) {
                ActivityStep.week => l.insPerWeek,
                ActivityStep.month => l.insPerMonth,
                ActivityStep.year => l.insPerYear,
              }, style: TextStyle(color: t.textFaint, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          ActivityChart(
            buckets: summary.activity,
            step: summary.step,
            dateFormat: ref.watch(settingsProvider.select((s) => s.dateFormat)),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, box) => box.maxWidth >= 640
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: contributorsList),
                      const SizedBox(width: 20),
                      Expanded(child: filesList),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      contributorsList,
                      const SizedBox(height: 18),
                      filesList,
                    ],
                  ),
          ),
        ],
        const SizedBox(height: 16),
        if (truncated)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              l.insTruncated(numbers.format(InsightsReader.defaultLimit)),
              style: TextStyle(color: t.warning, fontSize: 11.5),
            ),
          ),
        Text(l.insFootnote, style: TextStyle(color: t.textFaint, fontSize: 11)),
      ],
    );
  }
}

String _periodLabel(AppLocalizations l, InsightPeriod p) => switch (p) {
  InsightPeriod.all => l.insPeriodAll,
  InsightPeriod.year => l.insPeriodYear,
  InsightPeriod.quarter => l.insPeriodQuarter,
  InsightPeriod.month => l.insPeriodMonth,
};

class _StatTile extends StatelessWidget {
  final String label;
  final Widget value;
  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      constraints: const BoxConstraints(minWidth: 140),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(t.rCard),
        border: Border.all(color: t.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: TextStyle(color: t.textFaint, fontSize: 11)),
          const SizedBox(height: 2),
          value,
        ],
      ),
    );
  }
}

/// `+added −deleted`, the signs carrying the meaning so the colour is not
/// alone in telling them apart.
class _LinesText extends StatelessWidget {
  final int added;
  final int deleted;
  final NumberFormat numbers;
  final double size;
  const _LinesText({
    required this.added,
    required this.deleted,
    required this.numbers,
    this.size = 11.5,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final style = size > 14
        ? AppFonts.disp(size: size)
        : AppFonts.mns(size: size);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '+${numbers.format(added)}',
            style: style.copyWith(color: t.success),
          ),
          TextSpan(text: ' ', style: style),
          TextSpan(
            text: '−${numbers.format(deleted)}',
            style: style.copyWith(color: t.danger),
          ),
        ],
      ),
      maxLines: 1,
      softWrap: false,
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            color: t.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        ...children,
      ],
    );
  }
}

class _FoldButton extends StatelessWidget {
  final bool expanded;
  final int total;
  final VoidCallback onPressed;
  const _FoldButton({
    required this.expanded,
    required this.total,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          expanded ? l.insShowFewer : l.insShowAll(total),
          style: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}

/// One contributor or file: its name and commit count, then a bar of its
/// share against the busiest one and the lines it changed. Two lines rather
/// than one so a long name or path never fights the numbers for width.
class _ShareRow extends StatelessWidget {
  final String label;
  final String tooltip;
  final bool mono;
  final int count;
  final int max;
  final int added;
  final int deleted;
  final NumberFormat numbers;
  final bool selected;
  final VoidCallback? onTap;
  final String? semanticsHint;

  const _ShareRow({
    required this.label,
    required this.tooltip,
    this.mono = false,
    required this.count,
    required this.max,
    required this.added,
    required this.deleted,
    required this.numbers,
    this.selected = false,
    this.onTap,
    this.semanticsHint,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final share = max == 0 ? 0.0 : count / max;
    final body = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Tooltip(
                  message: tooltip,
                  waitDuration: const Duration(milliseconds: 600),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: mono
                        ? AppFonts.mns(size: 12, color: t.textPrimary)
                        : TextStyle(color: t.textPrimary, fontSize: 12.5),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                l.insCommitCount(count),
                style: TextStyle(color: t.textMuted, fontSize: 11.5),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) => Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      height: 4,
                      width: math.max(2, box.maxWidth * share),
                      decoration: BoxDecoration(
                        color: t.accent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              _LinesText(added: added, deleted: deleted, numbers: numbers),
            ],
          ),
        ],
      ),
    );
    final tap = onTap;
    if (tap == null) return body;
    return Semantics(
      button: true,
      selected: selected,
      hint: semanticsHint,
      child: Material(
        color: selected ? t.active : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: tap,
          child: body,
        ),
      ),
    );
  }
}

/// Commits per week or month as one bar each, oldest on the left. One series,
/// so one colour and no legend; hovering a bar names its period and count.
class ActivityChart extends StatefulWidget {
  final List<ActivityBucket> buckets;
  final ActivityStep step;

  /// The user's date format, for week starts.
  final String dateFormat;
  final double height;
  const ActivityChart({
    super.key,
    required this.buckets,
    required this.step,
    this.dateFormat = 'medium',
    this.height = 120,
  });

  @override
  State<ActivityChart> createState() => _ActivityChartState();
}

class _ActivityChartState extends State<ActivityChart> {
  int? _hover;

  String _periodName(BuildContext context, DateTime start) {
    final l = AppLocalizations.of(context);
    if (widget.step == ActivityStep.year) return '${start.year}';
    if (widget.step == ActivityStep.month) {
      try {
        return DateFormat.yMMM(l.localeName).format(start);
      } catch (_) {
        return '${start.year}-${start.month.toString().padLeft(2, '0')}';
      }
    }
    return l.insWeekOf(_day(context, start));
  }

  String _day(BuildContext context, DateTime d) =>
      formatCommitDate(d, format: widget.dateFormat);

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final buckets = widget.buckets;
    final peak = buckets.fold<int>(0, (m, b) => math.max(m, b.commits));
    final total = buckets.fold<int>(0, (n, b) => n + b.commits);
    final faint = TextStyle(color: t.textFaint, fontSize: 10.5);

    return Semantics(
      label: '${l.insActivity}: ${l.insCommitCount(total)}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: widget.height,
            child: LayoutBuilder(
              builder: (context, box) {
                final width = box.maxWidth;
                final n = buckets.length;
                final slot = n == 0 ? width : width / n;
                final hover = _hover;
                return MouseRegion(
                  onHover: (e) {
                    if (n == 0) return;
                    final i = (e.localPosition.dx / slot).floor().clamp(
                      0,
                      n - 1,
                    );
                    if (i != _hover) setState(() => _hover = i);
                  },
                  onExit: (_) => setState(() => _hover = null),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _BarsPainter(
                            buckets: buckets,
                            peak: peak,
                            hover: hover,
                            bar: t.accent,
                            grid: t.border,
                            hoverBg: t.hover,
                          ),
                        ),
                      ),
                      // The scale's top, on its own gridline.
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Text('$peak', style: faint),
                      ),
                      if (hover != null && hover < n)
                        _HoverCard(
                          barLeft: slot * hover,
                          barRight: slot * (hover + 1),
                          width: width,
                          title: _periodName(context, buckets[hover].start),
                          value: l.insCommitCount(buckets[hover].commits),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 4),
          if (buckets.isNotEmpty)
            Row(
              children: [
                Expanded(
                  child: Text(
                    _axisName(context, buckets.first.start),
                    style: faint,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _axisName(context, buckets.last.start),
                    style: faint,
                    textAlign: TextAlign.end,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _axisName(BuildContext context, DateTime start) =>
      widget.step == ActivityStep.week
      ? _day(context, start)
      : _periodName(context, start);
}

/// The hovered bar's period and count, beside the bar rather than over it —
/// to its right, or its left when there is no room — and inside the chart.
class _HoverCard extends StatelessWidget {
  final double barLeft;
  final double barRight;
  final double width;
  final String title;
  final String value;
  const _HoverCard({
    required this.barLeft,
    required this.barRight,
    required this.width,
    required this.title,
    required this.value,
  });

  static const _cardWidth = 168.0;
  static const _gap = 6.0;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final right = barRight + _gap;
    final double x = right + _cardWidth <= width
        ? right
        : math.max(0.0, barLeft - _gap - _cardWidth);
    return Positioned(
      left: x,
      top: 14,
      width: math.min(_cardWidth, width),
      child: IgnorePointer(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: t.bgPanel,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: t.borderStrong),
            boxShadow: [BoxShadow(color: t.shadow, blurRadius: 8)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: t.textMuted, fontSize: 11),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: t.textPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BarsPainter extends CustomPainter {
  final List<ActivityBucket> buckets;
  final int peak;
  final int? hover;
  final Color bar;
  final Color grid;
  final Color hoverBg;

  _BarsPainter({
    required this.buckets,
    required this.peak,
    required this.hover,
    required this.bar,
    required this.grid,
    required this.hoverBg,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final n = buckets.length;
    final line = Paint()
      ..color = grid
      ..strokeWidth = 1;
    // Recessive: the peak and the baseline, nothing between.
    canvas.drawLine(const Offset(0, 0.5), Offset(size.width, 0.5), line);
    canvas.drawLine(
      Offset(0, size.height - 0.5),
      Offset(size.width, size.height - 0.5),
      line,
    );
    if (n == 0 || peak == 0) return;

    final slot = size.width / n;
    // A gap between bars once they are wide enough to spare one.
    final gap = slot >= 6 ? 2.0 : (slot >= 3 ? 1.0 : 0.0);
    final barWidth = slot - gap;
    final radius = math.min(4.0, barWidth / 2);
    final fill = Paint()..color = bar;
    final h = hover;
    if (h != null && h < n) {
      canvas.drawRect(
        Rect.fromLTWH(slot * h, 0, slot, size.height),
        Paint()..color = hoverBg,
      );
    }
    for (var i = 0; i < n; i++) {
      final c = buckets[i].commits;
      if (c == 0) continue;
      final height = math.max(2.0, size.height * c / peak);
      final rect = Rect.fromLTWH(
        slot * i + gap / 2,
        size.height - height,
        barWidth,
        height,
      );
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          rect,
          topLeft: Radius.circular(radius),
          topRight: Radius.circular(radius),
        ),
        fill,
      );
    }
  }

  @override
  bool shouldRepaint(_BarsPainter old) =>
      old.buckets != buckets ||
      old.peak != peak ||
      old.hover != hover ||
      old.bar != bar ||
      old.grid != grid ||
      old.hoverBg != hoverBg;
}
