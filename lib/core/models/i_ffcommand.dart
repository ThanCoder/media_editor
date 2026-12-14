part of 'ffcommand.dart';

enum FFCommandType {
  input,
  output,
  custom;

  static FFCommandType fromVal(String val) =>
      values.firstWhere((e) => e.name == val, orElse: () => .custom);

  Color get color => switch (this) {
    FFCommandType.input => Colors.teal,
    FFCommandType.output => Colors.blue,
    FFCommandType.custom => Colors.indigo,
  };
}

extension FFCommandX on FFCommand {
  List<String> get toArgs {
    if (type == .input || type == .output) {
      return [args, source];
    }
    return args.trim().split(' ');
  }

  Color get color => type.color;

  bool get isInput => type == .input;
  bool get isOutput => type == .output;
  bool get isCustom => type == .custom;
}
