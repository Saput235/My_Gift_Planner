import 'package:flutter/material.dart';

class EditEventPage extends StatefulWidget {
  final String eventName;
  final String eventDate;
  final String gift;

  const EditEventPage({
    super.key,
    required this.eventName,
    required this.eventDate,
    required this.gift,
  });

  @override
  State<EditEventPage> createState() => _EditEventPageState();
}

class _EditEventPageState extends State<EditEventPage> {
  late TextEditingController nameController;
  late TextEditingController dateController;
  late TextEditingController giftController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.eventName);
    dateController = TextEditingController(text: widget.eventDate);
    giftController = TextEditingController(text: widget.gift);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Event")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Event Name"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(labelText: "Event Date"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: giftController,
              decoration: const InputDecoration(labelText: "Gift Idea"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Save Changes"),
            ),
          ],
        ),
      ),
    );
  }
}
