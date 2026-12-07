import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:media_editor/platforms/pages/picker/video/video_picker_folder_list.dart';
import 'package:media_editor/platforms/pages/picker/video/video_picker_item.dart';
import 'package:media_editor/ui/components/t_text.dart';
import 'package:media_editor/ui/index.dart';
import 'package:than_pkg_android/than_pkg_android.dart';

enum AndroidVideoPickerViewType {
  allVideo,
  folder;

  String get label => switch (this) {
    AndroidVideoPickerViewType.allVideo => 'All Videos',
    AndroidVideoPickerViewType.folder => 'All Folders',
  };
}

class AndroidVideoPickerHome extends StatefulWidget {
  const new({super.key, required this.cacheDir});
  final Directory cacheDir;

  @override
  State<AndroidVideoPickerHome> createState() => _AndroidVideoPickerHomeState();
}

class _AndroidVideoPickerHomeState extends State<AndroidVideoPickerHome> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  final pkg = ThanPkgAndroid.instance.mediaSelector;
  List<MediaFile> _list = [];
  AndroidVideoPickerViewType type = .allVideo;

  Future<void> _init() async {
    _list = await pkg.fetchVideos();
    _list.sort((a, b) => b.dateAdded.compareTo(a.dateAdded));
    if (!mounted) return;
    setState(() {});
  }

  void _chooseItem(MediaFile item) {
    context.pop(item);
  }

  void _toggleViewType() {
    // final index = AndroidVideoPickerViewType.values.indexWhere(
    //   (e) => e == type,
    // );
    if (type == .allVideo) {
      type = .folder;
    } else {
      type = .allVideo;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Video Picker'),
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
      return VideoPickerFolderList(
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
      child: VideoPickerItem(cacheDir: widget.cacheDir, item: item),
    );
  }
}
