import 'package:media_editor/core/models/ffcommand.dart';

class CommandTemplateGroup {
  final String title;
  final String description;
  final List<CommandTemplate> templates;

  const CommandTemplateGroup({
    required this.title,
    required this.description,
    required this.templates,
  });
}

class CommandTemplate {
  final String title;
  final List<FFCommand> commands;

  const CommandTemplate({required this.title, required this.commands});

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
    };
  }

  factory CommandTemplate.fromJson(Map<String, dynamic> json) {
    return CommandTemplate(
      title: json['title'],
      commands: List<FFCommand>.from(
        json['commands']?.map((x) => FFCommand.fromJson(x)),
      ),
    );
  }
}
