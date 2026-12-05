import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/ffcommand.dart';
import 'package:media_editor/core/utils/platform_util.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_exec_home.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/command_list_item.dart';
import 'package:media_editor/ui/index.dart';

class CommandListHome extends StatefulWidget {
  const new({super.key});

  @override
  State<CommandListHome> createState() => _CommandListHomeState();
}

class _CommandListHomeState extends State<CommandListHome> {
  final list = <FFCommand>[
    .new(title: 'Input File', args: ['-i'], type: .input),
    .new(title: 'Output File', args: ['-y'], type: .output),
  ];
  bool get _canRun {
    return list.any((e) => e.source.isNotEmpty && e.type == .output);
  }

  void _runCommands(List<FFCommand> commands) async {
    context.push(builder: (context) => CommandExecHome(commands: commands));
  }

  void _onItemClicked(int index, FFCommand item) {
    if (item.type == .output) {
      _chooseOutputFile(index, item);
      return;
    }
  }

  void _chooseVideoFile(int index, FFCommand item) async {
    final path = await PlatformUtil.instance.pickVideoFile(context);
    if (path == null) return;
    if (!mounted) return;
    list[index] = item.copyWith(args: ['-i', path], source: path);
    setState(() {});
  }

  void _chooseAudioFile(int index, FFCommand item) async {
    final path = await PlatformUtil.instance.pickAudioFile(context);
    if (path == null) return;
    if (!mounted) return;
    list[index] = item.copyWith(args: ['-i', path], source: path);
    setState(() {});
  }

  void _chooseOutputFile(int index, FFCommand item) async {
    final name = await showPromptAlertDialog(
      context,
      item.source.emptyOr('Untitled'),
      confirmText: 'Change',
    );
    if (name == null) return;
    final outpath = await PlatformUtil.instance.getOutPath(name);
    if (!mounted) return;
    list[index] = item.copyWith(source: name, args: ['-y', outpath]);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [_appbar(), _headerWidget(), _listWidget()],
      ),
    );
  }

  SliverAppBar _appbar() {
    return SliverAppBar(
      title: Text('Media Editor'),
      actions: [
        if (list.isNotEmpty && _canRun)
          IconButton.filledTonal(
            onPressed: () => _runCommands(list),
            icon: Icon(Icons.play_arrow_outlined),
          ),
        SizedBox(width: 10),
      ],
    );
  }

  SliverToBoxAdapter _headerWidget() {
    return SliverToBoxAdapter(
      child: Container(
        margin: .only(bottom: 10, left: 10, right: 10),
        child: Wrap(
          spacing: 5,
          runSpacing: 5,
          children: [
            FilledButton(
              onPressed: () {
                _runCommands([
                  .new(title: 'version', args: ['-version'], type: .info),
                ]);
              },
              child: Text('Version'),
            ),
            FilledButton(
              onPressed: () {
                _runCommands([
                  .new(title: 'Help', args: ['-h'], type: .info),
                ]);
              },
              child: Text('Help'),
            ),
          ],
        ),
      ),
    );
  }

  SliverReorderableList _listWidget() {
    return SliverReorderableList(
      itemCount: list.length,
      onReorderItem: (oldIndex, newIndex) {},
      itemBuilder: (context, index) {
        final item = list[index];
        return _listItem(item, index, context);
      },
    );
  }

  Row _listItem(FFCommand item, int index, BuildContext context) {
    return Row(
      key: Key('$item.title'),
      spacing: 5,
      children: [
        ReorderableDragStartListener(
          index: index,
          child: Icon(Icons.drag_handle_outlined),
        ),
        Expanded(child: _commandItem(item, index)),
      ],
    );
  }

  Widget _commandItem(FFCommand item, int index) {
    return GestureDetector(
      onTap: () => _onItemClicked(index, item),
      child: CommandListItem(
        item: item,
        onRemove: () {
          list.removeAt(index);
          setState(() {});
        },
        actions: [
          if (item.type == .input)
            IconButton(
              onPressed: () => _chooseVideoFile(index, item),
              icon: Icon(Icons.video_file_outlined),
            ),
          if (item.type == .input)
            IconButton(
              onPressed: () => _chooseAudioFile(index, item),
              icon: Icon(Icons.audio_file_outlined),
            ),
        ],
      ),
    );
  }
}
