import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'settings_screen.dart';

class AppSelectionScreen extends StatefulWidget {
  const AppSelectionScreen({super.key});

  @override
  State<AppSelectionScreen> createState() => _AppSelectionScreenState();
}

class _AppSelectionScreenState extends State<AppSelectionScreen> {
  final List<Map<String, String>> _installedApps = [
    {'name': 'WhatsApp', 'package': 'com.whatsapp'},
    {'name': 'Instagram', 'package': 'com.instagram.android'},
    {'name': 'Photos', 'package': 'com.google.android.apps.photos'},
    {'name': 'Gmail', 'package': 'com.google.android.gm'},
  ];

  final Set<String> _lockedApps = {};

  @override
  void initState() {
    super.initState();
    _loadLockedApps();
  }

  Future<void> _loadLockedApps() async {
    final prefs = await SharedPreferences.getInstance();
    final locked = prefs.getStringList('locked_apps') ?? [];
    setState(() {
      _lockedApps.addAll(locked);
    });
  }

  Future<void> _toggleAppLock(String packageName) async {
    setState(() {
      if (_lockedApps.contains(packageName)) {
        _lockedApps.remove(packageName);
      } else {
        _lockedApps.add(packageName);
      }
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('locked_apps', _lockedApps.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Apps to Lock'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: _installedApps.length,
        itemBuilder: (context, index) {
          final app = _installedApps[index];
          final isLocked = _lockedApps.contains(app['package']);

          return ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.teal,
              child: Icon(Icons.android, color: Colors.white),
            ),
            title: Text(app['name']!),
            subtitle: Text(app['package']!),
            trailing: Switch(
              value: isLocked,
              activeThumbColor: Colors.tealAccent,
              onChanged: (val) => _toggleAppLock(app['package']!),
            ),
          );
        },
      ),
    );
  }
}
