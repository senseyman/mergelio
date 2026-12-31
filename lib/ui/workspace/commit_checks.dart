import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme.dart';
import '../../core/tokens.dart';
import '../../domain/forge/ci_log.dart';
import '../../domain/forge/models.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/ci.dart';
import '../../state/feedback.dart';
import '../../state/forge.dart';
import '../common/check_state_look.dart';
import 'forge_presentation.dart';
import '../../domain/forge/forge_actions.dart';
import '../../domain/forge/forge_server.dart';
import '../common/forge_writes.dart';

/// The CI that ran for one commit: its runs and their jobs, each job opening
/// its log in the app, or its page on the forge when the forge serves no log.
/// Absent for a repository with no forge.
class CommitChecksSection extends ConsumerWidget {
  final String repoPath;
  final String sha;

  const CommitChecksSection({
    super.key,
    required this.repoPath,
    required this.sha,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final forge = ref.watch(forgeProvider(repoPath)).valueOrNull;
    if (forge == null) return const SizedBox.shrink();
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final open = ref.watch(commitChecksOpenProvider);
    final key = (repo: repoPath, sha: sha);
    // Closed, the section does not watch the runs, so nothing is read.
    final runs = open ? ref.watch(commitCiRunsProvider(key)) : null;
    final server = forge.host.server;

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () =>
                      ref.read(commitChecksOpenProvider.notifier).state = !open,
                  child: Row(
                    children: [
                      Icon(
                        open ? Icons.expand_more : Icons.chevron_right,
                        size: 14,
                        color: t.textFaint,
                      ),
                      const SizedBox(width: 2),
                      Flexible(
                        child: Text(
                          // A count only once CI has answered: zero before
                          // then would claim nothing ran.
                          switch (runs?.valueOrNull) {
                            final r? => l.rvPrChecks(
                              r.fold(0, (n, run) => n + run.jobs.length),
                            ),
                            null => l.rvPrChecksTitle,
                          },
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: t.textFaint,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Only where the forge's own CI failed: an outside app's check
              // is restarted on that app.
              if (open &&
                  (runs?.valueOrNull?.any(
                        (r) => r.jobs.any(
                          (j) => j.hasLog && j.state == CheckState.failure,
                        ),
                      ) ??
                      false))
                _RerunButton(
                  repoPath: repoPath,
                  server: server,
                  icon: Icons.replay,
                  tooltip: l.fwRerun,
                  write: (a) => a.rerunFailedChecks(sha),
                  done: (r) {
                    final forgeName = forgeServerDisplayName(server);
                    return [
                      r.started == 0
                          ? l.fwRerunNothing(forgeName)
                          : l.fwRerunDone(r.started),
                      if (r.refused > 0) l.fwRerunRefused(r.refused),
                    ].join(' · ');
                  },
                  sha: sha,
                ),
              if (open)
                IconButton(
                  tooltip: l.ciRefresh,
                  visualDensity: VisualDensity.compact,
                  iconSize: 14,
                  onPressed: () => ref.invalidate(commitCiRunsProvider(key)),
                  icon: Icon(Icons.refresh, color: t.textFaint),
                ),
            ],
          ),
          if (runs != null)
            switch (runs) {
              AsyncValue(valueOrNull: final value?) when value.isEmpty => _Note(
                l.rvPrNoChecks,
              ),
              AsyncValue(valueOrNull: final value?) => CiRunsList(
                repoPath: repoPath,
                sha: sha,
                runs: value,
              ),
              AsyncError(:final error) => _Note(
                forgePanelMessage(error, l, server),
              ),
              _ => const Padding(
                padding: EdgeInsets.all(8),
                child: Center(
                  child: SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            },
        ],
      ),
    );
  }
}

/// A commit's [runs] and their jobs, each job opening its log in the app or
/// its page on the forge. Shared by the commit details panel and a request
/// review, so CI reads the same wherever it is shown.
class CiRunsList extends StatelessWidget {
  final String repoPath;
  final String sha;
  final List<CiRun> runs;

  const CiRunsList({
    super.key,
    required this.repoPath,
    required this.sha,
    required this.runs,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final run in runs) _RunBlock(repoPath: repoPath, sha: sha, run: run),
    ],
  );
}

class _Note extends StatelessWidget {
  final String text;
  const _Note(this.text);

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Text(
      text,
      style: TextStyle(color: context.tokens.textMuted, fontSize: 12),
    ),
  );
}

