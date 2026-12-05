import 'package:material_ui/material_ui.dart';

enum FFCommandType {
  input,
  output,
  info;

  Color get color => switch (this) {
    FFCommandType.input => Colors.green,
    FFCommandType.output => Colors.blue,
    FFCommandType.info => Colors.teal,
  };
}

class FFCommand {
  const FFCommand({
    required this.title,
    this.desc = '',
    required this.args,
    required this.type,
    this.source = '',
  });

  final String title;
  final String desc;
  final List<String> args;
  final String source;
  final FFCommandType type;

  FFCommand copyWith({
    String? title,
    String? desc,
    List<String>? args,
    String? source,
    FFCommandType? type,
  }) {
    return FFCommand(
      title: title ?? this.title,
      desc: desc ?? this.desc,
      args: args ?? this.args,
      source: source ?? this.source,
      type: type ?? this.type,
    );
  }
}
