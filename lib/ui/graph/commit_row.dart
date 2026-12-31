import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../core/tokens.dart';
import '../../domain/git/bisect.dart';
import '../../domain/git/models.dart';
import '../../l10n/gen/app_localizations.dart';
import '../common/branch_drag_chip.dart';
import 'commit_columns.dart';
import 'graph_rail.dart';
import 'rail_metrics.dart';
import 'ref_pill.dart';
import '../../domain/forge/models.dart';

/// Single-line natural width a string would take in [style], used only to
/// weight how much a meta field shrinks relative to its siblings — not to
/// actually size or place it.
double _naturalTextWidth(String text, TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    maxLines: 1,
  )..layout();
  return painter.width;
}

/// One graph row: an optional branch-name gutter, the painted rail cell, then
/// avatar · message · signed badge · tag pills, with a meta line
/// (author/date/sha, each toggleable) in the two-line layout. Compact mode
/// collapses to a single line.
class CommitRow extends StatelessWidget {
  final Commit commit;
  final List<String> branchLabels;

  /// True only on the top row of a contiguous branch segment, so the gutter
  /// prints the branch name once instead of repeating it down the column.
  final bool showBranchLabel;
  final RailMetrics metrics;
  final int maxLane;
  final Map<String, bool> cols;
  final bool selected;
  final String dateFormat;

  /// `stash@{N}` label when this row is a stash commit, null otherwise. Drives
  /// the distinct rail node and the pill next to the commit message.
  final String? stashLabel;

  /// Bisect verdict for this commit, or null when it has none. Drives both
  /// the rail node's colour tint and the text pill next to the commit
  /// message — the pill is what actually carries the verdict for anyone
  /// who cannot distinguish it by colour.
  final BisectKind? bisectKind;

  /// What the commit's CI came to, when it is known; null shows no badge.
  final ChecksOverall? ciState;

  /// Search state: a matched row highlights, a non-match dims. Both null when
  /// no search is active.
  final bool? searchMatch;
  final VoidCallback onTap;

  /// Double-click on a branch chip in the left gutter: called with the
  /// chip's label so the caller can resolve and switch to it. Null disables
  /// the gesture (the chip renders plain).
  final void Function(String label)? onBranchActivated;

  /// Whether the chip labelled [chip] takes a dragged branch [source]. Null
  /// makes chips no drop target, leaving the drop to the row around them.
  final bool Function(String source, String chip)? acceptsBranchDrop;

  /// A branch [source] dropped on the chip labelled [chip] at [at].
  final void Function(String source, String chip, Offset at)? onBranchDropped;

  const CommitRow({
    super.key,
    required this.commit,
    required this.branchLabels,
    this.showBranchLabel = false,
    required this.metrics,
    required this.maxLane,
    required this.cols,
    required this.selected,
    this.dateFormat = 'medium',
    this.stashLabel,
    this.bisectKind,
    this.ciState,
    this.searchMatch,
    required this.onTap,
    this.onBranchActivated,
    this.acceptsBranchDrop,
    this.onBranchDropped,
  });

  bool _on(String id) => cols[id] ?? true;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final c = commit;
    final compact = metrics.compact;
    final dim = searchMatch == false;
    final highlight = searchMatch == true;
    final nl = c.message.indexOf('\n');
    final firstLine = nl < 0 ? c.message : c.message.substring(0, nl);

