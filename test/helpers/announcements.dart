import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Collects what the app announces to screen readers during the test.
List<String> recordAnnouncements(WidgetTester tester) {
  final announcements = <String>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockDecodedMessageHandler<dynamic>(
    SystemChannels.accessibility,
    (message) async {
      final event = message as Map;
      if (event['type'] == 'announce') {
        announcements.add((event['data'] as Map)['message'] as String);
      }
      return null;
    },
  );
  addTearDown(
    () => messenger.setMockDecodedMessageHandler<dynamic>(
      SystemChannels.accessibility,
      null,
    ),
  );
  return announcements;
}
