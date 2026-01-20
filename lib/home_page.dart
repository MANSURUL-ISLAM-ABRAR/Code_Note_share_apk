import 'package:flutter/material.dart';
import 'auth/auth.dart';
import 'code_note_widget.dart';
import 'new_note_page.dart';
import 'access_note_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = getCurrentUser();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[700],
        title: const Text('Home', style: TextStyle(color: Colors.black)),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onSelected: (value) async {
              if (value == 'logout') {
                await signOut();
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'logout', child: Text('Logout')),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome, ${user?.email ?? 'Guest'}',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text(
              'Default Shared Codes From Admin:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: const [
                  CodeNoteWidget(
                    title: 'Student Life',
                    code: '''main() {
  for (int money = 0; money < 100; money++) {
    print("still broke");
  }
}''',
                    language: 'dart',
                  ),
                  CodeNoteWidget(
                    title: 'Exam Week',
                    code: '''while True:
    print("procrastinating")
    break''',
                    language: 'python',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.extended(
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const NewNotePage()));
            },
            backgroundColor: Colors.yellow[700],
            icon: const Icon(Icons.create),
            label: const Text('New'),
          ),
          const SizedBox(height: 10),
          FloatingActionButton.extended(
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const AccessNotePage()));
            },
            backgroundColor: Colors.yellow[700],
            icon: const Icon(Icons.lock_open),
            label: const Text('Access'),
          ),
        ],
      ),
    );
  }
}
