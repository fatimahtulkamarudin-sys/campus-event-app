import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../services/event_service.dart';
import '../widgets/event_card.dart';
import '../widgets/status_message.dart';
import 'event_details_screen.dart';

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  static const _allCategories = 'All';

  final _eventService = EventService();
  final _searchController = TextEditingController();
  late Stream<List<EventModel>> _eventsStream;
  String _selectedCategory = _allCategories;

  @override
  void initState() {
    super.initState();
    // Created once, so typing in the search box does not re-query Firestore.
    _eventsStream = _eventService.watchEvents();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    setState(() {
      _searchController.clear();
      _selectedCategory = _allCategories;
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<EventModel>>(
      stream: _eventsStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return StatusMessage(
            text: 'Unable to load events. Check your internet connection.',
            buttonLabel: 'Try again',
            onPressed: () => setState(
              () => _eventsStream = _eventService.watchEvents(),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final now = DateTime.now();
        final upcoming =
            snapshot.data!.where((e) => e.dateTime.isAfter(now)).toList();
        if (upcoming.isEmpty) {
          return const StatusMessage(text: 'No upcoming events yet.');
        }

        final categories = [
          _allCategories,
          ...(upcoming.map((e) => e.category).toSet().toList()..sort()),
        ];
        // Fall back to All if the chosen category no longer has events.
        final category = categories.contains(_selectedCategory)
            ? _selectedCategory
            : _allCategories;
        final query = _searchController.text.trim().toLowerCase();

        final visible = upcoming.where((e) {
          final matchesCategory =
              category == _allCategories || e.category == category;
          final matchesQuery = e.title.toLowerCase().contains(query) ||
              e.venue.toLowerCase().contains(query);
          return matchesCategory && matchesQuery;
        }).toList();

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search by title or venue',
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                  isDense: true,
                  suffixIcon: _searchController.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.clear),
                          onPressed: () =>
                              setState(() => _searchController.clear()),
                        ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  for (final name in categories)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(name),
                        selected: category == name,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = name),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: visible.isEmpty
                  ? StatusMessage(
                      text: 'No events match your search.',
                      buttonLabel: 'Clear filters',
                      onPressed: _clearFilters,
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: visible.length,
                      itemBuilder: (context, index) {
                        final event = visible[index];
                        return EventCard(
                          event: event,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EventDetailsScreen(event: event),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}