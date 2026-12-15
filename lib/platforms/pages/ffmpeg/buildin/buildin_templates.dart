import 'package:material_ui/material_ui.dart';
import 'package:media_editor/platforms/pages/ffmpeg/buildin/buildin_templates_myanmar.dart';
import 'package:media_editor/platforms/pages/ffmpeg/buildin/buildin_templates_myanmar_english.dart';
import 'package:media_editor/core/models/command_template.dart';

extension CommandTemplateListX on List<CommandTemplate> {
  void sortTitle({bool a2z = true}) {
    sort((a, b) {
      if (a2z) {
        return a.title.compareTo(b.title);
      } else {
        return b.title.compareTo(a.title);
      }
    });
  }
}

enum TemplateLang {
  english,
  myanmar;

  List<CommandTemplateGroup> get templates => switch (this) {
    TemplateLang.english => buildinEnglishTemplates,
    TemplateLang.myanmar => buildinMyanmarTemplates,
  };
}

final buildinTemplateLangNotifier = ValueNotifier<TemplateLang>(.myanmar);
List<CommandTemplateGroup> get buildinTemplates =>
    buildinTemplateLangNotifier.value.templates;
