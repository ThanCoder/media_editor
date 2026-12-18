import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:ffmpeg_bin/ffmpeg_bin.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/command_template.dart';
import 'package:media_editor/core/models/ffcommand.dart';
import 'package:media_editor/core/utils/platform_util.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_exec_home.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/bookmark/command_bookmark_drawer.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/command_list_item.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/commands_template_list.dart';
import 'package:media_editor/platforms/pages/ffmpeg/command_list/file_info_message_sheet.dart';
import 'package:media_editor/platforms/pages/ffmpeg/home/recent_template_controller.dart';
import 'package:media_editor/ui/components/t_text.dart';
import 'package:media_editor/ui/index.dart';
import 'package:yaml_writer/yaml_writer.dart';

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
      _commands.clear();
      if (widget.autoAddInputAndOutputCommand) {
        _commands.add(
          .input(
            title: 'Input Media File',
            source: '',
            desc: 'Input Media File',
          ),
        );
      }
      _commands.addAll(tem.commands);
      if (widget.autoAddInputAndOutputCommand) {
        _commands.add(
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
    _recentCon.setRecent(.new(title: 'Recent Templates', commands: _commands));
  }

  final _commands = <FFCommand>[
    .input(title: 'Input Media File', source: '', desc: 'Input Media File'),
    .output(title: 'Ouput File', source: '', desc: 'Override Output'),
  ];
  bool get _canRun {
    if (_commands.isEmpty) return false;

    bool foundInput =
        (_commands.first.isInput && _commands.first.source.isNotEmpty);
    // bool foundOutput = (list.last.isOutput && list.last.source.isNotEmpty);
    return foundInput;
  }

  String get _inputName {
    if (_commands.isNotEmpty) {
      if (_commands.first.isInput && _commands.first.source.isNotEmpty) {
        return _commands.first.source.getName(withExt: false);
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
    // is custom command
    if (item.isCustom) {
      final source = item.source.emptyOr(item.args);
      final command = await showPromptAlertDialog(
        context,
        props: .new(
          promptText: source,
          maxLines: null,
          title: 'Custom Commands',
          confirmText: 'Update Commands',
          closeText: 'Cancel',
          barrierDismissible: false,
          // onChanged: (controller, text) {
          //   if (text.isEmpty) return;
          //   controller.text = text.replaceAll('\\', '');
          // },
        ),
      );
      if (!mounted) return;
      if (command == null) return;
      _commands[index] = item.copyWith(
        args: command.trim().replaceAll('\n', ''),
        source: command,
      );
      setState(() {});
      return;
    }
  }

  void _chooseVideoFile(int index, FFCommand item) async {
    final path = await PlatformUtil.instance.pickVideoFile(context);
    if (path == null) return;
    if (!mounted) return;
    _commands[index] = item.copyWith(args: '-i', source: path);
    setState(() {});
  }

  void _chooseAudioFile(int index, FFCommand item) async {
    final path = await PlatformUtil.instance.pickAudioFile(context);
    if (path == null) return;
    if (!mounted) return;
    _commands[index] = item.copyWith(args: '-i', source: path);
    setState(() {});
  }

  void _showFileInfo(FFCommand item) async {
    final res = await FFmpegBin.instance.ffprobe.getInfoMap(item.source);
    if (!mounted) return;
    res.onResult(
      onErr: (err) {
        showErrorDialog(context, err);
      },
      onOk: (val) {
        final text = YamlWriter().write(val);
        FileInfoMessageSheet.show(context, text);
      },
    );
  }

  void _chooseOutputFile(int index, FFCommand item) async {
    final sourceName = item.source.getName();
    final name = await showPromptAlertDialog(
      context,
      props: .new(
        promptText: sourceName.emptyOr(_inputName),
        title: 'Output Name',
        maxLines: null,
        confirmText: 'Change',
      ),
    );
    if (name == null) return;
    final outpath = await PlatformUtil.instance.getOutPath(
      name.replaceAll('\n', '').trim(),
    );
    if (!mounted) return;
    _commands[index] = item.copyWith(source: outpath, args: '-y');
    setState(() {});
  }

  void _onCommandChoosed(FFCommand command) {
    final foundInputIndex = _commands.indexWhere((e) => e.isInput);
    final foundOuputIndex = _commands.indexWhere((e) => e.isOutput);
    // input
    if (command.isInput) {
      if (foundInputIndex != -1) {
        _commands.insert(foundInputIndex + 1, command);
      } else {
        _commands.insert(0, command);
      }
      setState(() {});
      return;
    }
    // custom
    if (command.isCustom && foundOuputIndex > 0) {
      _commands.insert(foundOuputIndex, command);
      setState(() {});
      return;
    }
    _commands.add(command);
    setState(() {});
    return;
  }

  void _showCustomCommand() async {
    final command = await showPromptAlertDialog(
      context,
      props: .new(
        promptText: '-h',
        maxLines: null,
        title: 'Custom Commands',
        confirmText: 'Exec Commands',
        closeText: 'Cancel',
      ),
    );
    if (command == null) return;
    _runCommands([.custom(args: command, title: 'Untitled')]);
  }

  void _showAllCommands() {
    final promptText = _commands
        .expand((e) => e.toArgs)
        .where((e) => e.isNotEmpty)
        .toList();
    showPromptAlertDialog(
      context,
      props: .new(
        promptText: promptText.join(','),
        confirmText: 'Ok',
        title: 'All Commands',
      ),
    );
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
                  onPressed: () => _runCommands(_commands),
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
        IconButton.filledTonal(
          onPressed: _showAllCommands,
          icon: Icon(Icons.document_scanner_outlined),
        ),
        SizedBox(width: 10),
        if (_commands.isNotEmpty && _canRun)
          IconButton.filledTonal(
            onPressed: () => _runCommands(_commands),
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
    if (_commands.isEmpty) {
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
      itemCount: _commands.length,
      onReorderItem: (oldIndex, newIndex) {},
      itemBuilder: (context, index) {
        final item = _commands[index];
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
    return CommandListItem(
      item: item,
      onEdit: () => _onItemClicked(index, item),
      onRemove: () {
        _commands.removeAt(index);
        setState(() {});
      },
      actions: [
        if (item.isInput && item.source.isNotEmpty)
          IconButton(
            onPressed: () => _showFileInfo(item),
            icon: Icon(Icons.info_outline_rounded),
          ),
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
    );
  }
}
