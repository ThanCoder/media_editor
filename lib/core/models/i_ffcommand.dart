part of 'ffcommand.dart';

sealed class IFFCommand {
  final String title;
  final String desc;
  final String arg;
  final String source;
  const new({
    required this.title,
    required this.arg,
    required this.desc,
    required this.source,
  });

  List<String> get toArgs;
  Color get color;

  bool get isInput => this is InputFFCommand;
  bool get isOutput => this is OutputFFCommand;
  bool get isCustom => this is CustomFFCommand;
  bool get isCustoms => this is CustomFFCommands;

  factory IFFCommand.input({
    required String title,
    required String arg,
    String desc = '',
    String source = '',
  }) {
    return InputFFCommand(title: title, arg: arg, desc: desc, source: source);
  }
  factory IFFCommand.output({
    required String title,
    required String arg,
    String desc = '',
    String source = '',
  }) {
    return OutputFFCommand(title: title, arg: arg, desc: desc, source: source);
  }
  factory IFFCommand.custom({
    required String title,
    required String arg,
    String desc = '',
    String source = '',
  }) {
    return CustomFFCommand(title: title, arg: arg, desc: desc, source: source);
  }
  factory IFFCommand.customs({
    required List<String> args,
    String title = 'Untitled',
    String arg = '',
    String desc = '',
    String source = '',
  }) {
    return CustomFFCommands(
      title: title,
      arg: arg,
      desc: desc,
      source: source,
      args: args,
    );
  }

  IFFCommand copyWith({
    String? title,
    String? arg,
    String? desc,
    String? source,
    List<String>? args,
  }) {
    return switch (this) {
      InputFFCommand() => .input(
        title: title ?? this.title,
        arg: arg ?? this.arg,
        desc: desc ?? this.desc,
        source: source ?? this.source,
      ),
      OutputFFCommand() => .output(
        title: title ?? this.title,
        arg: arg ?? this.arg,
        desc: desc ?? this.desc,
        source: source ?? this.source,
      ),
      CustomFFCommand() => .custom(
        title: title ?? this.title,
        arg: arg ?? this.arg,
        desc: desc ?? this.desc,
        source: source ?? this.source,
      ),
      CustomFFCommands() => .customs(
        args: args ?? toArgs,
        title: title ?? this.title,
        arg: arg ?? this.arg,
        desc: desc ?? this.desc,
        source: source ?? this.source,
      ),
    };
  }
}
