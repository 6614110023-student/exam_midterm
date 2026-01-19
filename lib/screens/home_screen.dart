import 'package:flutter/material.dart';
import '../components/blinking_button.dart';
import 'navigation.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> songs = ["Song 1.mp3", "Song 2.mp3"];
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Library"),
        actions: [
          Switch(
            value: isDarkMode,
            onChanged: (val) {
              setState(() => isDarkMode = val);
              // In a real app, use a State Manager to update the MaterialApp theme
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) {
          return Dismissible(
            key: Key(songs[index]),
            background: Container(color: Colors.blue, child: const Icon(Icons.edit)),
            secondaryBackground: Container(color: Colors.red, child: const Icon(Icons.delete)),
            confirmDismiss: (direction) async {
              if (direction == DismissDirection.startToEnd) {
                Navigator.pushNamed(context, AppNavigator.metadata);
                return false;
              }
              return true; // Deletes
            },
            onDismissed: (direction) => setState(() => songs.removeAt(index)),
            child: ListTile(
              title: Text(songs[index]),
              onTap: () => Navigator.pushNamed(context, AppNavigator.player),
            ),
          );
        },
      ),
      floatingActionButton: BlinkingButton(
        onPressed: () => print("Add from PC storage"),
        child: const Icon(Icons.add),
      ),
    );
  }
}