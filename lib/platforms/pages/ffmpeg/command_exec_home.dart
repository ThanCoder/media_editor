import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ffmpeg_bin/ffmpeg_bin.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/models/ffcommand.dart';
import 'package:media_editor/ui/dialog/index.dart';
import 'package:than_pkg_android/than_pkg_android.dart';

class CommandExecHome extends StatefulWidget {
  const new({super.key, required this.commands});
  final List<FFCommand> commands;

  @override
  State<CommandExecHome> createState() => _CommandExecHomeState();
}

class _CommandExecHomeState extends State<CommandExecHome> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _exec());
  }

  final _controller = ScrollController();

  @override
  void dispose() {
    try {
      if (_processId != -1) {
        FFmpegBin.instance.killPid(_processId);
      }
      _controller.dispose();
      _resultStream.close();
      _loadingStream.close();
      _jumpScrollendTimer?.cancel();
      // _temOutFile.deleteSafe();
    } catch (_) {}
    super.dispose();
  }

  final _result = <String>[];
  final _resultStream = StreamController<List<String>>.broadcast();

  int _processId = -1;
  bool _isLoading = false;
  bool _isErrLog = false;
  final _loadingStream = StreamController<bool>.broadcast();

  Future<void> _exec() async {
    _processId = -1;
    _result.clear();
    _isLoading = true;
    _isErrLog = false;
    _loadingStream.add(_isLoading);

    final args = widget.commands
        .expand((e) => e.toArgs)
        .where((e) => e.isNotEmpty)
        .toList();
    _result.add(args.join(' '));
    _resultStream.add(_result);

    final res = await FFmpegBin.instance.ffmpeg.start(args);

    res.onResult(
      onErr: (err) {
        if (!mounted) return;
        showErrorDialog(context, err);
      },
      onOk: (val) async {
        _processId = val.pid;
        val.stdout.transform(utf8.decoder).listen((str) {
          _result.add(str);
          if (mounted) {
            _resultStream.add(_result);
          }
          _jumpScrollend();
        });
        // final errMsgB = StringBuffer();

        val.stderr.transform(utf8.decoder).listen((str) {
          _result.add(str);
          if (mounted) {
            _resultStream.add(_result);
          }
          _jumpScrollend();
        });

        final exitCode = await val.exitCode;
        if (!mounted) return;
        _result.add('exitCode: $exitCode');
        _result.add(args.join(' '));
        _resultStream.add(_result);
        _isLoading = false;
        _isErrLog = exitCode != 0;
        _loadingStream.add(_isLoading);
        _jumpScrollend(force: true);

        if (exitCode == 0) {
          // success
          if (!mounted) return;
          setState(() {});
          showSuccessDialog(context, 'Successfully');
          // scan android  meddia
          if (Platform.isAndroid) {
            for (var e in widget.commands) {
              if (e.isOutput) {
                await ThanPkgAndroid.instance.mediaSelector.scanFile(e.source);
              }
            }
          }
        }
      },
    );
  }

  Timer? _jumpScrollendTimer;

  bool _isNearBottom() {
    if (!_controller.hasClients) return true;
    final pos = _controller.position;
    return (pos.maxScrollExtent - pos.pixels) <= 120;
  }

  void _jumpScrollend({bool force = false}) {
    _jumpScrollendTimer?.cancel();

    if (!force && !_isNearBottom()) return;

    _jumpScrollendTimer = Timer(const Duration(milliseconds: 80), () {
      if (!mounted || !_controller.hasClients) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_controller.hasClients) return;
        final maxExtent = _controller.position.maxScrollExtent;
        if (maxExtent > 0) {
          _controller.jumpTo(maxExtent);
        }
      });
    });
  }

  void _reload() async {
    if (_processId != -1) {
      FFmpegBin.instance.killPid(_processId);
    }
    _exec();
  }

  void _copyResult() async {
    await Clipboard.setData(.new(text: _result.join('\n')));
    if (!mounted) return;
    showSnackbar(context, 'Copied');
  }

  @override
  Widget build(BuildContext context) {
    // print(widget.commands.expand((e) => e.toArgs).toList());
    return Scaffold(
      body: CustomScrollView(
        controller: _controller,
        slivers: [
          _appbar(),
          SliverPadding(
            padding: .symmetric(vertical: 10, horizontal: 12),
            sliver: _listWidget(),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
    );
  }

  SliverAppBar _appbar() {
    return SliverAppBar(
      // snap: true,
      floating: true,
      pinned: true,
      title: Text('Commands Exec'),
      actions: [
        StreamBuilder(
          stream: _loadingStream.stream,
          builder: (context, asyncSnapshot) {
            return IconButton.filledTonal(
              onPressed: _isLoading ? null : _reload,
              icon: Icon(Icons.replay_outlined),
            );
          },
        ),
        SizedBox(width: 10),
        IconButton(onPressed: _copyResult, icon: Icon(Icons.copy_all_outlined)),
        SizedBox(width: 10),
      ],
    );
  }

  Widget _listWidget() {
    return StreamBuilder(
      stream: _resultStream.stream,
      builder: (context, asyncSnapshot) {
        if (_result.isEmpty) {
          return SliverFillRemaining(child: Center(child: Text('List Empty!')));
        }
        return SliverList.builder(
          itemCount: _result.length,
          itemBuilder: (context, index) => _listItem(_result[index]),
        );
      },
    );
  }

  Widget _listItem(String item) {
    return SelectableText(
      item,
      style: TextStyle(color: _isErrLog ? Colors.red : Colors.green),
    );
  }
}
