import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme.dart';
import '../../core/tokens.dart';
import '../../domain/ai/ollama.dart';
import '../../l10n/gen/app_localizations.dart';
import '../../state/ollama.dart';
import '../../state/settings_controller.dart';
import 'prefs_rows.dart';

/// Where a local Ollama server is switched on, pointed at, checked, and
/// where one of the models already downloaded on it is chosen.
class AiTab extends ConsumerWidget {
  const AiTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final s = ref.watch(settingsProvider);
    final settings = ref.read(settingsProvider.notifier);
    final faint = TextStyle(color: t.textFaint, fontSize: 12);

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Text(
          l.aiOllamaTitle,
          style: TextStyle(color: t.textPrimary, fontSize: 13),
        ),
        const SizedBox(height: 4),
        SwitchRow(l.aiOllamaEnable, s.ollamaEnabled, settings.setOllamaEnabled),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(l.aiOllamaEnableHint, style: faint),
        ),
        const SizedBox(height: 12),
        _AddressField(
          url: s.ollamaUrl,
          enabled: s.ollamaEnabled,
          onChanged: settings.setOllamaUrl,
        ),
        if (s.ollamaEnabled) ...[
          const SizedBox(height: 12),
          const _Status(),
          const SizedBox(height: 12),
          _Models(chosen: s.ollamaModel, onChosen: settings.setOllamaModel),
        ],
      ],
    );
  }
}

/// The connection state and the button to check it again.
class _Status extends ConsumerWidget {
  const _Status();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final url = ref.watch(settingsProvider.select((s) => s.ollamaUrl));
    final status = ref.watch(ollamaStatusProvider);
    final address = ollamaBaseUri(url)?.toString() ?? '';
    final (String text, Color color) = switch (status.valueOrNull) {
      null => (l.aiOllamaChecking, t.textFaint),
      OllamaConnected(:final version) => (
        l.aiOllamaConnected(version),
        t.textPrimary,
      ),
      OllamaUnreachable() => (l.aiOllamaUnreachable(address), t.danger),
      OllamaNotOllama() => (l.aiOllamaNotOllama, t.danger),
      OllamaHttpError(:final statusCode) => (
        l.aiOllamaHttpError(statusCode),
        t.danger,
      ),
      OllamaBadAddress() => (l.aiOllamaAddressInvalid, t.danger),
      OllamaOff() => ('', t.textFaint),
    };
    return Row(
      children: [
        Expanded(
          child: Text(text, style: TextStyle(color: color, fontSize: 12)),
        ),
        TextButton(
          onPressed: status.isLoading
              ? null
              : () => ref.invalidate(ollamaStatusProvider),
          child: Text(l.aiOllamaRefresh, style: const TextStyle(fontSize: 12)),
        ),
      ],
    );
  }
}

/// The downloaded models to choose from. Shown only once the server is
/// known to be Ollama; before that there is nothing to list.
class _Models extends ConsumerStatefulWidget {
  final String chosen;
  final ValueChanged<String> onChosen;
  const _Models({required this.chosen, required this.onChosen});

  @override
  ConsumerState<_Models> createState() => _ModelsState();
}

class _ModelsState extends ConsumerState<_Models> {
  late final _focus = FocusNode(debugLabel: 'ollama-model')
    ..addListener(_onFocus);

  /// Set while the menu is open. Closing it hands focus back to the button
  /// once its animation ends, which would leave the button highlighted after
  /// the choice is made, so that one return of focus is let go.
  bool _menuOpen = false;

