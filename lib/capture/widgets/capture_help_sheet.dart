import 'package:material_ui/material_ui.dart';
import 'package:terse/capture/capture.dart';
import 'package:terse/l10n/l10n.dart';
import 'package:terse/theme/theme.dart';

/// A bottom sheet that explains faded and solid values.
class CaptureHelpSheet extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          TerseSpacing.xl,
          0,
          TerseSpacing.xl,
          TerseSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.captureHelpTitle, style: theme.textTheme.titleLarge),
            const SizedBox(height: TerseSpacing.md),
            _Item(
              picture: const MiniToken(state: TokenState.ghost),
              title: l10n.captureHelpFadedTitle,
              body: l10n.captureHelpFadedBody,
            ),
            _Item(
              picture: const MiniToken(state: TokenState.confirmed),
              title: l10n.captureHelpSolidTitle,
              body: l10n.captureHelpSolidBody,
            ),
            _Item(
              picture: const MiniToken(state: TokenState.ghost, label: '3'),
              title: l10n.captureHelpHabitsTitle,
              body: l10n.captureHelpHabitsBody,
            ),
            _Item(
              picture: Icon(
                Icons.remove,
                size: 26,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              title: l10n.captureHelpSkipTitle,
              body: l10n.captureHelpSkipBody,
            ),
            _Item(
              picture: const _WeekDots(),
              title: l10n.captureHelpStreakTitle,
              body: l10n.captureHelpStreakBody,
            ),
            const SizedBox(height: TerseSpacing.xxs),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.captureHelpDone),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small, not tappable copy of a [CaptureToken], for pictures that explain
/// the screen.
class MiniToken extends StatelessWidget {
  const new({required this.state, this.label, super.key});

  final TokenState state;

  /// A short text inside the token, such as a count.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ghost = state == TokenState.ghost;
    final content = Container(
      width: 36,
      height: 28,
      alignment: Alignment.center,
      decoration: ghost
          ? null
          : ShapeDecoration(
              color: scheme.surfaceContainerHighest,
              shape: StadiumBorder(side: BorderSide(color: scheme.outline)),
            ),
      child: label == null
          ? null
          : Text(
              label!,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: scheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
    );

    return ExcludeSemantics(
      child: ghost
          ? CustomPaint(
              foregroundPainter: DashedBorderPainter(
                color: scheme.onSurfaceVariant,
              ),
              child: content,
            )
          : content,
    );
  }
}

class _WeekDots extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ExcludeSemantics(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final filled in const [true, true, false]) ...[
            Container(
              width: 10,
              height: 10,
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled ? scheme.primary : scheme.outlineVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const new({required this.picture, required this.title, required this.body});

  final Widget picture;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: TerseSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 44, child: Center(child: picture)),
          const SizedBox(width: TerseSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleSmall),
                const SizedBox(height: TerseSpacing.xxs),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
