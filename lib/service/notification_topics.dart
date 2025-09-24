enum NotificationTopic {
  booking(title: "Booking"),
  message(title: "Message"),
  promo(title: "Promo"),
  updates(title: "Updates");

  const NotificationTopic({required this.title});

  final String title;
}

extension NotificationTopicX on NotificationTopic {
  String get name => toString().split('.').last; // "booking", "message", etc.
}
