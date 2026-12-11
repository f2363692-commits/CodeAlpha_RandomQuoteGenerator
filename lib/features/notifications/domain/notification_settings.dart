/// Immutable local notification preferences for the Daily Quote reminder.
class NotificationSettings {
  const NotificationSettings({
    this.enabled = false,
    this.hour = 9,
    this.minute = 0,
    this.lastTimezone,
  });

  final bool enabled;
  final int hour;
  final int minute;
  final String? lastTimezone;

  NotificationSettings copyWith({
    bool? enabled,
    int? hour,
    int? minute,
    String? lastTimezone,
  }) {
    return NotificationSettings(
      enabled: enabled ?? this.enabled,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      lastTimezone: lastTimezone ?? this.lastTimezone,
    );
  }
}
