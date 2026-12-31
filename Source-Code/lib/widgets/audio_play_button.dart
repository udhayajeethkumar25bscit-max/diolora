import 'package:material_ui/material_ui.dart';

class AudioPlayButton extends StatelessWidget {
  const AudioPlayButton({
    super.key,
    required this.isPlaying,
    required this.onPressed,
    this.compact = false,
  });

  final bool isPlaying;
  final VoidCallback onPressed;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (compact) {
      return Semantics(
        button: true,
        label: isPlaying ? 'Stop example audio' : 'Play example audio',
        child: IconButton.filledTonal(
          tooltip: isPlaying ? 'Stop audio' : 'Play audio',
          onPressed: onPressed,
          style: IconButton.styleFrom(
            backgroundColor: isPlaying
                ? scheme.primaryContainer
                : scheme.surfaceContainerHigh,
            foregroundColor:
                isPlaying ? scheme.onPrimaryContainer : scheme.primary,
            minimumSize: const Size(40, 40),
            padding: EdgeInsets.zero,
          ),
          icon: Icon(
            isPlaying ? Icons.stop_rounded : Icons.volume_up_rounded,
            size: 18,
          ),
        ),
      );
    }

    return Semantics(
      button: true,
      label: isPlaying ? 'Stop example audio' : 'Listen to example audio',
      child: FilledButton.tonalIcon(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor:
              isPlaying ? scheme.primaryContainer : scheme.surfaceContainerHigh,
          foregroundColor:
              isPlaying ? scheme.onPrimaryContainer : scheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          visualDensity: VisualDensity.compact,
        ),
        icon: Icon(
          isPlaying ? Icons.stop_rounded : Icons.volume_up_rounded,
          size: 18,
        ),
        label: Text(isPlaying ? 'Playing...' : 'Listen'),
      ),
    );
  }
}
