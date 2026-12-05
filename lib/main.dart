import 'dart:io';

import 'package:ffmpeg_bin/ffmpeg_bin.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/utils/app_util.dart';
import 'package:media_editor/platforms/platform_app.dart';
import 'package:than_pkg_linux/than_pkg_linux.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FFmpegBin.instance.initialize();

  await AppUtil.instance.init();

  if (Platform.isLinux) {
    await ThanPkgLinux.instance.window.setWindowSize(width: 400, height: 500);
    await ThanPkgLinux.instance.window.setWindowTitle(AppUtil.instance.appName);
  }

  runApp(const PlatformApp());
}
