import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  bool _bookingConfirmations = true;
  bool _bookingReminders = true;
  bool _bookingCancellations = true;
  bool _promotionalOffers = false;
  bool _newGrounds = true;
  bool _systemUpdates = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.notifications_active,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Manage your notification preferences',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Booking Notifications
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Booking Notifications',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    _buildNotificationOption(
                      'Booking Confirmations',
                      'Get notified when your booking is confirmed',
                      Icons.check_circle,
                      _bookingConfirmations,
                      (value) => setState(() => _bookingConfirmations = value),
                    ),
                    const Divider(),
                    _buildNotificationOption(
                      'Booking Reminders',
                      'Get reminded about upcoming bookings',
                      Icons.schedule,
                      _bookingReminders,
                      (value) => setState(() => _bookingReminders = value),
                    ),
                    const Divider(),
                    _buildNotificationOption(
                      'Booking Cancellations',
                      'Get notified when bookings are cancelled',
                      Icons.cancel,
                      _bookingCancellations,
                      (value) => setState(() => _bookingCancellations = value),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // App Notifications
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'App Notifications',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    _buildNotificationOption(
                      'New Grounds',
                      'Get notified when new futsal grounds are added',
                      Icons.add_location,
                      _newGrounds,
                      (value) => setState(() => _newGrounds = value),
                    ),
                    const Divider(),
                    _buildNotificationOption(
                      'System Updates',
                      'Get notified about app updates and maintenance',
                      Icons.system_update,
                      _systemUpdates,
                      (value) => setState(() => _systemUpdates = value),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Marketing Notifications
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Marketing & Offers',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    _buildNotificationOption(
                      'Promotional Offers',
                      'Get notified about special offers and discounts',
                      Icons.local_offer,
                      _promotionalOffers,
                      (value) => setState(() => _promotionalOffers = value),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _savePreferences,
                child: const Text('Save Preferences'),
              ),
            ),
            const SizedBox(height: 16),

            // Reset Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _resetToDefaults,
                child: const Text('Reset to Defaults'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationOption(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  void _savePreferences() {
    // TODO: Implement saving preferences to Firebase
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Notification preferences saved successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _resetToDefaults() {
    setState(() {
      _bookingConfirmations = true;
      _bookingReminders = true;
      _bookingCancellations = true;
      _promotionalOffers = false;
      _newGrounds = true;
      _systemUpdates = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Preferences reset to defaults'),
        backgroundColor: Colors.orange,
      ),
    );
  }
}
