import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NewNotePage extends StatefulWidget {
  const NewNotePage({super.key});

  @override
  State<NewNotePage> createState() => _NewNotePageState();
}

class _NewNotePageState extends State<NewNotePage> {
  final titleController = TextEditingController();
  final codeController = TextEditingController();
  final languageController = TextEditingController();
  final shareCodeController = TextEditingController();

  Future<void> saveNote() async {
    try {
      await Supabase.instance.client.from('notes').insert({
        'user_id': Supabase.instance.client.auth.currentUser!.id,
        'title': titleController.text.trim(),
        'content': codeController.text.trim(),
        'language': languageController.text.trim(),
        'share_code': shareCodeController.text.trim(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Note "${titleController.text}" created successfully!')),
      );
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving note: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[700],
        title: const Text('Create New Note', style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
            TextField(controller: codeController, decoration: const InputDecoration(labelText: 'Code'), maxLines: 8, style: const TextStyle(fontFamily: 'monospace')),
            TextField(controller: languageController, decoration: const InputDecoration(labelText: 'Language')),
            TextField(controller: shareCodeController, decoration: const InputDecoration(labelText: 'Share Code/Password')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveNote,   // 👈 this calls the function above
              style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow[700]),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
