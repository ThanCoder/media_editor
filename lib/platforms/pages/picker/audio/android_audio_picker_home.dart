import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:media_editor/platforms/pages/picker/audio/audio_picker_item.dart';
import 'package:media_editor/ui/components/t_text.dart';
import 'package:media_editor/ui/index.dart';
import 'package:than_pkg_android/than_pkg_android.dart';

import 'audio_picker_folder_list.dart';

enum AndroidAudioPickerViewType {
  allAudio,
  folder;

  String get label => switch (this) {
    AndroidAudioPickerViewType.allAudio => 'All Audios',
    AndroidAudioPickerViewType.folder => 'All Folders',
  };
}

class AndroidAudioPickerHome extends StatefulWidget {
  const new({super.key, required this.cacheDir});
  final Directory cacheDir;

  @override
  State<AndroidAudioPickerHome> createState() => _AndroidAudioPickerHomeState();
}

class _AndroidAudioPickerHomeState extends State<AndroidAudioPickerHome> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  final pkg = ThanPkgAndroid.instance.mediaSelector;
  List<MediaFile> _list = [];
  AndroidAudioPickerViewType type = .allAudio;

  Future<void> _init() async {
    _list = await pkg.fetchAudio();
    _list.sort((a, b) => b.dateAdded.compareTo(a.dateAdded));
    if (!mounted) return;
    setState(() {});
  }

  void _chooseItem(MediaFile item) {
    context.pop(item);
  }

  void _toggleViewType() {
    // final index = AndroidAudioPickerViewType.values.indexWhere(
    //   (e) => e == type,
    // );
    if (type == .allAudio) {
      type = .folder;
    } else {
      type = .allAudio;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Audio Picker'),
        actions: [
          FilledButton(
            onPressed: _toggleViewType,
            child: TText.heading(type.label),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: RefreshIndicator.adaptive(
        onRefresh: _init,
        child: CustomScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: .symmetric(vertical: 10, horizontal: 5),
              sliver: _listWidget(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _listWidget() {
    // folder
    if (type == .folder) {
      return AudioPickerFolderList(
        files: _list,
        cacheDir: widget.cacheDir,
        chooseItem: _chooseItem,
      );
    }
    // all video
    return SliverList.separated(
      separatorBuilder: (context, index) => SizedBox(height: 8),
      itemCount: _list.length,
      itemBuilder: (context, index) => _listItem(_list[index]),
    );
  }

  Widget _listItem(MediaFile item) {
    return GestureDetector(
      onTap: () => _chooseItem(item),
      child: AudioPickerItem(cacheDir: widget.cacheDir, item: item),
    );
  }
}
