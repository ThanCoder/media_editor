import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/command_template.dart';
import 'package:media_editor/core/models/ffcommand.dart';
import 'package:media_editor/core/utils/platform_util.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_exec_home.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/bookmark/command_bookmark_drawer.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/command_list_item.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/commands_template_list.dart';
import 'package:media_editor/platforms/pages/ffmpeg/home/recent_template_controller.dart';
import 'package:media_editor/ui/components/t_text.dart';
import 'package:media_editor/ui/index.dart';

class CommandListHome extends StatefulWidget {
  const new({
    super.key,
    this.template,
    this.autoAddInputAndOutputCommand = true,
  });
  final CommandTemplate? template;
  final bool autoAddInputAndOutputCommand;

  @override
  State<CommandListHome> createState() => _CommandListHomeState();
}

class _CommandListHomeState extends State<CommandListHome> {
  @override
  void initState() {
    super.initState();
    final tem = widget.template;
    if (tem != null) {
      list.clear();
      if (widget.autoAddInputAndOutputCommand) {
        list.add(
          .input(
            title: 'Input Media File',
            source: '',
            desc: 'Input Media File',
          ),
        );
      }
      list.addAll(tem.commands);
      if (widget.autoAddInputAndOutputCommand) {
        list.add(
          .output(title: 'Ouput File', source: '', desc: 'Override Output'),
        );
      }
      setState(() {});
    }
  }

  @override
  void dispose() {
    _setRecent();
    super.dispose();
  }

  final _recentCon = RecentTemplateController.instance;

  void _setRecent() {
    _recentCon.setRecent(.new(title: 'Recent Templates', commands: list));
  }

  final list = <FFCommand>[
    .input(title: 'Input Media File', source: '', desc: 'Input Media File'),
    .output(title: 'Ouput File', source: '', desc: 'Override Output'),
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

  void _runCommands(List<FFCommand> commands) async {
    // print(commands.expand((e) => e.toArgs).toList());
    context.push(builder: (context) => CommandExecHome(commands: commands));
  }

  void _onItemClicked(int index, FFCommand item) async {
    if (item.isOutput) {
      _chooseOutputFile(index, item);
      return;
    }
    if (item.isCustom) {
      final command = await showPromptAlertDialog(
        context,
        item.args,
        maxLines: null,
        title: 'Custom Command',
        confirmText: 'Update Command',
        closeText: 'Cancel',
      );
      if (!mounted) return;
      if (command == null) return;
      list[index] = item.copyWith(args: command.replaceAll('\n', '').trim());
      setState(() {});
      return;
    }
  }

  void _chooseVideoFile(int index, FFCommand item) async {
    final path = await PlatformUtil.instance.pickVideoFile(context);
    if (path == null) return;
    if (!mounted) return;
    list[index] = item.copyWith(args: '-i', source: path);
    setState(() {});
  }

  void _chooseAudioFile(int index, FFCommand item) async {
    final path = await PlatformUtil.instance.pickAudioFile(context);
    if (path == null) return;
    if (!mounted) return;
    list[index] = item.copyWith(args: '-i', source: path);
    setState(() {});
  }

  void _chooseOutputFile(int index, FFCommand item) async {
    final sourceName = item.source.getName();
    final name = await showPromptAlertDialog(
      context,
      title: 'Output Name',
      maxLines: null,
      sourceName.emptyOr(_inputName),
      confirmText: 'Change',
    );
    if (name == null) return;
    final outpath = await PlatformUtil.instance.getOutPath(
      name.replaceAll('\n', '').trim(),
    );
    if (!mounted) return;
    list[index] = item.copyWith(source: outpath, args: '-y');
    setState(() {});
  }

  void _onCommandChoosed(FFCommand command) {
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
    if (command.isCustom && foundOuputIndex > 0) {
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
    _runCommands([.custom(args: command, title: 'Untitled')]);
  }

  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 600;
        final body = CustomScrollView(
          slivers: [_appbar(), _headerWidget(), _listWidget()],
        );

        return Scaffold(
          key: _scaffoldKey,
          drawer: isDesktop
              ? null
              : Drawer(
                  child: CommandsTemplateList(onChoosed: _onCommandChoosed),
                ),
          endDrawer: CommandBookmarkDrawer(),
          body: isDesktop
              ? Row(
                  children: [
                    SizedBox(
                      width: 250,
                      child: CommandsTemplateList(onChoosed: _onCommandChoosed),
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
      title: Text(
        widget.template != null ? widget.template!.title : 'Media Editor',
      ),
      actions: [
        if (list.isNotEmpty && _canRun)
          IconButton.filledTonal(
            onPressed: () => _runCommands(list),
            icon: Icon(Icons.play_arrow_outlined),
          ),
        SizedBox(width: 10),
        IconButton(
          onPressed: () {
            final scaff = _scaffoldKey.currentState!;
            if (scaff.hasEndDrawer) {
              if (scaff.isEndDrawerOpen) {
                scaff.closeEndDrawer();
              } else {
                scaff.openEndDrawer();
              }
            }
          },
          icon: Icon(Icons.bookmark_outline_outlined),
        ),
        SizedBox(width: 5),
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
                  _runCommands([.custom(title: 'version', args: '-version')]);
                },
                child: Text('Version'),
              ),
              FilledButton(
                onPressed: () {
                  _runCommands([.custom(title: 'Help', args: '-h')]);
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