    return Semantics(
      button: true,
      selected: selected,
      label: l.a11yCommitRow(c.shortSha, c.author, firstLine),
      child: InkWell(
        onTap: onTap,
        hoverColor: t.hover,
        child: Opacity(
          opacity: dim ? 0.35 : 1,
          child: Container(
            height: metrics.rowHeight,
            // Selection always wins so the flown-to match is distinguishable;
            // other matches get a lighter tint.
            color: selected
                ? t.active
                : (highlight
                      ? t.accent.withValues(alpha: 0.12)
                      : (stashLabel != null
                            ? stashNodeColor.withValues(alpha: 0.09)
                            : null)),
            child: Row(
              children: [
                if (_on('branch')) _branchColumn(t, c),
                // Clip so a graph wider than the (user-set) rail width is
                // hidden rather than bleeding into the commit details.
                ClipRect(
                  child: SizedBox(
                    width: metrics.railWidth(maxLane),
                    child: CustomPaint(
                      size: Size(metrics.railWidth(maxLane), metrics.rowHeight),
                      painter: GraphRailPainter(
                        c: c,
                        m: metrics,
                        palette: t.branchPalette,
                        nodeFill: t.bgApp,
                        stash: stashLabel != null,
                        bisectTint: bisectKind == null
                            ? null
                            : bisectVerdictColor(bisectKind!, t),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _Avatar(commit: c, size: compact ? 18 : 24),
                const SizedBox(width: 10),
                Expanded(
                  child: compact ? _singleLine(t, l, c) : _twoLines(t, l, c),
                ),
                const SizedBox(width: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _twoLines(AppTokens t, AppLocalizations l, Commit c) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [_titleLine(t, l, c), const SizedBox(height: 3), _metaLine(t, c)],
  );

  Widget _singleLine(
    AppTokens t,
    AppLocalizations l,
    Commit c,
  ) => LayoutBuilder(
    builder: (context, constraints) {
      // An even flex split caps the meta line at half the row no matter what
      // it actually needs, so the message ellipsizes early on a wide row
      // while empty space sits beside it. Letting the meta line size itself
      // and only capping it (rather than granting it a fixed share) gives the
      // message everything the meta line does not need, while still bounding
      // the meta line so a long author or date cannot push the message to
      // nothing on a narrow row.
      final metaCap = constraints.hasBoundedWidth
          ? constraints.maxWidth * 0.5
          : double.infinity;
      return Row(
        children: [
          Expanded(child: _titleLine(t, l, c)),
          const SizedBox(width: 10),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: metaCap),
            child: _metaLine(t, c),
          ),
        ],
      );
    },
  );

  /// Left gutter that names each branch once, at the top of its segment. Right-
  /// aligned so the name sits flush against the rail, tinted with the lane's
  /// colour and capped with a matching dot.
  Widget _branchColumn(AppTokens t, Commit c) {
    final chips = branchColumnChips(
      c,
      branchLabels,
      showBranchLabel: showBranchLabel,
    );
    if (chips.isEmpty) {
      return SizedBox(width: metrics.branchWidth);
    }
    final laneColor = t.branchColor(c.ci);
    // The HEAD marker is tinted with the success colour; branch chips take the
    // lane colour.
    Color colorFor(BranchChip chip) => chip.isHead ? t.success : laneColor;
    // Stack the chips on this commit, capped by how many fit the row; the rest
    // collapse into a '+N' chip (its tooltip lists them).
    final maxChips = (metrics.rowHeight ~/ 16).clamp(1, 5);
    final List<BranchChip> shown;
    final int overflow;
    if (chips.length <= maxChips) {
      shown = chips;
      overflow = 0;
    } else {
      shown = chips.sublist(0, maxChips - 1);
      overflow = chips.length - shown.length;
    }
    // What the '+N' chip stands for: named in its tooltip, and copyable from
    // the row's menu, which lists every branch on the row whether its chip is
    // shown or collapsed.
    final hidden = [for (final h in chips.skip(shown.length)) h.name];
    return SizedBox(
      width: metrics.branchWidth,
      child: Padding(
        padding: const EdgeInsets.only(left: 8, right: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final chip in shown)
              _labelDropTarget(
                t,
                chip.name,
                chip.isHead
                    ? _branchChip(chip.name, colorFor(chip))
                    : _dragChip(chip.name, colorFor(chip)),
              ),
            if (overflow > 0)
              Tooltip(
                message: hidden.join('\n'),
                child: _branchChip('+$overflow', t.textFaint, dot: false),
              ),
          ],
        ),
      ),
    );
  }

  /// A branch chip that can be dragged onto another row to open the branch
  /// drop menu. A drag only starts once the pointer moves, so double-click
  /// still switches to the branch.
  Widget _dragChip(String name, Color color) => Draggable<String>(
    data: name,
    dragAnchorStrategy: pointerDragAnchorStrategy,
    feedback: BranchDragChip(label: name),
    childWhenDragging: Opacity(opacity: 0.4, child: _branchChip(name, color)),
    child: GestureDetector(
      onDoubleTap: onBranchActivated == null
          ? null
          : () => onBranchActivated!(name),
      child: _branchChip(name, color),
    ),
  );

  /// Makes the label [name] the drop target for a branch let go over it, as a
  /// drop on the label rather than on the row around it. The label claims
  /// every branch drag, even one it refuses: Flutter hands a refused drop to
  /// the next target under the pointer, which would turn a drop on a label
  /// into a drop on the row's commit.
  Widget _labelDropTarget(AppTokens t, String name, Widget child) {
    final accepts = acceptsBranchDrop;
    if (accepts == null) return child;
    return DragTarget<String>(
      onWillAcceptWithDetails: (_) => true,
      onAcceptWithDetails: (d) {
        if (accepts(d.data, name)) {
          onBranchDropped?.call(d.data, name, d.offset);
        }
      },
      builder: (ctx, candidates, _) {
        final source = candidates.firstOrNull;
        final lit = source != null && accepts(source, name);
        // A pill around the label, set apart from the whole-row wash of a
        // commit drop. Drawn past the label's edges rather than padding it,
        // so marking a label never moves the labels stacked around it. The
        // Stack is kept when unlit so the label's own drag and double-click
        // state survive a hover coming and going.
        return Stack(
          clipBehavior: Clip.none,
          children: [
            if (lit)
              Positioned(
                left: -4,
                right: -3,
                top: -2,
                bottom: -2,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: t.accent.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: t.accent),
                  ),
                ),
              ),
            child,
          ],
        );
      },
    );
  }

  /// One right-aligned branch chip: ellipsized name flush to the rail, capped
  /// with a matching dot (omitted for the '+N' overflow chip).
  Widget _branchChip(String name, Color color, {bool dot = true}) => Row(
    mainAxisSize: MainAxisSize.max,
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      Flexible(
        child: Text(
          name,
          textAlign: TextAlign.end,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      if (dot)
        Container(
          width: 6,
          height: 6,
          margin: const EdgeInsets.only(left: 5),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
    ],
  );

  Widget _titleLine(AppTokens t, AppLocalizations l, Commit c) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Flexible(
        child: Text(
          c.message,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: t.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      if (stashLabel != null)
        Container(
          margin: const EdgeInsets.only(left: 6),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
          decoration: BoxDecoration(
            border: Border.all(color: stashNodeColor.withValues(alpha: 0.6)),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.inventory_2_outlined, size: 10, color: stashNodeColor),
              const SizedBox(width: 3),
              Text(
                stashLabel!,
                style: TextStyle(
                  color: stashNodeColor,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      if (bisectKind != null) _bisectPill(t, l, bisectKind!),
      ?_ciBadge(t, l),
      // Branch heads and the HEAD marker live in the left column now; only tags
      // stay inline since they mark a specific commit, not a whole strand.
      for (final r in c.refs)
        if (r.kind == RefKind.tag) RefPill(gitRef: r),
    ],
  );

  /// A small icon for the commit's CI, saying in words what it means for
  /// anyone who cannot tell the colours apart, or does not know the icons.
  Widget? _ciBadge(AppTokens t, AppLocalizations l) {
    final (icon, color, label) = switch (ciState) {
      ChecksOverall.failure => (Icons.cancel, t.danger, l.ciBadgeFailed),
      ChecksOverall.success => (Icons.check_circle, t.success, l.ciBadgePassed),
      ChecksOverall.running => (Icons.pending, t.warning, l.ciBadgeRunning),
      ChecksOverall.mixed => (Icons.remove_circle, t.textMuted, l.ciBadgeMixed),
      ChecksOverall.none || null => (null, null, null),
    };
    if (icon == null) return null;
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: Tooltip(
        message: label,
        child: Semantics(
          label: label,
          child: Icon(icon, size: 13, color: color),
        ),
      ),
    );
  }

  /// Text pill carrying the bisect verdict in words, next to the message.
  /// This is the authoritative layer: the rail node's colour tint is only a
  /// glanceable echo of what this pill says, since a red/green verdict pair
  /// read by colour alone is invisible to the commonest form of colour
  /// vision deficiency.
  Widget _bisectPill(AppTokens t, AppLocalizations l, BisectKind kind) {
    final label = switch (kind) {
      BisectKind.bad => l.bisectPillBad,
      BisectKind.good => l.bisectPillGood,
      BisectKind.skip => l.bisectPillSkip,
    };
    final color = bisectVerdictColor(kind, t);
    return Container(
      margin: const EdgeInsets.only(left: 6),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
      decoration: BoxDecoration(
        border: Border.all(color: color.withValues(alpha: 0.6)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _metaLine(AppTokens t, Commit c) {
    final style = TextStyle(color: t.textFaint, fontSize: 11);

    // An even three-way flex split caps every field at the same share
    // regardless of what it needs: a long author ellipsizes even when the
    // date and sha aren't using their own share. Weighting each field's flex
    // by its own natural width shrinks every field by the same proportion of
    // its need instead of by the same number of pixels, so a field that
    // needs little keeps what it needs and doesn't take room from one that
    // needs more — while every field stays Flexible, so none of this can
    // ever push the row into an overflow.
    Widget field(String text, TextStyle s) => Flexible(
      flex: _naturalTextWidth(text, s).round().clamp(1, 1 << 20),
      child: Text(
        text,
        style: s,
        softWrap: false,
        overflow: TextOverflow.ellipsis,
      ),
    );

    final items = <Widget>[
      if (_on('author')) field(c.author, style),
      if (_on('date'))
        field(formatCommitDate(c.date, format: dateFormat), style),
      if (_on('sha'))
        field(
          c.shortSha,
          style.copyWith(
            fontFamily: AppFonts.mono,
            fontFamilyFallback: AppFonts.monoFallback,
            letterSpacing: 0.3,
          ),
        ),
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text('·', style: style),
            ),
          items[i],
        ],
      ],
    );
  }
}

class _Avatar extends StatelessWidget {
  final Commit commit;
  final double size;
  const _Avatar({required this.commit, required this.size});

  @override
  Widget build(BuildContext context) {
    final initial = commit.author.isEmpty
        ? '?'
        : commit.author.trim()[0].toUpperCase();
    return Tooltip(
      message: '${commit.author} <${commit.authorEmail}>',
      waitDuration: const Duration(milliseconds: 500),
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Color(commit.avatarValue),
          shape: BoxShape.circle,
        ),
        child: Text(
          initial,
          style: TextStyle(
            color: Colors.white,
            fontSize: size * 0.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
