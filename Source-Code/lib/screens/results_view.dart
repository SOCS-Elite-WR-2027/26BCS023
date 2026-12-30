import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../services/document_processing_service.dart';
import '../services/processed_documents_store.dart';
import '../services/tts_player_service.dart';
import '../widgets/app_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/primary_button.dart';

class ResultsView extends StatefulWidget {
  const ResultsView({
    super.key,
    this.onUploadTap,
    this.player,
  });

  final VoidCallback? onUploadTap;
  final TtsPlayerService? player;

  @override
  State<ResultsView> createState() => _ResultsViewState();
}

class _ResultsViewState extends State<ResultsView> {
  late final TtsPlayerService _player =
      widget.player ?? TtsPlayerService.shared;
  // The shared player lives for the app's lifetime; only injected players
  // (used in tests) are disposed with this widget.
  late final bool _ownsPlayer = widget.player != null;

  @override
  void dispose() {
    if (_ownsPlayer) _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ProcessedDocumentResult>>(
      valueListenable: ProcessedDocumentsStore.results,
      builder: (context, items, _) {
        if (items.isEmpty) {
          return EmptyState(
            icon: Icons.summarize_rounded,
            title: 'No results yet',
            message:
                'Upload or scan a document to view its summary, important information, deadlines, and required actions.',
            action: PrimaryButton(
              label: 'Simplify a Document',
              icon: Icons.auto_awesome_rounded,
              onPressed: widget.onUploadTap,
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(AppConstants.paddingMd),
          itemCount: items.length,
          separatorBuilder: (_, __) =>
              const SizedBox(height: AppConstants.paddingMd),
          itemBuilder: (context, index) => _ResultCard(
            item: items[index],
            player: _player,
            documentKey: '${items[index].fileName}|${items[index].createdAt}',
          ),
        );
      },
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.item,
    required this.player,
    required this.documentKey,
  });

  final ProcessedDocumentResult item;
  final TtsPlayerService player;
  final String documentKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                item.isSuccess
                    ? Icons.auto_awesome_rounded
                    : Icons.error_outline_rounded,
                color: item.isSuccess ? colors.primary : colors.error,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  item.fileName,
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (item.isSuccess)
                Chip(
                  label: Text(item.category),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
          const SizedBox(height: AppConstants.paddingSm),
          if (!item.isSuccess)
            Text(
              item.errorMessage ?? 'Processing failed.',
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.error),
            )
          else ...[
            if (item.isPartial && item.warningMessage != null) ...[
              Text(
                item.warningMessage!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.warning,
                ),
              ),
              const SizedBox(height: AppConstants.paddingSm),
            ],
            _ResultSection(
              icon: Icons.short_text_rounded,
              title: 'Summary',
              items: [item.summary],
            ),
            const SizedBox(height: 10),
            _AudioControlsBar(
              textToRead: item.audioText,
              documentKey: documentKey,
              player: player,
            ),
            const Divider(height: 20),
            _ResultSection(
              icon: Icons.info_outline_rounded,
              title: 'Important Information',
              items: item.importantInfo,
            ),
            const Divider(height: 20),
            _ResultSection(
              icon: Icons.event_rounded,
              title: 'Deadlines',
              items: item.deadlines,
            ),
            const Divider(height: 20),
            _ActionChecklistSection(actions: item.requiredActions),
          ],
        ],
      ),
    );
  }
}

class _ResultSection extends StatelessWidget {
  const _ResultSection({
    required this.icon,
    required this.title,
    required this.items,
  });

  final IconData icon;
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: colors.primary),
            const SizedBox(width: 8),
            Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                color: colors.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ...items.map(
          (line) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text('• $line', style: theme.textTheme.bodyMedium),
          ),
        ),
      ],
    );
  }
}

class _ActionChecklistSection extends StatefulWidget {
  const _ActionChecklistSection({required this.actions});

  final List<String> actions;

  @override
  State<_ActionChecklistSection> createState() =>
      _ActionChecklistSectionState();
}

class _ActionChecklistSectionState extends State<_ActionChecklistSection> {
  final Set<int> _completed = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.checklist_rounded, size: 18, color: colors.primary),
            const SizedBox(width: 8),
            Text(
              'What Should I Do Next?',
              style: theme.textTheme.titleSmall?.copyWith(
                color: colors.onSurface,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        if (widget.actions.isEmpty)
          Text(
            'No specific action items were found in this document.',
            style: theme.textTheme.bodyMedium,
          )
        else
          ...List.generate(widget.actions.length, (index) {
            final checked = _completed.contains(index);
            return CheckboxListTile(
              value: checked,
              dense: true,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                widget.actions[index],
                style: theme.textTheme.bodyMedium?.copyWith(
                  decoration: checked ? TextDecoration.lineThrough : null,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  if (value == true) {
                    _completed.add(index);
                  } else {
                    _completed.remove(index);
                  }
                });
              },
            );
          }),
      ],
    );
  }
}

class _AudioControlsBar extends StatelessWidget {
  const _AudioControlsBar({
    required this.textToRead,
    required this.documentKey,
    required this.player,
  });

  final String textToRead;
  final String documentKey;
  final TtsPlayerService player;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ValueListenableBuilder<String?>(
      valueListenable: player.activeDocumentKey,
      builder: (context, activeKey, _) {
        return ValueListenableBuilder<TtsPlaybackState>(
          valueListenable: player.state,
          builder: (context, playbackState, _) {
            final isActive = activeKey == documentKey;
            final isPlaying = isActive && playbackState == TtsPlaybackState.playing;
            final isPaused = isActive && playbackState == TtsPlaybackState.paused;

            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.volume_up_rounded, size: 18, color: colors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      isPlaying
                          ? 'Playing simplified document...'
                          : isPaused
                              ? 'Paused'
                              : 'Listen to simplified document',
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                  if (!isActive || playbackState == TtsPlaybackState.stopped)
                    IconButton(
                      icon: const Icon(Icons.play_arrow_rounded),
                      tooltip: 'Play',
                      onPressed: () => player.play(
                        textToRead,
                        documentKey: documentKey,
                      ),
                    )
                  else ...[
                    if (isPlaying)
                      IconButton(
                        icon: const Icon(Icons.pause_rounded),
                        tooltip: 'Pause',
                        onPressed: player.pause,
                      )
                    else
                      IconButton(
                        icon: const Icon(Icons.play_arrow_rounded),
                        tooltip: 'Resume',
                        onPressed: player.resume,
                      ),
                    IconButton(
                      icon: const Icon(Icons.stop_rounded),
                      tooltip: 'Stop',
                      onPressed: player.stop,
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}
