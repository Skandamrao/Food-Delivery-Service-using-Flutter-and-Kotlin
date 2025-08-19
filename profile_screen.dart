import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          const ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Guest User'),
            subtitle: Text('guest@example.com'),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: Theme.of(context).brightness == Brightness.dark,
            onChanged: (_) {
              // A message to main via inherited widget (simplified using notification)
              ThemeModeNotification().dispatch(context);
            },
          ),
          const ListTile(
            leading: Icon(Icons.receipt_long),
            title: Text('Order History'),
            subtitle: Text('Coming soon...'),
          ),
          const ListTile(
            leading: Icon(Icons.support_agent),
            title: Text('Support'),
            subtitle: Text('support@example.com'),
          ),
        ],
      ),
    );
  }
}

class ThemeModeNotification extends Notification {}
