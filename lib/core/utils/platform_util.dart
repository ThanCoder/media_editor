import 'dart:io';

import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/utils/app_util.dart';
import 'package:media_editor/platforms/pages/picker/audio/android_audio_picker_home.dart';
import 'package:media_editor/platforms/pages/picker/video/android_video_picker_home.dart';
import 'package:media_editor/ui/build_context_x.dart';
import 'package:than_pkg_android/than_pkg_android.dart';
import 'package:than_pkg_linux/than_pkg_linux.dart';

class PlatformUtil {
  static final PlatformUtil instance = PlatformUtil._();
  PlatformUtil._();
  factory PlatformUtil() => instance;

  final _appUtil = AppUtil.instance;

  Future<void> launchUrl(String url) async {
    if (Platform.isLinux) {
      await ThanPkgLinux.instance.launcher.launchUrl(url);
      return;
    }
    if (Platform.isAndroid) {
      await ThanPkgAndroid.instance.launchHandler.launchUrl(url);
      return;
    }
  }

  Future<String> getOutPath(String name) async {
    if (Platform.isLinux) {
      final p = await ThanPkgLinux.instance.pathHandler.getDownloadsDirectory();
      final dir = Directory(p!.join(AppUtil.instance.appName));
      if (!dir.existsSync()) {
        dir.createSync();
      }
      return dir.join(name);
    }
    if (Platform.isAndroid) {
      final p = ThanPkgAndroid.instance.pathHandler.getDownloadPath();
      final dir = Directory(p.join(AppUtil.instance.appName));
      if (!dir.existsSync()) {
        dir.createSync();
      }
      return dir.join(name);
    }

    throw UnsupportedError('Only Supported -> `android`,`linux`');
  }

  String getRootDir() {
    if (Platform.isLinux) {
      return Platform.environment['HOME'] ?? '';
    }
    return ThanPkgAndroid.instance.pathHandler.getDeviceStoragePath();
  }

  Future<bool> reqStoragePermission() async {
    if (Platform.isAndroid) {
      final pkg = ThanPkgAndroid.instance.storagePermissionHandler;
      if (!await pkg.isStoragePermissionGranted()) {
        await pkg.requestStoragePermission();
        return false;
      }
    }
    return true;
  }

  Future<String?> pickVideoFile(BuildContext context) async {
    if (Platform.isLinux) {
      final res = await FilePicker.pickFile(
        initialDirectory: Platform.environment['HOME']!.join('Videos'),
        type: .video,
      );
      return res?.path;
    }
    if (Platform.isAndroid) {
      if (!await reqStoragePermission()) return null;
      if (!context.mounted) return null;
      final file = await context.push<MediaFile>(
        builder: (context) => AndroidVideoPickerHome(
          cacheDir: Directory(_appUtil.getPlatformCachePath()),
        ),
      );
      if (file != null) {
        return file.path;
      }
    }
    return null;
  }

  Future<String?> pickAudioFile(BuildContext context) async {
    if (Platform.isLinux) {
      final res = await FilePicker.pickFile(
        initialDirectory: Platform.environment['HOME']!.join('Music'),
        type: .audio,
      );
      return res?.path;
    }
    if (Platform.isAndroid) {
      if (!await reqStoragePermission()) return null;
      if (!context.mounted) return null;
      final file = await context.push<MediaFile>(
        builder: (context) => AndroidAudioPickerHome(
          cacheDir: Directory(_appUtil.getPlatformCachePath()),
        ),
      );
      if (file != null) {
        return file.path;
      }
    }
    return null;
  }
}
