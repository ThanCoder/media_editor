import 'dart:io';

import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/platforms/pages/picker/video/video_picker_folder_result_page.dart';
import 'package:media_editor/ui/build_context_x.dart';
import 'package:than_pkg_android/core/selectors/media/media_file.dart';

class VideoPickerFolderList extends StatefulWidget {
  const new({
    super.key,
    required this.files,
    required this.cacheDir,
    required this.chooseItem,
  });
  final Directory cacheDir;
  final List<MediaFile> files;
  final void Function(MediaFile item) chooseItem;

  @override
  State<VideoPickerFolderList> createState() => _VideoPickerFolderListState();
}

class _VideoPickerFolderListState extends State<VideoPickerFolderList> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void didUpdateWidget(covariant VideoPickerFolderList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.files.length != widget.files.length) {
      _init();
    }
  }

  final Map<String, List<MediaFile>> groups = {};

  void _init() {
    for (var e in widget.files) {
      groups.putIfAbsent(e.path.pathBuf.parent.basename, () => []).add(e);
    }
    setState(() {});
  }

  void _chooseFolder(String name, List<MediaFile> list) async {
    context.push(
      builder: (context) => VideoPickerFolderResultPage(
        name: name,
        list: list,
        chooseItem: (item) {
          context.pop();
          widget.chooseItem(item);
        },
        cacheDir: widget.cacheDir,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final entries = groups.entries.toList();

    return SliverList.separated(
      separatorBuilder: (context, index) => SizedBox(height: 8),
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final e = entries[index];
        return _folderItem(e.key, e.value);
      },
    );
  }

  Widget _folderItem(String name, List<MediaFile> list) {
    return GestureDetector(
      onTap: () => _chooseFolder(name, list),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            height: 90,
            child: Icon(Icons.folder_outlined, size: 90),
          ),
          Column(
            crossAxisAlignment: .start,
            spacing: 4,
            children: [
              Text(
                name,
                overflow: .clip,
                maxLines: 2,
                style: TextStyle(fontSize: 13, fontWeight: .bold),
              ),
              Text('Files: ${list.length}'),
            ],
          ),
        ],
      ),
    );
  }
}
