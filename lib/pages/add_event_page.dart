import 'package:flutter/material.dart';
import '../models/event.dart';
import '../data/event_storage.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final titleController = TextEditingController();
  final dateController = TextEditingController();
  final giftController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Acara')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Nama Acara'),
            ),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(
                labelText: 'Tanggal (yyyy-mm-dd)',
              ),
            ),
            TextField(
              controller: giftController,
              decoration: const InputDecoration(labelText: 'Ide Hadiah'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty ||
                    dateController.text.isEmpty ||
                    giftController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Semua Kolom Wajib di Isi')),
                  );
                  return;
                }

                final event = EventModel(
                  title: titleController.text,
                  date: DateTime.parse(dateController.text),
                  gift: giftController.text,
                );

                EventStorage.addEvent(event);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Acara Berhasil di Simpan')),
                );

                titleController.clear();
                dateController.clear();
                giftController.clear();
              },
              child: const Text('Simpan Acara'),
            ),
          ],
        ),
      ),
    );
  }
}
