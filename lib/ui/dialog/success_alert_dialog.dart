import 'package:material_ui/material_ui.dart';

import '../build_context_x.dart';

void showSuccessDialog(
  BuildContext context,
  String message, {
  SuccessAlertDialogProps props = const .new(),
}) {
  showDialog(
    context: context,
    builder: (context) => SuccessAlertDialog(message: message, props: props),
  );
}

class SuccessAlertDialogProps {
  final String? title;
  const new({this.title});
}

class SuccessAlertDialog extends StatelessWidget {
  const new({super.key, required this.message, required this.props});
  final String message;
  final SuccessAlertDialogProps props;

  @override
  Widget build(BuildContext context) {
    final col = context.colorScheme;

    return AlertDialog.adaptive(
      scrollable: true,
      title: Text('Success', style: TextStyle(color: col.primary)),
      backgroundColor: col.surfaceContainer,
      content: SelectableText(
        message,
        style: TextStyle(color: col.onSurfaceVariant),
      ),
      actions: [
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: col.surface,
            foregroundColor: col.onSurface,
          ),
          onPressed: () {
            context.pop();
          },
          child: Text('Close'),
        ),
      ],
    );
  }
}
