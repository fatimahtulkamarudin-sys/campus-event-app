import 'package:flutter/material.dart';
import '../models/event_model.dart';
import 'category_badge.dart';
import 'event_info_row.dart';

class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback onTap;

  const EventCard({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    event.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  CategoryBadge(event.category),
                ],
              ),
              const SizedBox(height: 4),
              EventInfoRow(
                label: 'Date',
                value: formatEventDate(event.dateTime),
              ),
              EventInfoRow(label: 'Venue', value: event.venue),
              EventInfoRow(
                label: 'Deadline',
                value: formatEventDate(event.registrationDeadline),
              ),
              if (!event.isRegistrationOpen)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Closed',
                    style: TextStyle(
                      color: colors.error,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}