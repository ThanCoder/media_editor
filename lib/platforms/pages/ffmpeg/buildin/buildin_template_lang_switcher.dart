import 'package:material_ui/material_ui.dart';
import 'package:media_editor/core/utils/app_util.dart';
import 'package:media_editor/keys.dart';
import 'package:media_editor/platforms/pages/ffmpeg/buildin/buildin_templates.dart';
import 'package:media_editor/ui/components/t_text.dart';
import 'package:media_editor/ui/index.dart';

class BuildinTemplateLangSwitcher extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: buildinTemplateLangNotifier,
      builder: (context, value, child) {
        return SwitchListTile.adaptive(
          shape: RoundedRectangleBorder(borderRadius: .circular(14)),
          tileColor: context.colorScheme.surfaceContainer,
          title: Text('မြန်မာဘာသာ Template'),
          subtitle: TText.small('Template Language'),
          value: buildinTemplateLangNotifier.value == .myanmar,
          onChanged: (value) {
            if (value) {
              buildinTemplateLangNotifier.value = .myanmar;
            } else {
              buildinTemplateLangNotifier.value = .english;
            }
            AppUtil.instance.config.putAndWriteAll(
              buildinTemplateLangKey,
              buildinTemplateLangNotifier.value.name,
            );
          },
        );
      },
    );
  }
}
