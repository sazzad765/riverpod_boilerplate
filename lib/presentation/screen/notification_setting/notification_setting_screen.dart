import 'package:flutter/material.dart';
import 'package:service_app/domain/share_pref/shared_pref.dart';
import 'package:service_app/injection_container.dart';
import 'package:service_app/presentation/screen/notification_setting/widget/notification_setting_item.dart';
import 'package:service_app/presentation/widget/custom_dialog.dart';
import 'package:service_app/presentation/widget/loading.dart';
import 'package:service_app/service/notification_service.dart';
import 'package:service_app/service/notification_topics.dart';

class NotificationSettingScreen extends StatefulWidget {
  const NotificationSettingScreen({super.key});

  @override
  State<NotificationSettingScreen> createState() =>
      _NotificationSettingScreenState();
}

class _NotificationSettingScreenState extends State<NotificationSettingScreen> {
  Future<void>? _initFuture;
  Set<String> enabledTopics = {};
  bool soundEnabled = true; // Sound toggle
  final allTopics = NotificationTopic.values;

  bool isProcessing = false; // loader for async actions

  @override
  void initState() {
    super.initState();
    _initFuture = _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final pref = getIt.get<SharePref>();
    final savedTopics = await pref.getEnabledTopics();
    final savedSound = await pref.getSoundEnabled() ?? true;

    soundEnabled = savedSound;

    if (savedTopics.isEmpty) {
      final defaultTopics = allTopics.map((e) => e.name).toSet();
      await pref.setEnabledTopics(defaultTopics);
      await NotificationService.subscribeAll(allTopics);
      enabledTopics = defaultTopics;
    } else {
      enabledTopics = savedTopics;
    }
  }

  Future<void> _toggleTopic(NotificationTopic topic, bool enabled) async {
    setState(() => isProcessing = true);

    final pref = getIt.get<SharePref>();
    final updated = Set<String>.from(enabledTopics);

    if (enabled) {
      updated.add(topic.name);
      await NotificationService.subscribe(topic);
    } else {
      updated.remove(topic.name);
      await NotificationService.unsubscribe(topic);
    }

    await pref.setEnabledTopics(updated);

    setState(() {
      enabledTopics = updated;
      isProcessing = false;
    });
  }

  Future<void> _toggleSound(bool value) async {
    setState(() => isProcessing = true);

    final pref = getIt.get<SharePref>();
    await pref.setSoundEnabled(value);

    setState(() {
      soundEnabled = value;
      isProcessing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return CustomDialog(
      title: 'Notification Settings',
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      content: Stack(
        children: [
          SingleChildScrollView(
            child: FutureBuilder<void>(
              future: _initFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Loading();
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                return ListView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    NotificationSettingItem(
                      title: 'Sound',
                      value: soundEnabled,
                      onChanged: _toggleSound,
                    ),

                    // Notification topics
                    ...allTopics.map(
                      (topic) => NotificationSettingItem(
                        title: topic.title,
                        value: enabledTopics.contains(topic.name),
                        onChanged: (val) => _toggleTopic(topic, val),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Loader overlay
          if (isProcessing)
            Positioned.fill(
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Loading(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
