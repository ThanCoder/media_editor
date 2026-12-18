import 'package:material_ui/material_ui.dart';
import 'package:media_editor/ui/index.dart';

class FileInfoMessageSheet extends StatelessWidget {
  const new({super.key, required this.text});
  final String text;

  static Future<void> show(BuildContext context, String text) =>
      showModalBottomSheet(
        context: context,
        showDragHandle: true,
        isScrollControlled: true,
        builder: (context) => FileInfoMessageSheet(text: text),
      );

  @override
  Widget build(BuildContext context) {
    return ScrollableColumn(
      children: [SelectableText(text), SizedBox(height: 80)],
    );
  }
}
