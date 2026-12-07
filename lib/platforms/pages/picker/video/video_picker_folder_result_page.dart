import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:media_editor/platforms/pages/picker/video/video_picker_item.dart';
import 'package:than_pkg_android/than_pkg_android.dart';

class VideoPickerFolderResultPage extends StatelessWidget {
  const new({
    super.key,
    required this.name,
    required this.list,
    required this.chooseItem,
    required this.cacheDir,
  });
  final Directory cacheDir;
  final String name;
  final List<MediaFile> list;
  final void Function(MediaFile item) chooseItem;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(height: 8),
        itemCount: list.length,
        itemBuilder: (context, index) => _listItem(list[index]),
      ),
    );
  }

  Widget _listItem(MediaFile item) {
    return GestureDetector(
      onTap: () => chooseItem(item),
      child: VideoPickerItem(cacheDir: cacheDir, item: item),
    );
  }
}
