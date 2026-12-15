import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/command_template.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/command_list_home.dart';
import 'package:media_editor/ui/build_context_x.dart';

class CommandTemplateListPage extends StatelessWidget {
  const CommandTemplateListPage({
    super.key,
    required this.title,
    required this.templates,
  });

  final String title;
  final List<CommandTemplate> templates;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(title),
            SizedBox(width: 10),
            Container(
              padding: .symmetric(vertical: 4, horizontal: 6),
              decoration: BoxDecoration(
                color: context.colorScheme.tertiary,
                borderRadius: .circular(20),
              ),
              child: Text(
                '${templates.length}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: .bold,
                  color: context.colorScheme.onTertiary,
                ),
              ),
            ),
          ],
        ),
      ),
      body: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(height: 8),
        padding: const EdgeInsets.all(12),
        itemCount: templates.length,
        itemBuilder: (context, index) {
          final template = templates[index];
          String subtitle = 'Commands: ${template.commands.length}';
          if (template.commands.isNotEmpty) {
            final cmd = template.commands.first;
            // subtitle = cmd.desc;
            subtitle = '${cmd.args}\n${cmd.desc}';
          }

          return ListTile(
            shape: RoundedRectangleBorder(borderRadius: .circular(14)),
            tileColor: context.colorScheme.surfaceContainer,
            title: Text(template.title),
            subtitle: Text(
              subtitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: .w400,
                color: context.colorScheme.tertiary,
              ),
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              context.push(
                builder: (context) => CommandListHome(template: template),
              );
            },
          );
        },
      ),
    );
  }
}
