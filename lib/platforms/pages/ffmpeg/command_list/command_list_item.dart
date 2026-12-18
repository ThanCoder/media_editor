import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/ffcommand.dart';

class CommandListItem extends StatefulWidget {
  const new({
    super.key,
    required this.item,
    required this.actions,
    required this.onEdit,
    required this.onRemove,
  });

  final FFCommand item;
  final List<Widget> actions;
  final VoidCallback onEdit;
  final VoidCallback onRemove;

  @override
  State<CommandListItem> createState() => _CommandListItemState();
}

class _CommandListItemState extends State<CommandListItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final item = widget.item;

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: item.color.withValues(alpha: 0.45)),
      ),
      child: Column(
        children: [
          // Compact header
          Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() => _expanded = !_expanded),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Row(
                  children: [
                    Icon(_commandIcon, color: item.color, size: 19),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    ...widget.actions,
                    IconButton(
                      tooltip: 'Edit command',
                      visualDensity: VisualDensity.compact,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      padding: EdgeInsets.zero,
                      onPressed: widget.onEdit,
                      icon: Icon(
                        Icons.edit_document,
                        color: scheme.secondary,
                        size: 19,
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      tooltip: 'Remove command',
                      visualDensity: VisualDensity.compact,
                      constraints: const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      padding: EdgeInsets.zero,
                      onPressed: widget.onRemove,
                      icon: Icon(
                        Icons.remove_circle_outline_rounded,
                        color: scheme.error,
                        size: 19,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(
                      _expanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: scheme.onSurfaceVariant,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Expanded details
          if (_expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  if (item.desc.isNotEmpty)
                    Text(
                      item.desc,
                      style: TextStyle(
                        fontSize: 12,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),

                  if (item.args.isNotEmpty) ...[
                    _sectionLabel('ARGUMENTS', scheme),
                    _codeContainer(item.toArgs.join(' '), scheme),
                  ],

                  if (item.example.isNotEmpty) ...[
                    _sectionLabel('USAGE EXAMPLE', scheme),
                    _codeContainer(item.example, scheme),
                  ],

                  if (item.note.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: scheme.tertiaryContainer.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 7,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 16,
                            color: scheme.onTertiaryContainer,
                          ),
                          Expanded(
                            child: Text(
                              item.note,
                              style: TextStyle(
                                fontSize: 12,
                                color: scheme.onTertiaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label, ColorScheme scheme) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
        color: scheme.onSurfaceVariant,
      ),
    );
  }

  Widget _codeContainer(String value, ColorScheme scheme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: SelectableText(
        value,
        style: TextStyle(
          fontSize: 11,
          height: 1.4,
          fontFamily: 'monospace',
          color: scheme.onSurface,
        ),
      ),
    );
  }

  IconData get _commandIcon {
    return switch (widget.item.type) {
      .input => Icons.file_open_rounded,
      .output => Icons.save_alt_rounded,
      .custom => Icons.terminal_rounded,
    };
  }
}
