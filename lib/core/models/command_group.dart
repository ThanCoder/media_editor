import 'package:media_editor/core/models/ffcommand.dart';

class CommandGroup {
  final String title;
  final List<IFFCommand> commands;

  const CommandGroup({required this.title, required this.commands});
}
