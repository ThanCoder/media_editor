import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/ffcommand.dart';
import 'package:media_editor/ui/build_context_x.dart';
import 'package:media_editor/ui/components/t_text.dart';

class CommandListItem extends StatelessWidget {
  const new({
    super.key,
    required this.item,
    required this.actions,
    required this.onRemove,
  });
  final IFFCommand item;
  final List<Widget> actions;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .only(bottom: 10),
      padding: .all(10),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
        borderRadius: .circular(14),
        border: Border.all(color: item.color),
      ),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 8,
        children: [
          Row(
            spacing: 5,
            children: [
              TText.heading(item.title),
              Spacer(),
              ...actions,
              IconButton(
                onPressed: onRemove,
                icon: Icon(
                  Icons.remove_circle_outline_outlined,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          SelectableText(
            item.arg,
            style: TextStyle(fontSize: 12, fontWeight: .w300),
          ),
        ],
      ),
    );
  }
}
