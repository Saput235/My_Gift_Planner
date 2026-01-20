import 'package:flutter/material.dart';
import '../data/event_storage.dart';
import '../models/event.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acara Mendatang')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ValueListenableBuilder<List<EventModel>>(
          valueListenable: EventStorage.events,
          builder: (context, events, _) {
            final now = DateTime.now();
            final upcoming = events.where((e) => e.date.isAfter(now)).toList();

            if (upcoming.isEmpty) {
              return const Center(child: Text('Belum Ada Acara Mendatang'));
            }

            return ListView.builder(
              itemCount: upcoming.length,
              itemBuilder: (context, index) {
                final e = upcoming[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.event),
                    title: Text(
                      e.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.date.toString().split(' ')[0]),
                        const SizedBox(height: 4),
                        Text(
                          '🎁 Hadiah: ${e.gift}',
                          style: const TextStyle(
                            color: Color.fromARGB(159, 255, 64, 128),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
