import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/utils/app_util.dart';
import 'package:media_editor/platforms/pages/ffmpeg/home/buildin_template_sliver_list.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/command_list_home.dart';
import 'package:media_editor/platforms/pages/ffmpeg/home/recent_template.dart';
import 'package:media_editor/platforms/pages/ffmpeg/home/recent_template_controller.dart';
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
    WidgetsBinding.instance.addPostFrameCallback((_) => _init());
  }

  final _recentCon = RecentTemplateController.instance;

  Future<void> _init() async {
    await _recentCon.init();
  }

  ColorScheme get col => Theme.of(context).colorScheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppUtil.instance.appName),
        actions: [
          if (TPlatform.isDesktop)
            IconButton(onPressed: _init, icon: Icon(Icons.refresh_outlined)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: RefreshIndicator.adaptive(
          onRefresh: _init,
          child: CustomScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            slivers: [RecentTemplate(), BuildinTemplateSliverList()],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.new_label_outlined),
        onPressed: () {
          context.push(builder: (context) => CommandListHome());
        },
      ),
    );
  }
}
