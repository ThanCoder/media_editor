import 'package:material_ui/material_ui.dart';

part 'i_ffcommand.dart';

final class FFCommand {
  const new({
    required this.title,
    required this.args,
    required this.desc,
    required this.source,
    required this.type,
    required this.example,
    required this.note,
  });

  final String title;
  final String desc;
  final String args;
  final String source;
  final FFCommandType type;

  /// Example command usage
  final String example;

  /// Additional information or warning
  final String note;

  factory FFCommand.input({
    required String source,
    String title = 'Input',
    String desc = '',
    String example = '',
    String note = '',
  }) => FFCommand(
    title: title,
    args: '-i $source',
    desc: desc,
    source: source,
    type: .input,
    note: note,
    example: example,
  );

  factory FFCommand.output({
    required String source,
    String title = 'Output',
    String desc = '',
    String example = '',
    String note = '',
  }) => FFCommand(
    title: title,
    args: '-y $source',
    desc: desc,
    source: source,
    type: .output,
    note: note,
    example: example,
  );

  factory FFCommand.custom({
    required String args,
    String title = 'Custom Command',
    String desc = '',
    String example = '',
    String note = '',
  }) => FFCommand(
    title: title,
    args: args,
    desc: desc,
    source: args,
    type: .custom,
    note: note,
    example: example,
  );

  FFCommand copyWith({
    String? title,
    String? desc,
    String? args,
    String? source,
    FFCommandType? type,
    String? example,
    String? note,
  }) {
    return FFCommand(
      title: title ?? this.title,
      desc: desc ?? this.desc,
      args: args ?? this.args,
      source: source ?? this.source,
      type: type ?? this.type,
      example: example ?? this.example,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'desc': desc,
      'args': args,
      'source': source,
      'type': type.name,
      'example': example,
      'note': note,
    };
  }

  factory FFCommand.fromJson(Map<String, dynamic> json) {
    return FFCommand(
      title: json['title'],
      desc: json['desc'],
      args: json['args'],
      source: json['source'],
      type: FFCommandType.fromVal(json['type']),
      example: json['example'],
      note: json['note'],
    );
  }
}
