import 'package:flutter/material.dart';

class MetadataScreen extends StatelessWidget {
  const MetadataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Metadata")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const TextField(decoration: InputDecoration(labelText: "Title")),
            const TextField(decoration: InputDecoration(labelText: "Artist")),
            const Spacer(),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("SAVE TAGS"),
            )
          ],
        ),
      ),
    );
  }
}