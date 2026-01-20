import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'code_note_widget.dart';

class AccessNotePage extends StatefulWidget {
  const AccessNotePage({super.key});

  @override
  State<AccessNotePage> createState() => _AccessNotePageState();
}

class _AccessNotePageState extends State<AccessNotePage> {
  final codeController = TextEditingController();
  Map<String, dynamic>? note;

  Future<void> fetchNote() async {
    try {
      final response = await Supabase.instance.client
          .from('notes')
          .select()
          .eq('share_code', codeController.text.trim())
          .maybeSingle();

      if (response == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid code: No note found')),
        );
        return;
      }

      setState(() => note = response);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching note: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[700],
        title: const Text('Access Shared Note', style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: codeController,
              decoration: const InputDecoration(labelText: 'Enter Share Code'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: fetchNote,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow[700]),
              child: const Text('Access'),
            ),
            const SizedBox(height: 20),
            if (note != null)
              Expanded(
                child: SingleChildScrollView(
                  child: CodeNoteWidget(
                    title: note!['title'],
                    code: note!['content'],
                    language: note!['language'],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
