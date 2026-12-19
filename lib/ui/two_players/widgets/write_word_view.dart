import 'package:material_ui/material_ui.dart';

import '../../../domain/models/secret_word_error.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/kawaii_button.dart';
import 'centered_phase.dart';
import 'secret_word_error_text.dart';

/// The writer types the secret word in a hidden field (with show/hide) and
/// confirms with "Done" or Enter.
class WriteWordView extends StatefulWidget {
  const WriteWordView({
    super.key,
    required this.writerName,
    required this.error,
    required this.onSubmit,
    required this.onChanged,
    required this.topBar,
  });

  final String writerName;
  final SecretWordError? error;
  final ValueChanged<String> onSubmit;
  final VoidCallback onChanged;
  final Widget topBar;

  @override
  State<WriteWordView> createState() => _WriteWordViewState();
}

class _WriteWordViewState extends State<WriteWordView> {
  final _controller = TextEditingController();
  bool _hidden = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final error = widget.error == null
        ? null
        : secretWordErrorText(l10n, widget.error!);
    return CenteredPhase(
      topBar: widget.topBar,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.writeSecretWord(widget.writerName),
            style: theme.textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        TextField(
          controller: _controller,
          autofocus: true,
          obscureText: _hidden,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.done,
          onChanged: (_) => widget.onChanged(),
          onSubmitted: widget.onSubmit,
          decoration: InputDecoration(
            labelText: l10n.secretWordLabel,
            errorText: error,
            suffixIcon: IconButton(
              tooltip: _hidden ? l10n.showWord : l10n.hideWord,
              onPressed: () => setState(() => _hidden = !_hidden),
              icon: Icon(
                _hidden
                    ? Icons.visibility_rounded
                    : Icons.visibility_off_rounded,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        KawaiiButton(
          color: theme.extension<AppPalette>()!.mint,
          icon: Icons.check_rounded,
          label: Text(l10n.done),
          onPressed: () => widget.onSubmit(_controller.text),
        ),
      ],
    );
  }
}
