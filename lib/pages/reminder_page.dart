import 'package:flutter/material.dart';
import '../data/event_storage.dart';

class ReminderPage extends StatelessWidget {
  ReminderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengingat')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ValueListenableBuilder(
          valueListenable: EventStorage.events,
          builder: (context, events, _) {
            final now = DateTime.now();
            final reminders = events.where((e) => e.date.isAfter(now)).toList();

            if (reminders.isEmpty) {
              return const Center(child: Text('Belum Ada Pengingat'));
            }

            return ListView.builder(
              itemCount: reminders.length,
              itemBuilder: (context, index) {
                final e = reminders[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.notifications),
                    title: Text('Siapkan hadiah untuk ${e.title}'),
                    subtitle: Text(e.date.toString().split(' ')[0]),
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
