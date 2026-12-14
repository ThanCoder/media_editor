import 'package:material_ui/material_ui.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/bookmark/command_bookmark_controller.dart';

class CommandBookmarkDrawer extends StatefulWidget {
  const new({super.key});

  @override
  State<CommandBookmarkDrawer> createState() => _CommandBookmarkDrawerState();
}

class _CommandBookmarkDrawerState extends State<CommandBookmarkDrawer> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _init());
  }

  @override
  void dispose() {
    _con.dispose();
    super.dispose();
  }

  final _con = CommandBookmarkController.instance;

  Future<void> _init() async {
    await _con.init();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(child: CustomScrollView(slivers: [])),
    );
  }
}
