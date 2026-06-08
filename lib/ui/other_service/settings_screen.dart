import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/theme_bloc/theme_bloc.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _whatsappNotifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Setting"),
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF2C3E50),
          elevation: 0,
          titleTextStyle: const TextStyle(
            color: Color(0xFF2C3E50),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Profile Section
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: const Color(0xFF3498DB).withOpacity(0.1),
                child: const Icon(
                  Icons.person,
                  size: 40,
                  color: Color(0xFF3498DB),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Admin User',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'admin@greensociety.com',
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Administrator',
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.edit),
                color: const Color(0xFF3498DB),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Society Information
        const Text(
          'Society Information',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _buildSettingCard(
          'Society Name',
          'Green Valley Apartments',
          Icons.apartment,
              () {},
        ),
        _buildSettingCard(
          'Address',
          'Mumbai, Maharashtra',
          Icons.location_on,
              () {},
        ),
        _buildSettingCard(
          'Total Flats',
          '60 Units',
          Icons.home_work,
              () {},
        ),
        const SizedBox(height: 24),

        // Notification Settings
        const Text(
          'Notifications',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
            ],
          ),
          child: Column(
            children: [
              _buildSwitchTile(
                'Push Notifications',
                'Receive push notifications',
                Icons.notifications_active,
                _pushNotifications,
                    (value) => setState(() => _pushNotifications = value),
              ),
              const Divider(height: 1),
              _buildSwitchTile(
                'Email Notifications',
                'Receive email updates',
                Icons.email,
                _emailNotifications,
                    (value) => setState(() => _emailNotifications = value),
              ),
              const Divider(height: 1),
              _buildSwitchTile(
                'WhatsApp Notifications',
                'Receive WhatsApp alerts',
                Icons.message,
                _whatsappNotifications,
                    (value) => setState(() => _whatsappNotifications = value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // App Settings
        const Text(
          'App Settings',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
            ],
          ),
          child: Column(
            children: [
              BlocBuilder<ThemeBloc, ThemeState>(
                builder: (context, state) {
                  final isDark = state.themeMode == ThemeMode.dark;
                  return _buildSwitchTile(
                    'Dark Mode',
                    'Enable dark theme',
                    Icons.dark_mode,
                    isDark,
                        (value) {
                          context.read<ThemeBloc>().add(ToggleThemeEvent(value));
                        },
                  );
                },
              ),
              const Divider(height: 1),
              _buildSettingTile(
                'Language',
                'English',
                Icons.language,
                    () {},
              ),
              const Divider(height: 1),
              _buildSettingTile(
                'Payment Gateway',
                'Configure payment settings',
                Icons.payment,
                    () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Payment Configuration
        const Text(
          'Payment Configuration',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _buildSettingCard(
          'Monthly Maintenance',
          '₹5,000',
          Icons.attach_money,
              () {},
        ),
        _buildSettingCard(
          'Due Date',
          '10th of every month',
          Icons.calendar_today,
              () {},
        ),
        _buildSettingCard(
          'Late Fee',
          '5% after grace period',
          Icons.warning,
              () {},
        ),
        const SizedBox(height: 24),

        // Data Management
        const Text(
          'Data Management',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _buildActionCard(
          'Backup Data',
          'Create a backup of all data',
          Icons.backup,
          const Color(0xFF3498DB),
              () {},
        ),
        _buildActionCard(
          'Export Data',
          'Export all data as Excel/PDF',
          Icons.download,
          const Color(0xFF27AE60),
              () {},
        ),
        _buildActionCard(
          'Clear Cache',
          'Free up storage space',
          Icons.cleaning_services,
          const Color(0xFFF39C12),
              () {},
        ),
        const SizedBox(height: 24),

        // About & Support
        const Text(
          'About & Support',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _buildSettingCard(
          'Version',
          '1.0.0',
          Icons.info,
              () {},
        ),
        _buildSettingCard(
          'Help & Support',
          'Get help and FAQs',
          Icons.help,
              () {},
        ),
        _buildSettingCard(
          'Privacy Policy',
          'Read our privacy policy',
          Icons.privacy_tip,
              () {},
        ),
        const SizedBox(height: 24),

        // Logout Button
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE74C3C),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    ));
  }

  Widget _buildSettingCard(String title,
      String value,
      IconData icon,
      VoidCallback onTap,) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF3498DB).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF3498DB), size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        subtitle: Text(
          value,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchTile(String title,
      String subtitle,
      IconData icon,
      bool value,
      Function(bool) onChanged,) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF3498DB).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF3498DB), size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: const Color(0xFF27AE60),
      ),
    );
  }

  Widget _buildSettingTile(String title,
      String value,
      IconData icon,
      VoidCallback onTap,) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF3498DB).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF3498DB), size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
      subtitle: Text(
        value,
        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }

  Widget _buildActionCard(String title,
      String subtitle,
      IconData icon,
      Color color,
      VoidCallback onTap,) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
        onTap: onTap,
      ),
    );
  }
}
