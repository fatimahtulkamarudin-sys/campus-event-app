import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../widgets/category_badge.dart';
import '../widgets/event_info_row.dart';

class EventDetailsScreen extends StatelessWidget {
  final EventModel event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isOpen = event.isRegistrationOpen;

    return Scaffold(
      appBar: AppBar(title: const Text('Event Details')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to events'),
              ),
            ),
            const SizedBox(height: 8),
            Text(event.title, style: textTheme.headlineSmall),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: CategoryBadge(event.category),
            ),
            const SizedBox(height: 12),
            EventInfoRow(
              label: 'Date',
              value: formatEventDate(event.dateTime),
            ),
            EventInfoRow(label: 'Venue', value: event.venue),
            EventInfoRow(
              label: 'Deadline',
              value: formatEventDate(event.registrationDeadline),
            ),
            EventInfoRow(label: 'Status', value: isOpen ? 'Open' : 'Closed'),
            const SizedBox(height: 16),
            Text('Description', style: textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(event.description),
            const SizedBox(height: 24),
            // Mai: replace this disabled button with your register button,
            // which also shows whether this student has already registered.
            FilledButton(
              onPressed: null,
              child: Text(
                isOpen ? 'Registration not available yet' : 'Registration closed',
              ),
            ),
          ],
        ),
      ),
    );
  }
}