import 'package:flutter/material.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/widget/custom_dialog.dart';
import 'package:service_app/service/notification_service.dart';

class NotificationSettingScreen extends StatefulWidget {
  const NotificationSettingScreen({super.key});

  @override
  State<NotificationSettingScreen> createState() =>
      _NotificationSettingScreenState();
}

class _NotificationSettingScreenState extends State<NotificationSettingScreen> {
  bool bookingNotifications = true;
  bool messageNotifications = true;
  bool soundEnabled = true;

  @override
  void initState() {
    super.initState();
    _initPreferences();
  }

  Future<void> _initPreferences() async {
    final sharePref = getIt.get<SharePref>();

    final booking = await sharePref.getBookingNotification();
    final message = await sharePref.getMessageNotification();
    final sound = await sharePref.getSoundEnabled();

    setState(() {
      bookingNotifications = booking ?? true;
      messageNotifications = message ?? true;
      soundEnabled = sound ?? true;
    });
  }

  Future<void> _onBookingChanged(bool value) async {
    final sharePref = getIt.get<SharePref>();
    setState(() => bookingNotifications = value);
    await sharePref.setBookingNotification(value);

    if (value) {
      await NotificationService.subscribeToTopic('booking');
    } else {
      await NotificationService.unsubscribeFromTopic('booking');
    }
  }

  Future<void> _onMessageChanged(bool value) async {
    final sharePref = getIt.get<SharePref>();
    setState(() => messageNotifications = value);
    await sharePref.setMessageNotification(value);

    if (value) {
      await NotificationService.subscribeToTopic('message');
    } else {
      await NotificationService.unsubscribeFromTopic('message');
    }
  }

  Future<void> _onSoundChanged(bool value) async {
    final sharePref = getIt.get<SharePref>();
    setState(() => soundEnabled = value);
    await sharePref.setSoundEnabled(value);
  }

  @override
  Widget build(BuildContext context) {
    return CustomDialog(
      title: 'Notification Settings',
      content: ListView(
        children: [
          SwitchListTile(
            title: const Text('Booking Notifications'),
            subtitle: const Text('Get notified about booking updates'),
            value: bookingNotifications,
            onChanged: _onBookingChanged,
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Message Notifications'),
            subtitle: const Text('Get notified when you receive messages'),
            value: messageNotifications,
            onChanged: _onMessageChanged,
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Sound'),
            subtitle: const Text('Play a sound for incoming notifications'),
            value: soundEnabled,
            onChanged: _onSoundChanged,
          ),
        ],
      ),
    );
  }
}