  void _onFocus() {
    if (_menuOpen && _focus.hasFocus) {
      _menuOpen = false;
      _focus.unfocus();
    }
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chosen = widget.chosen;
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    final status = ref.watch(ollamaStatusProvider).valueOrNull;
    if (status is! OllamaConnected) return const SizedBox.shrink();
    final models = ref.watch(ollamaModelsProvider);
    if (models.isLoading) return const SizedBox.shrink();
    final list = models.valueOrNull;
    final faint = TextStyle(color: t.textFaint, fontSize: 12);
    final danger = TextStyle(color: t.danger, fontSize: 12);
    if (list == null) return Text(l.aiOllamaModelsFailed, style: danger);
    if (list.isEmpty) return Text(l.aiOllamaNoModels, style: faint);

    final names = list.map((m) => m.name).toList();
    // A model chosen earlier and since deleted stays listed, so the choice
    // is visible rather than silently cleared.
    final missing = chosen.isNotEmpty && !names.contains(chosen);
    final label = <String, String>{
      for (final m in list)
        m.name: m.parameterSize == null
            ? m.name
            : '${m.name}  ·  ${m.parameterSize}',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.aiOllamaModel,
          style: TextStyle(color: t.textPrimary, fontSize: 13),
        ),
        const SizedBox(height: 4),
        DropdownButton<String>(
          key: const ValueKey('ollama-model'),
          isExpanded: true,
          isDense: true,
          dropdownColor: t.bgElevated,
          // The theme default is a flat grey block; keyboard focus still
          // shows, in the app's own colour.
          focusColor: t.active,
          value: chosen.isEmpty ? null : chosen,
          hint: Text(l.aiOllamaModelNone, style: faint),
          style: AppFonts.mns(size: 12.5, color: t.textPrimary),
          items: [
            if (missing)
              DropdownMenuItem(
                value: chosen,
                child: Text(chosen, style: danger),
              ),
            for (final n in names)
              DropdownMenuItem(value: n, child: Text(label[n]!)),
          ],
          focusNode: _focus,
          onTap: () => _menuOpen = true,
          onChanged: (v) {
            if (v != null && v != chosen) widget.onChosen(v);
          },
        ),
        if (missing) Text(l.aiOllamaModelMissing(chosen), style: danger),
      ],
    );
  }
}

/// The server address, saved on submit or when focus leaves rather than on
/// every keystroke, and only once it is a usable url.
class _AddressField extends StatefulWidget {
  final String url;
  final bool enabled;
  final ValueChanged<String> onChanged;
  const _AddressField({
    required this.url,
    required this.enabled,
    required this.onChanged,
  });

  @override
  State<_AddressField> createState() => _AddressFieldState();
}

class _AddressFieldState extends State<_AddressField> {
  late final _field = TextEditingController(text: _shown(widget.url));

  /// The stored address as the field shows it: empty means the default, and
  /// the default is spelled out so it is plain where requests go.
  static String _shown(String url) => url.isEmpty ? kDefaultOllamaUrl : url;
  late final _focus = FocusNode()..addListener(_onFocus);
  bool _invalid = false;

  @override
  void didUpdateWidget(_AddressField old) {
    super.didUpdateWidget(old);
    if (old.url != widget.url && !_focus.hasFocus) {
      _field.text = _shown(widget.url);
    }
  }

  @override
  void dispose() {
    _focus.dispose();
    _field.dispose();
    super.dispose();
  }

  void _onFocus() {
    if (!_focus.hasFocus) _save();
  }

  void _save() {
    var text = _field.text.trim();
    if (text.isEmpty) _field.text = kDefaultOllamaUrl;
    // The default is stored as empty, so it keeps following the default.
    if (text == kDefaultOllamaUrl) text = '';
    final ok = ollamaBaseUri(text) != null;
    if (_invalid == ok) setState(() => _invalid = !ok);
    if (ok && text != widget.url) widget.onChanged(text);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final l = AppLocalizations.of(context);
    return TextField(
      controller: _field,
      focusNode: _focus,
      enabled: widget.enabled,
      style: AppFonts.mns(size: 12.5, color: t.textPrimary),
      decoration: InputDecoration(
        labelText: l.aiOllamaAddress,
        hintText: kDefaultOllamaUrl,
        errorText: _invalid ? l.aiOllamaAddressInvalid : null,
        isDense: true,
        border: const OutlineInputBorder(),
      ),
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _save(),
    );
  }
}
