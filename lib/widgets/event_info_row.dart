import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Shared date format for the listing and details screens.
String formatEventDate(DateTime value) =>
    DateFormat('EEE, d MMM yyyy, h:mm a').format(value);

/// A "Label   value" line, as in the wireframes.
class EventInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const EventInfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}