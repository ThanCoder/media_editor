import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/ffcommand.dart';
import 'package:media_editor/core/utils/platform_util.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_exec_home.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/buildin_commands.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/command_list_item.dart';
import 'package:media_editor/ui/components/t_text.dart';
import 'package:media_editor/ui/index.dart';

class CommandListHome extends StatefulWidget {
  const new({super.key});

  @override
  State<CommandListHome> createState() => _CommandListHomeState();
}

class _CommandListHomeState extends State<CommandListHome> {
  final list = <IFFCommand>[
    .input(title: 'Input Media File', arg: 'i-', desc: 'Input Media File'),
    .output(title: 'Ouput File', arg: '-y', desc: 'Override Output'),
  ];
  bool get _canRun {
    if (list.isEmpty) return false;

    bool foundInput = (list.first.isInput && list.first.source.isNotEmpty);
    // bool foundOutput = (list.last.isOutput && list.last.source.isNotEmpty);
    return foundInput;
  }

  String get _inputName {
    if (list.isNotEmpty) {
      if (list.first.isInput && list.first.source.isNotEmpty) {
        return list.first.source.getName(withExt: false);
      }
    }
    return 'name.m4a';
  }

  void _runCommands(List<IFFCommand> commands) async {
    context.push(builder: (context) => CommandExecHome(commands: commands));
  }

  void _onItemClicked(int index, IFFCommand item) async {
    if (item.isOutput) {
      _chooseOutputFile(index, item);
      return;
    }
    if (item.isCustom) {
      final command = await showPromptAlertDialog(
        context,
        item.arg,
        title: 'Custom Command',
        confirmText: 'Update Command',
        closeText: 'Cancel',
      );
      if (!mounted) return;
      if (command == null) return;
      list[index] = item.copyWith(arg: command);
      setState(() {});
      return;
    }
    if (item.isCustoms) {
      final cmd = item as CustomFFCommands;
      final command = await showPromptAlertDialog(
        context,
        cmd.args.join(' '),
        maxLines: null,
        title: 'Custom Commands',
        confirmText: 'Update Commands',
        closeText: 'Cancel',
      );
      if (!mounted) return;
      if (command == null) return;
      list[index] = cmd.copyWith(args: command.split(' '));
      setState(() {});
      return;
    }
  }

  void _chooseVideoFile(int index, IFFCommand item) async {
    final path = await PlatformUtil.instance.pickVideoFile(context);
    if (path == null) return;
    if (!mounted) return;
    list[index] = item.copyWith(arg: path, source: path);
    setState(() {});
  }

  void _chooseAudioFile(int index, IFFCommand item) async {
    final path = await PlatformUtil.instance.pickAudioFile(context);
    if (path == null) return;
    if (!mounted) return;
    list[index] = item.copyWith(arg: path, source: path);
    setState(() {});
  }

  void _chooseOutputFile(int index, IFFCommand item) async {
    final name = await showPromptAlertDialog(
      context,
      title: 'Output Name',
      item.source.emptyOr(_inputName),
      confirmText: 'Change',
    );
    if (name == null) return;
    final outpath = await PlatformUtil.instance.getOutPath(name);
    if (!mounted) return;
    list[index] = item.copyWith(source: name, arg: outpath);
    setState(() {});
  }

  void _onCommandChoosed(IFFCommand command) {
    final foundInputIndex = list.indexWhere((e) => e.isInput);
    final foundOuputIndex = list.indexWhere((e) => e.isOutput);
    // input
    if (command.isInput) {
      if (foundInputIndex != -1) {
        list.insert(foundInputIndex + 1, command);
      } else {
        list.insert(0, command);
      }
      setState(() {});
      return;
    }
    // custom
    if ((command.isCustom || command.isCustoms) && foundOuputIndex > 0) {
      list.insert(foundOuputIndex, command);
      setState(() {});
      return;
    }
    list.add(command);
    setState(() {});
    return;
  }

  void _showCustomCommand() async {
    final command = await showPromptAlertDialog(
      context,
      '-h',
      maxLines: null,
      title: 'Custom Commands',
      confirmText: 'Exec Commands',
      closeText: 'Cancel',
    );
    if (command == null) return;
    _runCommands([.customs(args: command.split(' '))]);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 600;
        final body = CustomScrollView(
          slivers: [_appbar(), _headerWidget(), _listWidget()],
        );

        return Scaffold(
          drawer: isDesktop
              ? null
              : Drawer(child: BuildinCommands(onChoosed: _onCommandChoosed)),
          body: isDesktop
              ? Row(
                  children: [
                    SizedBox(
                      width: 250,
                      child: BuildinCommands(onChoosed: _onCommandChoosed),
                    ),
                    VerticalDivider(),
                    Expanded(child: body),
                  ],
                )
              : body,
          floatingActionButton: !_canRun
              ? null
              : FloatingActionButton(
                  onPressed: () => _runCommands(list),
                  child: Icon(Icons.play_arrow_outlined),
                ),
        );
      },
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
        child: SingleChildScrollView(
          scrollDirection: .horizontal,
          child: Row(
            spacing: 5,
            // runSpacing: 5,
            children: [
              FilledButton(
                onPressed: () {
                  _runCommands([.custom(title: 'version', arg: '-version')]);
                },
                child: Text('Version'),
              ),
              FilledButton(
                onPressed: () {
                  _runCommands([.custom(title: 'Help', arg: '-h')]);
                },
                child: Text('Help'),
              ),
              FilledButton(
                onPressed: _showCustomCommand,
                child: Text('Custom Commmand'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _listWidget() {
    if (list.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Container(
            padding: .symmetric(vertical: 10, horizontal: 12),
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainer,
              borderRadius: .circular(14),
            ),
            child: TText.heading('List Empty Choose Commands'),
          ),
        ),
      );
    }
    return SliverReorderableList(
      itemCount: list.length,
      onReorderItem: (oldIndex, newIndex) {},
      itemBuilder: (context, index) {
        final item = list[index];
        return _listItem(item, index, context);
      },
    );
  }

  Row _listItem(IFFCommand item, int index, BuildContext context) {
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

  Widget _commandItem(IFFCommand item, int index) {
    return GestureDetector(
      onTap: () => _onItemClicked(index, item),
      child: CommandListItem(
        item: item,
        onRemove: () {
          list.removeAt(index);
          setState(() {});
        },
        actions: [
          if (item.isInput)
            IconButton(
              onPressed: () => _chooseVideoFile(index, item),
              icon: Icon(Icons.video_file_outlined),
            ),
          if (item.isInput)
            IconButton(
              onPressed: () => _chooseAudioFile(index, item),
              icon: Icon(Icons.audio_file_outlined),
            ),
        ],
      ),
    );
  }
}