/// Opens [uri] on the forge, saying so when the system would not.
Future<void> _launch(WidgetRef ref, AppLocalizations l, Uri uri) async {
  final toasts = ref.read(toastProvider.notifier);
  final opened = await ref.read(forgeLaunchUrlProvider)(uri);
  if (!opened) toasts.show(l.ciCouldNotOpen, kind: ToastKind.error);
}

/// How long a job took, as `m:ss` (or `h:mm:ss`): digits read the same in
/// every language. Null while it has not both started and finished.
String? ciDuration(CiJob job) {
  final from = job.startedAt;
  final to = job.finishedAt;
  if (from == null || to == null || to.isBefore(from)) return null;
  final d = to.difference(from);
  String two(int n) => n.toString().padLeft(2, '0');
  final h = d.inHours;
  final m = d.inMinutes % 60;
  final s = d.inSeconds % 60;
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '$m:${two(s)}';
}

class _RunBlock extends ConsumerWidget {
  final String repoPath;
  final String sha;
  final CiRun run;

  const _RunBlock({
    required this.repoPath,
    required this.sha,
    required this.run,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final look = checkStateLook(run.state, t, l);
    final url = run.webUrl;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          container: true,
          label:
              '${run.id == kStatusesRunId ? l.ciStatusesRun : run.name}, '
              '${look.label}',
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Row(
              children: [
                Tooltip(
                  message: look.label,
                  child: Icon(look.icon, size: 14, color: look.color),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    run.id == kStatusesRunId ? l.ciStatusesRun : run.name,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: t.textPrimary,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (url != null)
                  IconButton(
                    tooltip: l.forgeOpenInBrowser,
                    visualDensity: VisualDensity.compact,
                    iconSize: 13,
                    onPressed: () => _launch(ref, l, url),
                    icon: Icon(Icons.open_in_new, color: t.textFaint),
                  ),
              ],
            ),
          ),
        ),
        for (final job in run.jobs)
          _JobRow(repoPath: repoPath, sha: sha, runId: run.id, job: job),
      ],
    );
  }
}

class _JobRow extends ConsumerWidget {
  final String repoPath;
  final String sha;
  final String runId;
  final CiJob job;

