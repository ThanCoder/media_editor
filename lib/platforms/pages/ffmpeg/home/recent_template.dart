import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/i_controller/i_controller.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/command_list_home.dart';
import 'package:media_editor/platforms/pages/ffmpeg/home/recent_template_controller.dart';
import 'package:media_editor/ui/build_context_x.dart';
import 'package:media_editor/ui/components/t_text.dart';

class RecentTemplate extends StatefulWidget {
  const new({super.key});

  @override
  State<RecentTemplate> createState() => _RecentTemplateState();
}

class _RecentTemplateState extends State<RecentTemplate> {
  final _con = RecentTemplateController();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _con.events.whereType<RecentTemplateControllerLoaded>(),
      builder: (context, asyncSnapshot) {
        return SliverMainAxisGroup(
          slivers: [
            if (_con.template != null)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(children: [TText.heading('Recent Template')]),
                    ],
                  ),
                ),
              ),
            if (_con.template != null)
              SliverToBoxAdapter(child: _recentTemplate()),
          ],
        );
      },
    );
  }

  Widget _recentTemplate() {
    final template = _con.template!;
    return ListTile(
      shape: RoundedRectangleBorder(borderRadius: .circular(14)),
      tileColor: context.colorScheme.surfaceContainer,
      title: Text(template.title),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {
        context.push(
          builder: (context) => CommandListHome(
            template: template,
            autoAddInputAndOutputCommand: false,
          ),
        );
      },
    );
  }
}
