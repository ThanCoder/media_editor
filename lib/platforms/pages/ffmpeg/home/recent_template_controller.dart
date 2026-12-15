import 'package:cfb_store/cfb_store.dart';
import 'package:media_editor/core/i_controller/i_controller.dart';
import 'package:media_editor/core/models/command_template.dart';
import 'package:media_editor/core/utils/app_util.dart';

class RecentTemplateControllerLoaded extends IControllerEvent {}

class RecentTemplateController extends IController {
  static final RecentTemplateController instance = RecentTemplateController._();
  RecentTemplateController._();
  factory RecentTemplateController() => instance;

  String get _cfPath =>
      AppUtil.instance.getPlatformExternalConfigPath('recent-template.cbf');
  final _cf = CFBStore();

  CommandTemplate? template;

  @override
  Future<void> init() async {
    await _cf.open(_cfPath);

    final json = _cf.getMap('template');
    if (json.isEmpty) return;
    template = .fromJson(json);

    addEvent(RecentTemplateControllerLoaded());
  }

  void setRecent(CommandTemplate tem) async {
    template = tem;
    final val = tem.toJson();
    await _cf.putAndWriteAll('template', val);
    addEvent(RecentTemplateControllerLoaded());
  }
}
