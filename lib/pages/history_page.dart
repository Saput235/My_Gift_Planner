import 'package:flutter/material.dart';
import '../data/event_storage.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ValueListenableBuilder(
          valueListenable: EventStorage.events,
          builder: (context, events, _) {
            final now = DateTime.now();
            final history = events.where((e) => e.date.isBefore(now)).toList();

            if (history.isEmpty) {
              return const Center(child: Text('Belum ada riwayat acara'));
            }

            return ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final e = history[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.history),
                    title: Text(e.title),
                    subtitle: Text(
                      'Completed on ${e.date.toString().split(' ')[0]}',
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
