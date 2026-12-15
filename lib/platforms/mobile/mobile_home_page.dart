import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/utils/app_util.dart';
import 'package:media_editor/platforms/pages/ffmpeg/buildin_template_sliver_list.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/command_list_home.dart';
import 'package:media_editor/ui/build_context_x.dart';

class MobileHomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<MobileHomePage> createState() => _MobileHomePageState();
}

class _MobileHomePageState extends State<MobileHomePage> {
  @override
  void initState() {
    super.initState();
  }

  ColorScheme get col => Theme.of(context).colorScheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppUtil.instance.appName),
        actions: [
          // if (TPlatform.isDesktop)
          //   IconButton(
          //     onPressed: con.fetchList,
          //     icon: Icon(Icons.refresh_outlined),
          //   ),
        ],
      ),
      body: CustomScrollView(slivers: [BuildinTemplateSliverList()]),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.new_label_outlined),
        onPressed: () {
          context.push(builder: (context) => CommandListHome());
        },
      ),
    );
  }
}
