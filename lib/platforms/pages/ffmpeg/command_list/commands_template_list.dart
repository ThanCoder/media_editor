import 'package:material_ui/material_ui.dart';
import 'package:media_editor/platforms/pages/ffmpeg/buildin/buildin_commands.dart';
import 'package:media_editor/core/models/command_template.dart';
import 'package:media_editor/core/models/ffcommand.dart';

class CommandsTemplateList extends StatefulWidget {
  const new({super.key, required this.onChoosed});
  final void Function(FFCommand command) onChoosed;

  @override
  State<CommandsTemplateList> createState() => _CommandsTemplateListState();
}

class _CommandsTemplateListState extends State<CommandsTemplateList> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: buildinCommandTemplates.length,
        itemBuilder: (context, index) {
          return _listItem(buildinCommandTemplates[index]);
        },
      ),
    );
  }

  Widget _listItem(CommandTemplate item) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: scheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
        childrenPadding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: scheme.secondaryContainer,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            _categoryIcon(item.title),
            color: scheme.onSecondaryContainer,
            size: 20,
          ),
        ),
        title: Text(
          item.title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${item.commands.length} commands',
          style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
        ),
        children: item.commands.map(_groupItem).toList(),
      ),
    );
  }

  Widget _groupItem(FFCommand command) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Material(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: () => widget.onChoosed(command),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: command.color.withValues(alpha: 0.55)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: command.color.withValues(alpha: 0.13),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _commandIcon(command),
                    color: command.color,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        command.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (command.args.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            command.args,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontFamily: 'monospace',
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                      if (command.desc.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          command.desc,
                          style: TextStyle(
                            fontSize: 12,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Icon(
                  Icons.add_circle_outline_rounded,
                  size: 19,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _categoryIcon(String title) {
    return switch (title.toLowerCase()) {
      'input' => Icons.input_rounded,
      'output' => Icons.output_rounded,
      'video to audio' => Icons.audiotrack_rounded,
      'audio cutter' => Icons.content_cut_rounded,
      'audio channel' => Icons.surround_sound_rounded,
      'audio settings' => Icons.tune_rounded,
      _ => Icons.folder_open_rounded,
    };
  }

  IconData _commandIcon(FFCommand command) {
    return switch (command.type) {
      .input => Icons.file_open_rounded,
      .output => Icons.save_alt_rounded,
      .custom => Icons.terminal_rounded,
    };
  }
}