  const _JobRow({
    required this.repoPath,
    required this.sha,
    required this.runId,
    required this.job,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final look = checkStateLook(job.state, t, l);
    final duration = ciDuration(job);
    final url = job.webUrl;
    final VoidCallback? onTap = job.hasLog
        ? () => showJobLog(
            context,
            repoPath: repoPath,
            sha: sha,
            runId: runId,
            job: job,
          )
        : url != null
        ? () => _launch(ref, l, url)
        : null;
    // One node per job, read as name and outcome: the icon carries the
    // outcome only for someone who can see it.
    return Semantics(
      container: true,
      button: onTap != null,
      excludeSemantics: true,
      label: '${job.name}, ${look.label}',
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 3, 4, 3),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Icon(look.icon, size: 13, color: look.color),
              ),
              const SizedBox(width: 6),
              // The name takes the room left; a hint, when there is one,
              // only what it needs, up to a share, so neither leaves blank.
              Expanded(
                flex: 3,
                child: Text(
                  job.name,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: t.textPrimary, fontSize: 12),
                ),
              ),
              if (job.hint.isNotEmpty) ...[
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    job.hint,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.textFaint, fontSize: 11),
                  ),
                ),
              ],
              if (duration != null) ...[
                const SizedBox(width: 6),
                Text(
                  duration,
                  style: TextStyle(color: t.textFaint, fontSize: 11),
                ),
              ],
              const SizedBox(width: 4),
              if (job.hasLog)
                Tooltip(
                  message: l.ciShowLog,
                  child: Icon(
                    Icons.article_outlined,
                    size: 13,
                    color: t.textFaint,
                  ),
                )
              else if (url != null)
                Tooltip(
                  message: l.forgeOpenInBrowser,
                  child: Icon(Icons.open_in_new, size: 13, color: t.textFaint),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens [job]'s log of commit [sha] in a dialog that follows the job while
/// it runs.
Future<void> showJobLog(
  BuildContext context, {
  required String repoPath,
  required String sha,
  required String runId,
  required CiJob job,
}) => showDialog<void>(
  context: context,
  builder: (_) =>
      JobLogDialog(repoPath: repoPath, sha: sha, runId: runId, job: job),
);

class JobLogDialog extends ConsumerStatefulWidget {
  final String repoPath;
  final String sha;

  /// The run [job] belongs to, where its next attempt is found after a
  /// re-run.
  final String runId;
  final CiJob job;

  const JobLogDialog({
    super.key,
    required this.repoPath,
    required this.sha,
    required this.runId,
    required this.job,
  });

  @override
  ConsumerState<JobLogDialog> createState() => _JobLogDialogState();
}

class _JobLogDialogState extends ConsumerState<JobLogDialog> {
  final _scroll = ScrollController();

  // The log last laid out. A new read replaces the list even when the tail of
  // a long log keeps the same number of lines, so identity, not length, says
  // the content moved.
  List<CiLogLine>? _shown;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Keeps the end of the log in view as it grows, unless someone scrolled
  /// up to read: a log is read from its end, where a failure is.
  void _follow(List<CiLogLine> lines) {
    if (identical(lines, _shown)) return;
    final first = _shown == null;
    final atEnd =
        !_scroll.hasClients ||
        _scroll.position.pixels >= _scroll.position.maxScrollExtent - 40;
    _shown = lines;
    if (!first && !atEnd) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scroll.hasClients) {
        _scroll.jumpTo(_scroll.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    // The job as the runs last read it: one that finishes while open stops
    // being followed.
    final runs = ref
        .watch(commitCiRunsProvider((repo: widget.repoPath, sha: widget.sha)))
        .valueOrNull;
    // By id, then by name within its run: a re-run gives the job a new id,
    // and the forge lists only the newest attempt, so the log follows it.
    final jobs = runs?.expand((r) => r.jobs) ?? const <CiJob>[];
    final sameRun =
        runs?.where((r) => r.id == widget.runId).firstOrNull?.jobs ??
        const <CiJob>[];
    // A re-run can also land its new attempt in a run listed under another
    // id; the name then still finds it, but only when no other run has a job
    // by that name to mistake it for.
    final named = jobs.where((j) => j.name == widget.job.name).toList();
    final job =
        jobs.where((j) => j.id == widget.job.id).firstOrNull ??
        sameRun.where((j) => j.name == widget.job.name).firstOrNull ??
        (named.length == 1 ? named.single : null) ??
        widget.job;
    final log = ref.watch(
      jobLogProvider((
        repo: widget.repoPath,
        jobId: job.id,
        active: job.active,
      )),
    );
    final forge = ref.watch(forgeProvider(widget.repoPath)).valueOrNull;
    final signedIn =
        ref.watch(forgeTokenProvider(widget.repoPath)).valueOrNull != null;
    final look = checkStateLook(job.state, t, l);
    final url = job.webUrl;
    final size = MediaQuery.sizeOf(context);
    final view = log.valueOrNull;
    if (view != null) _follow(view.lines);

    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      child: SizedBox(
        width: math.min(1000, size.width * 0.9),
        height: size.height * 0.8,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 6, 6),
              child: Row(
                children: [
                  Tooltip(
                    message: look.label,
                    child: Icon(look.icon, size: 16, color: look.color),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      job.name,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: t.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  // Live only where the forge serves the log as it grows.
                  if (job.active && !(view?.afterFinish ?? false))
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: t.accent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        l.ciLogLive,
                        style: TextStyle(color: t.accent, fontSize: 11),
                      ),
                    ),
                  if (job.rerunnable)
                    _RerunButton<void>(
                      repoPath: widget.repoPath,
                      server: forge?.host.server,
                      sha: widget.sha,
                      icon: Icons.replay,
                      tooltip: l.ciRerunJob,
                      size: 16,
                      write: (a) => a.rerunJob(job.id),
                      done: (_) => l.ciRerunJobDone(job.name),
                    ),
                  if (url != null)
                    IconButton(
                      tooltip: l.forgeOpenInBrowser,
                      iconSize: 16,
                      onPressed: () => _launch(ref, l, url),
                      icon: Icon(Icons.open_in_new, color: t.textMuted),
                    ),
                  IconButton(
                    tooltip: l.close,
                    iconSize: 16,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close, color: t.textMuted),
                  ),
                ],
              ),
            ),
            if (view?.truncated ?? false)
              Container(
                color: t.bgElevated,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l.ciLogTruncated,
                        style: TextStyle(color: t.textMuted, fontSize: 12),
                      ),
                    ),
                    if (url != null)
                      TextButton(
                        onPressed: () => _launch(ref, l, url),
                        child: Text(l.ciOpenFullLog),
                      ),
                  ],
                ),
              ),
            Divider(height: 1, color: t.border),
            Expanded(
              child: switch (log) {
                AsyncValue(valueOrNull: final value?)
                    when value.lines.isEmpty =>
                  Center(
                    child: Text(
                      value.afterFinish ? l.ciLogAfterFinish : l.ciLogNoOutput,
                      style: TextStyle(color: t.textMuted, fontSize: 12),
                    ),
                  ),
                AsyncValue(valueOrNull: final value?) => _LogLines(
                  lines: value.lines,
                  controller: _scroll,
                ),
                AsyncError(:final error) => Center(
                  child: Text(
                    // Fixed words only: an error's own text is written for a log,
                    // not a screen.
                    forge == null
                        ? l.rvPrNoForge
                        : ciLogFailureMessage(
                            error,
                            l,
                            forge.host.server,
                            signedIn: signedIn,
                          ),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: t.textMuted, fontSize: 12),
                  ),
                ),
                _ => const Center(
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _LogLines extends StatelessWidget {
  final List<CiLogLine> lines;
  final ScrollController controller;

  const _LogLines({required this.lines, required this.controller});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final base = TextStyle(
      fontFamily: AppFonts.mono,
      fontFamilyFallback: AppFonts.monoFallback,
      fontSize: 12,
      height: 1.35,
      color: t.textPrimary,
    );
    return SelectionArea(
      child: ListView.builder(
        controller: controller,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        itemCount: lines.length,
        itemBuilder: (context, i) {
          final line = lines[i];
          final lineStyle = switch (line.kind) {
            CiLogLineKind.group => base.copyWith(
              fontWeight: FontWeight.w700,
              color: t.accent,
            ),
            CiLogLineKind.error => base.copyWith(color: t.danger),
            CiLogLineKind.warning => base.copyWith(color: t.warning),
            CiLogLineKind.plain => base,
          };
          return Text.rich(
            TextSpan(
              style: lineStyle,
              children: [
                for (final s in line.spans)
                  TextSpan(
                    text: s.text,
                    style: TextStyle(
                      color: s.fg != null
                          ? ciLogColor(s.fg!, dark)
                          : (s.dim ? t.textFaint : null),
                      backgroundColor: s.bg == null
                          ? null
                          : ciLogColor(s.bg!, dark),
                      fontWeight: s.bold ? FontWeight.w700 : null,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// The 16 base terminal colours, tuned to read on the app's dark and light
// panels; indexes 16–255 follow the standard xterm cube and grey ramp.
const _dark16 = [
  0xFF4E5257,
  0xFFEF5350,
  0xFF66BB6A,
  0xFFE0B23E,
  0xFF4FA3F7,
  0xFFB57BEB,
  0xFF2EC4D6,
  0xFFC9CDD2,
  0xFF7A7F86,
  0xFFFF7B72,
  0xFF8FE39A,
  0xFFF5D06B,
  0xFF7CC0FF,
  0xFFD2A8FF,
  0xFF6EE7F5,
  0xFFFFFFFF,
];
const _light16 = [
  0xFF24292F,
  0xFFC62828,
  0xFF2E7D32,
  0xFF9A6700,
  0xFF0B5CBD,
  0xFF7B3FC4,
  0xFF00838F,
  0xFF6E7781,
  0xFF57606A,
  0xFFE5534B,
  0xFF388E3C,
  0xFFB08800,
  0xFF1F6FEB,
  0xFF8957E5,
  0xFF0097A7,
  0xFF8C959F,
];

/// The colour [c] stands for on a dark or light panel.
Color ciLogColor(CiLogColor c, bool dark) {
  final index = c.index;
  if (index == null) return Color.fromARGB(255, c.r!, c.g!, c.b!);
  if (index < 16) return Color((dark ? _dark16 : _light16)[index]);
  if (index < 232) {
    final n = index - 16;
    int level(int v) => v == 0 ? 0 : 55 + v * 40;
    return Color.fromARGB(
      255,
      level(n ~/ 36),
      level((n ~/ 6) % 6),
      level(n % 6),
    );
  }
  final grey = 8 + (index - 232) * 10;
  return Color.fromARGB(255, grey, grey, grey);
}

/// A re-run on the forge: shown disabled, with the reason as its tooltip,
/// while writes are blocked; otherwise it starts [write], says how it went,
/// and reads the commit's runs again so the restarted ones show as running.
class _RerunButton<T> extends ConsumerStatefulWidget {
  final String repoPath;
  final String sha;
  final ForgeServer? server;
  final IconData icon;
  final String tooltip;
  final double size;
  final Future<T> Function(ForgeActions actions) write;
  final String Function(T result) done;

  const _RerunButton({
    super.key,
    required this.repoPath,
    required this.sha,
    required this.server,
    required this.icon,
    required this.tooltip,
    required this.write,
    required this.done,
    this.size = 14,
  });

  @override
  ConsumerState<_RerunButton<T>> createState() => _RerunButtonState<T>();
}

class _RerunButtonState<T> extends ConsumerState<_RerunButton<T>> {
  bool _busy = false;

  Future<void> _run(ForgeServer server) async {
    final l = AppLocalizations.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    final toast = container.read(toastProvider.notifier);
    void readAgain() =>
        ciRestarted(container, (repo: widget.repoPath, sha: widget.sha));

    setState(() => _busy = true);
    try {
      await runRepoForgeWrite<T>(
        container,
        l: l,
        repoPath: widget.repoPath,
        server: server,
        write: widget.write,
        maybeSent: readAgain,
        succeeded: (result) {
          toast.show(widget.done(result), kind: ToastKind.success);
          readAgain();
        },
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final server = widget.server;
    if (server == null) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    final blocked = forgeWriteBlockedText(ref, l, widget.repoPath, server);
    return IconButton(
      // The reason it is off when it is, otherwise what it does.
      tooltip: blocked ?? widget.tooltip,
      visualDensity: VisualDensity.compact,
      iconSize: widget.size,
      onPressed: blocked == null && !_busy ? () => _run(server) : null,
      icon: Icon(widget.icon, color: context.tokens.textMuted),
    );
  }
}
