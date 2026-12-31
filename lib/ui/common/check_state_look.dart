import 'package:flutter/material.dart';

import '../../core/tokens.dart';
import '../../domain/forge/models.dart';
import '../../l10n/gen/app_localizations.dart';

/// How a CI state is drawn and read: its icon, colour, and the word a screen
/// reader says for it. One mapping, so a job reads the same in a request's
/// review and in a commit's checks.
({IconData icon, Color color, String label}) checkStateLook(
  CheckState state,
  AppTokens t,
  AppLocalizations l,
) => switch (state) {
  CheckState.success => (
    icon: Icons.check,
    color: t.success,
    label: l.rvCheckSuccess,
  ),
  CheckState.failure => (
    icon: Icons.close,
    color: t.danger,
    label: l.rvCheckFailure,
  ),
  CheckState.running => (
    icon: Icons.timelapse,
    color: t.textMuted,
    label: l.rvCheckRunning,
  ),
  CheckState.queued => (
    icon: Icons.schedule,
    color: t.textMuted,
    label: l.rvCheckQueued,
  ),
  CheckState.cancelled => (
    icon: Icons.block,
    color: t.textMuted,
    label: l.rvCheckCancelled,
  ),
  CheckState.skipped => (
    icon: Icons.redo,
    color: t.textFaint,
    label: l.rvCheckSkipped,
  ),
  CheckState.unknown => (
    icon: Icons.help_outline,
    color: t.textFaint,
    label: l.rvCheckUnknown,
  ),
};
