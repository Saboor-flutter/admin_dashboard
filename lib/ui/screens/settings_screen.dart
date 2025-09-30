import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Settings',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Configure your application settings',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildSettingsSection(
                    context,
                    'General',
                    [
                      _buildSettingsItem(
                        context,
                        'Application Name',
                        'My Dashboard App',
                        Icons.apps,
                        () {},
                      ),
                      _buildSettingsItem(
                        context,
                        'Theme',
                        'System Default',
                        Icons.palette,
                        () {},
                      ),
                      _buildSettingsItem(
                        context,
                        'Language',
                        'English',
                        Icons.language,
                        () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSettingsSection(
                    context,
                    'Notifications',
                    [
                      _buildSettingsItem(
                        context,
                        'Email Notifications',
                        'Enabled',
                        Icons.email,
                        () {},
                        trailing: Switch(
                          value: true,
                          onChanged: (value) {},
                        ),
                      ),
                      _buildSettingsItem(
                        context,
                        'Push Notifications',
                        'Enabled',
                        Icons.notifications,
                        () {},
                        trailing: Switch(
                          value: true,
                          onChanged: (value) {},
                        ),
                      ),
                      _buildSettingsItem(
                        context,
                        'SMS Notifications',
                        'Disabled',
                        Icons.sms,
                        () {},
                        trailing: Switch(
                          value: false,
                          onChanged: (value) {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSettingsSection(
                    context,
                    'Security',
                    [
                      _buildSettingsItem(
                        context,
                        'Two-Factor Authentication',
                        'Disabled',
                        Icons.security,
                        () {},
                        trailing: Switch(
                          value: false,
                          onChanged: (value) {},
                        ),
                      ),
                      _buildSettingsItem(
                        context,
                        'Password Policy',
                        'Configure',
                        Icons.lock,
                        () {},
                      ),
                      _buildSettingsItem(
                        context,
                        'Session Timeout',
                        '30 minutes',
                        Icons.timer,
                        () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildSettingsSection(
                    context,
                    'Data & Privacy',
                    [
                      _buildSettingsItem(
                        context,
                        'Data Export',
                        'Download your data',
                        Icons.download,
                        () {},
                      ),
                      _buildSettingsItem(
                        context,
                        'Data Deletion',
                        'Delete account data',
                        Icons.delete_forever,
                        () {},
                      ),
                      _buildSettingsItem(
                        context,
                        'Privacy Policy',
                        'View policy',
                        Icons.privacy_tip,
                        () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(
    BuildContext context,
    String title,
    List<Widget> items,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).dividerColor,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ...items,
        ],
      ),
    );
  }

  Widget _buildSettingsItem(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap, {
    Widget? trailing,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: Theme.of(context).colorScheme.onPrimaryContainer,
          size: 20,
        ),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

