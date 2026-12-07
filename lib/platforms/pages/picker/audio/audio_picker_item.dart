import 'dart:io';

import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:ffmpeg_bin/ffmpeg_bin.dart';
import 'package:flutter/widgets.dart';
import 'package:media_editor/ui/components/loader.dart';
import 'package:media_editor/ui/components/t_text.dart';
import 'package:than_pkg_android/than_pkg_android.dart';

class AudioPickerItem extends StatefulWidget {
  const new({super.key, required this.cacheDir, required this.item});
  final Directory cacheDir;
  final MediaFile item;

  @override
  State<AudioPickerItem> createState() => _AudioPickerItemState();
}

class _AudioPickerItemState extends State<AudioPickerItem> {
  late final _cacheFile = File(widget.cacheDir.join('${widget.item.id}.png'));
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      children: [
        SizedBox(
          width: 90,
          height: 100,
          child: ClipRRect(
            borderRadius: .circular(8),
            child: _itemThumbnail(widget.item),
          ),
        ),
        Expanded(
          child: Column(
            spacing: 4,
            crossAxisAlignment: .start,
            children: [
              Text(
                widget.item.name,
                maxLines: 3,
                overflow: .ellipsis,
                style: TextStyle(fontSize: 12, fontWeight: .bold),
              ),
              TText.heading(widget.item.size.fileSizeLabel()),
            ],
          ),
        ),
      ],
    );
  }

  Widget _itemThumbnail(MediaFile item) {
    final def = Image.asset('assets/logo/ffmpeg_editor.png');
    if (_cacheFile.existsSync()) {
      return Image.file(
        _cacheFile,
        fit: .cover,
        errorBuilder: (context, error, stackTrace) => def,
      );
    }
    return FutureBuilder(
      future: FFmpegBin.instance.ffmpeg.audio.getCoverArtBytes(item.path),
      builder: (context, snapshot) {
        if (snapshot.connectionState == .waiting) {
          return Center(child: Loader());
        }
        final res = snapshot.data;
        if (res != null && res.isOk) {
          final bytes = res.unwrap();
          _cacheFile.writeAsBytesSync(bytes);
          return Image.memory(
            bytes,
            fit: .cover,
            errorBuilder: (context, error, stackTrace) => def,
          );
        }
        return def;
      },
    );
  }
}
