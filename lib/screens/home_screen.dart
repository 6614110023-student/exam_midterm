import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:audiotags/audiotags.dart';
import '../components/blinking_button.dart';
import 'navigation.dart';
import '../main.dart'; // Import to access MusicApp state

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Started with an empty list as requested
  List<String> songs = [];

  Future<void> pickAndAddMusic() async {
    // 1. Pick file from local storage
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
    );

    if (result != null && result.files.single.path != null) {
      String filePath = result.files.single.path!;
      String displayName = result.files.single.name;

      try {
        // 2. Read Metadata Tags
        Tag? tag = await AudioTags.read(filePath);
        
        // Use song title from tags if available, otherwise use filename
        if (tag != null && tag.title != null && tag.title!.isNotEmpty) {
          displayName = tag.title!;
        }
      } catch (e) {
        print("Error reading tags: $e");
      }

      setState(() {
        songs.add(displayName);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Library"),
        actions: [
          const Icon(Icons.light_mode),
          Switch(
            value: isDark,
            onChanged: (val) {
              // Call the toggle function in main.dart
              MusicApp.of(context).toggleTheme();
            },
          ),
          const Icon(Icons.dark_mode),
          const SizedBox(width: 10),
        ],
      ),
      body: songs.isEmpty
          ? const Center(child: Text("No music added yet. Click + to add."))
          : ListView.builder(
              itemCount: songs.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: Key(songs[index] + index.toString()),
                  background: Container(
                    color: Colors.blue,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 20),
                    child: const Icon(Icons.edit, color: Colors.white),
                  ),
                  secondaryBackground: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (direction) async {
                    if (direction == DismissDirection.startToEnd) {
                      Navigator.pushNamed(context, AppNavigator.metadata);
                      return false; // Don't delete, just navigate
                    }
                    return true; // Deletes
                  },
                  onDismissed: (direction) {
                    setState(() => songs.removeAt(index));
                  },
                  child: ListTile(
                    leading: const Icon(Icons.music_note),
                    title: Text(songs[index]),
                    trailing: BlinkingButton(
                      child: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () => setState(() => songs.removeAt(index)),
                    ),
                    onTap: () => Navigator.pushNamed(context, AppNavigator.player),
                  ),
                );
              },
            ),
      floatingActionButton: BlinkingButton(
        onPressed: pickAndAddMusic,
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}