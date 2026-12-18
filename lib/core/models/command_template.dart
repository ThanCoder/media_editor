import 'package:dart_core_extensions/dart_core_extensions.dart';
import 'package:media_editor/core/models/ffcommand.dart';

class CommandTemplateGroup {
  final String title;
  final String description;
  final List<CommandTemplate> templates;

  const new({
    required this.title,
    required this.description,
    required this.templates,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'templates': templates.map((x) => x.toJson()).toList(),
    };
  }

  factory CommandTemplateGroup.fromJson(Map<String, dynamic> json) {
    return CommandTemplateGroup(
      title: json['title'],
      description: json['description'],
      templates: List<CommandTemplate>.from(
        json['templates']?.map((x) => CommandTemplate.fromJson(x)),
      ),
    );
  }
}

class CommandTemplate {
  final String title;
  final List<FFCommand> commands;
  final bool autoAddInOrOutCommands;

  const new({
    required this.title,
    required this.commands,
    this.autoAddInOrOutCommands = true,
  });

  CommandTemplate copyWith({String? title, List<FFCommand>? commands}) {
    return CommandTemplate(
      title: title ?? this.title,
      commands: commands ?? this.commands,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'commands': commands.map((x) => x.toJson()).toList(),
      'autoAddInOrOutCommands': autoAddInOrOutCommands,
    };
  }

  factory CommandTemplate.fromJson(Map<String, dynamic> json) {
    return CommandTemplate(
      title: json['title'],
      commands: List<FFCommand>.from(
        json['commands']?.map((x) => FFCommand.fromJson(x)),
      ),
      autoAddInOrOutCommands: json.getBool([
        'autoAddInOrOutCommands',
      ], def: true),
    );
  }
}
