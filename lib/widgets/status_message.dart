import 'package:flutter/material.dart';

/// Centred message with an optional button, for empty and error states.
class StatusMessage extends StatelessWidget {
  final String text;
  final String? buttonLabel;
  final VoidCallback? onPressed;

  const StatusMessage({
    super.key,
    required this.text,
    this.buttonLabel,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, textAlign: TextAlign.center),
            if (buttonLabel != null) ...[
              const SizedBox(height: 12),
              OutlinedButton(onPressed: onPressed, child: Text(buttonLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}