import 'package:cfb_store/cfb_store.dart';
import 'package:media_editor/core/i_controller/i_controller.dart';
import 'package:media_editor/core/utils/app_util.dart';

class CommandBookmarkControllerLoaded extends IControllerEvent {}

class CommandBookmarkController extends IController {
  static final CommandBookmarkController instance =
      CommandBookmarkController._();
  CommandBookmarkController._();
  factory CommandBookmarkController() => instance;
  final _bookmarkName = 'commands-bookmark.cfb';

  String get _cfPath =>
      AppUtil.instance.getPlatformExternalConfigPath(_bookmarkName);
  final _cf = CFBStore();

  @override
  Future<void> init() async {
    await _cf.open(_cfPath);

    addEvent(CommandBookmarkControllerLoaded());
  }

  @override
  Future<void> dispose() {
    _cf.close();
    return super.dispose();
  }
}
