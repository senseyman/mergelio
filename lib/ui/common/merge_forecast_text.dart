import '../../domain/git/merge_prediction.dart';
import '../../l10n/gen/app_localizations.dart';

/// How many conflicted files a tooltip names before summing up the rest.
const kForecastFilesShown = 5;

/// [summary] followed by the first [kForecastFilesShown] of [prediction]'s
/// conflicted files, one per line, and how many more there are.
String forecastTooltip(
  String summary,
  MergePrediction prediction,
  AppLocalizations l,
) {
  final files = prediction.conflicts;
  return [
    '$summary:',
    ...files.take(kForecastFilesShown),
    if (files.length > kForecastFilesShown)
      l.cpMoreFiles(files.length - kForecastFilesShown),
  ].join('\n');
}
