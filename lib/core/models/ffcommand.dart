import 'package:material_ui/material_ui.dart';

part 'i_ffcommand.dart';

class InputFFCommand extends IFFCommand {
  new({
    required super.title,
    required super.arg,
    required super.desc,
    required super.source,
  });

  @override
  List<String> get toArgs => ['-i', source];

  @override
  Color get color => Colors.teal;
}

class OutputFFCommand extends IFFCommand {
  new({
    required super.title,
    required super.arg,
    required super.desc,
    required super.source,
  });

  @override
  List<String> get toArgs => ['-y', arg];

  @override
  Color get color => Colors.blue;
}

class CustomFFCommand extends IFFCommand {
  new({
    required super.title,
    required super.arg,
    required super.desc,
    required super.source,
  });

  @override
  List<String> get toArgs => [arg];

  @override
  Color get color => Colors.indigo;
}

class CustomFFCommands extends IFFCommand {
  final List<String> args;

  new({
    required super.title,
    required super.arg,
    required super.desc,
    required super.source,
    required this.args,
  });

  @override
  List<String> get toArgs => args;

  @override
  Color get color => Colors.indigo;
}
