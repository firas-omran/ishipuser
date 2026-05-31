import 'package:app_settings/app_settings.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

import '../background_service.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Method to request notification permission
  static void askForNotificationPermission() {
    Permission.notification.request().then((permissionStatus) {
      if (permissionStatus != PermissionStatus.granted) {
        AppSettings.openAppSettings(type: AppSettingsType.notification);
      }
    });
  }

  void showUploadProgressNotification(int notificationId,
      FlutterLocalNotificationsPlugin notificationsPlugin, int progress) async {
    try {
      await notificationsPlugin.cancel(notificationId); // إلغاء الإشعار السابق
      final AndroidNotificationDetails androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
        'upload_channel', // Channel ID
        'Upload Progress', // Channel Name
        channelDescription: 'Uploading image...',
        // Channel Description
        importance: Importance.max,
        priority: Priority.high,
        showProgress: true,
        maxProgress: 100,
        progress: progress, // This is a dynamic value, so no const here
      );

      final DarwinNotificationDetails darwinPlatformChannelSpecifics =
          DarwinNotificationDetails(
        presentAlert: true, // Show in foreground
        presentBadge: true,
        presentSound: true,
      );

      final NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: darwinPlatformChannelSpecifics,
      );
      await notificationsPlugin.show(
        notificationId, // Notification ID
        'Uploading image', // Title
        'Progress: $progress%', // Body content
        platformChannelSpecifics,
        payload: 'upload_in_progress',
      );
    } catch (e) {
      print('Error showing progress notification: $e');
    }
  }

// Initialize the plugin
  Future<void> initNotifications() async {
    try {
      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'upload_channel', // Channel ID
        'Upload Progress', // Channel name
        description: 'Uploading image...',
        // Channel Description
        importance: Importance.high,
      );

      // Initialize settings for both platforms
      const InitializationSettings initializationSettings =
          InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        ),
      );

      // Initialize the plugin
      await notificationsPlugin.initialize(initializationSettings);
      await notificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);
    } catch (e) {
      print('Error initializing notifications: $e');
    }
  }

// Show upload complete notification
  void showUploadCompleteNotification(int notificationId,
      FlutterLocalNotificationsPlugin notificationsPlugin) async {
    try {
      await notificationsPlugin.cancel(notificationId); // إلغاء الإشعار السابق
      const AndroidNotificationDetails androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
        'upload_channel', // Channel ID
        'Upload Progress', // Channel name
        channelDescription: 'Uploading image...',
        // Channel Description
        importance: Importance.high,
        priority: Priority.high,
      );

      const DarwinNotificationDetails darwinPlatformChannelSpecifics =
          DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: darwinPlatformChannelSpecifics,
      );
      await flutterLocalNotificationsPlugin.show(
        notificationId, // notification ID
        'Upload Complete',
        'Image uploaded successfully',
        platformChannelSpecifics,
      );
    } catch (e) {
      print('Error showing complete notification: $e');
    }
  }

  // Show upload complete notification
  void showUploadFailedNotification(int notificationId,
      FlutterLocalNotificationsPlugin notificationsPlugin) async {
    await notificationsPlugin.cancel(notificationId); // إلغاء الإشعار السابق
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'upload_channel', // Channel ID
      'Upload Progress', // Channel name
      channelDescription: 'Uploading image...',
      // Channel Description
      importance: Importance.high,
      priority: Priority.high,
    );

    const DarwinNotificationDetails darwinPlatformChannelSpecifics =
        DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: darwinPlatformChannelSpecifics,
    );

    await flutterLocalNotificationsPlugin.show(
      notificationId, // notification ID
      'Upload Failed',
      'Image upload failed',
      platformChannelSpecifics,
    );
  }
}
