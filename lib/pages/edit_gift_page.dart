import 'package:flutter/material.dart';

class EditGiftPage extends StatefulWidget {
  final String giftName;

  const EditGiftPage({super.key, required this.giftName});

  @override
  State<EditGiftPage> createState() => _EditGiftPageState();
}

class _EditGiftPageState extends State<EditGiftPage> {
  late TextEditingController giftController;

  @override
  void initState() {
    super.initState();
    giftController = TextEditingController(text: widget.giftName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Gift")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: giftController,
              decoration: const InputDecoration(labelText: "Gift Name"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
