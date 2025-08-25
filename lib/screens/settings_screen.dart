// lib/screens/settings_screen.dart

import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../routes.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ─── AppBar with gradient-like background ───────────────────────
      appBar: AppBar(
        title: Text('Settings'),
        backgroundColor: Colors.deepPurple,
        elevation: 2,
      ),

      // ─── Body: List of settings options ────────────────────────────
      body: ListView(
        children: [
          SizedBox(height: 16),
          ListTile(
            leading: Icon(Icons.person, color: Colors.deepPurple),
            title: Text('Profile'),
            onTap: () {
              // TODO: navigate to Profile screen
            },
          ),
          Divider(height: 1),

          ListTile(
            leading: Icon(Icons.lock, color: Colors.deepPurple),
            title: Text('Change MPIN'),
            onTap: () {
              // TODO: navigate to Change MPIN flow
            },
          ),
          Divider(height: 1),

          ListTile(
            leading: Icon(Icons.notifications, color: Colors.deepPurple),
            title: Text('Notifications'),
            onTap: () {
              // TODO: navigate to Notification settings
            },
          ),
          Divider(height: 1),

          ListTile(
            leading: Icon(Icons.help_outline, color: Colors.deepPurple),
            title: Text('Help & Feedback'),
            onTap: () {
              // TODO: show help/feedback form
            },
          ),
          Divider(height: 1),

          ListTile(
            leading: Icon(Icons.logout, color: Colors.deepPurple),
            title: Text('Logout'),
            onTap: () {
              // back to login
              Navigator.pushReplacementNamed(context, Routes.login);
            },
          ),
          Divider(height: 1),
        ],
      ),

      // ─── Bottom Navigation ───────────────────────────────────────────
      
    );
  }
}
