import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Settings',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          
          Expanded(
            child: ListView(
              children: [
                _buildSettingsSection('General', [
                  _buildSettingsItem('App Name', 'My App'),
                  _buildSettingsItem('Theme', 'Light'),
                  _buildSettingsItem('Language', 'English'),
                ]),
                SizedBox(height: 20),
                _buildSettingsSection('Notifications', [
                  _buildSettingsToggle('Push Notifications', true),
                  _buildSettingsToggle('Email Notifications', false),
                  _buildSettingsToggle('SMS Notifications', true),
                ]),
                SizedBox(height: 20),
                _buildSettingsSection('Security', [
                  _buildSettingsItem('Two-Factor Auth', 'Enabled'),
                  _buildSettingsItem('Password', '••••••••'),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: TextStyle(color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildSettingsToggle(String label, bool value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Switch(value: value, onChanged: (newValue) {}),
        ],
      ),
    );
  }
}
