import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'),
        backgroundColor: Colors.indigo.shade50,
      ),
      body: ListView(
        children: [
          const ListTile(
            leading: Icon(Icons.code),
            title: Text('Model'),
            subtitle: Text('google/gemini-3.1-flash-lite'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            subtitle: const Text('Code AI v1.0 - Only answers programming questions'),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'Code AI Assistant',
              applicationVersion: '1.0',
              children: [const Text('Built with Flutter + OpenRouter')],
            ),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.rule),
            title: Text('AI Rules'),
            subtitle: Text('1. Programming only\n2. Easy explanations\n3. Commented code'),
          ),
        ],
      ),
    );
  }
}