import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/command_group.dart';
import 'package:media_editor/core/models/ffcommand.dart';
import 'package:media_editor/ui/components/t_text.dart';
import 'package:media_editor/ui/index.dart';

class BuildinCommands extends StatefulWidget {
  const new({super.key, required this.onChoosed});
  final void Function(IFFCommand command) onChoosed;

  @override
  State<BuildinCommands> createState() => _BuildinCommandsState();
}

class _BuildinCommandsState extends State<BuildinCommands> {
  final _buildinCommandGroups = <CommandGroup>[
    .new(
      title: 'Input',
      commands: [
        .input(title: 'Input Media File', arg: 'i-', desc: 'Input Media File'),
      ],
    ),
    .new(
      title: 'Output',
      commands: [
        .output(title: 'Ouput File', arg: '-y', desc: 'Override Output'),
      ],
    ),
    .new(
      title: 'Custom Commands',
      commands: [
        .custom(
          title: 'Custom Command',
          arg: '',
          desc: 'ကြိုက်နှစ်သက်ရာကို ထည့်သွင်းပါ',
        ),
        .customs(
          title: 'Custom Commands',
          args: [],
          desc: 'ကြိုက်နှစ်သက်ရာကို ထည့်သွင်းပါ',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _buildinCommandGroups.length,
      itemBuilder: (context, index) => _listItem(_buildinCommandGroups[index]),
    );
  }

  Widget _listItem(CommandGroup item) {
    return ExpansionTile(
      title: Text(item.title),
      childrenPadding: .all(5),
      children: item.commands.map((e) => _groupItem(e)).toList(),
    );
  }

  Widget _groupItem(IFFCommand command) {
    return GestureDetector(
      onTap: () => widget.onChoosed(command),
      child: Container(
        margin: .only(bottom: 5),
        padding: .symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
          color: context.colorScheme.surfaceContainer,
          borderRadius: .circular(14),
          border: Border.all(color: command.color),
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: .start,
              spacing: 3,
              children: [
                TText.heading(command.title),
                TText.small(command.arg),
                if (command.desc.isNotEmpty) TText.small(command.desc),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
