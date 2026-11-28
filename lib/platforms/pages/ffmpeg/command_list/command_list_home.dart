import 'package:material_ui/material_ui.dart';
import 'package:media_editor/ui/index.dart';

class FFCommand {
  final String title;
  final String desc;
  final String args;

  const FFCommand({required this.title, this.desc = '', required this.args});
}

class CommandListHome extends StatefulWidget {
  const new({super.key});

  @override
  State<CommandListHome> createState() => _CommandListHomeState();
}

class _CommandListHomeState extends State<CommandListHome> {
  final list = <FFCommand>[
    .new(title: 'title', args: 'args'),
    .new(title: 'two', args: 'args'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: CustomScrollView(
        slivers: [
          SliverReorderableList(
            itemCount: list.length,
            onReorderItem: (oldIndex, newIndex) {},
            itemBuilder: (context, index) {
              final item = list[index];
              return Row(
                key: Key('$item.title'),
                spacing: 5,
                children: [
                  ReorderableDragStartListener(
                    index: index,
                    child: Icon(Icons.drag_handle_outlined),
                  ),
                  Container(
                    margin: .only(bottom: 10),
                    padding: .all(10),
                    decoration: BoxDecoration(
                      color: context.colorScheme.surfaceContainer,
                      borderRadius: .circular(14),
                    ),
                    child: Row(children: [Text(item.title)]),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
