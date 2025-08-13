import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class NotificationItem {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final bool isRead;
  final String type;

  NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    this.isRead = false,
    this.type = 'info',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'message': message,
    'timestamp': timestamp.toIso8601String(),
    'isRead': isRead,
    'type': type,
  };

  factory NotificationItem.fromJson(Map<String, dynamic> json) => NotificationItem(
    id: json['id'],
    title: json['title'],
    message: json['message'],
    timestamp: DateTime.parse(json['timestamp']),
    isRead: json['isRead'] ?? false,
    type: json['type'] ?? 'info',
  );
}

class NotificationService {
  static const String _notificationsKey = 'notifications';
  
  static Future<List<NotificationItem>> getNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final notificationsJson = prefs.getString(_notificationsKey);
    
    if (notificationsJson != null) {
      final List<dynamic> notificationsList = jsonDecode(notificationsJson);
      return notificationsList.map((json) => NotificationItem.fromJson(json)).toList();
    }
    
    // Generate sample notifications if none exist
    final sampleNotifications = [
      NotificationItem(
        id: '1',
        title: 'Welcome!',
        message: 'Welcome to the app! Start exploring the features.',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        type: 'welcome',
      ),
      NotificationItem(
        id: '2',
        title: 'New Order Available',
        message: 'A new delivery order is available in your area.',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        type: 'order',
      ),
      NotificationItem(
        id: '3',
        title: 'System Update',
        message: 'The app has been updated with new features.',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        type: 'system',
      ),
    ];
    
    await _saveNotifications(sampleNotifications);
    return sampleNotifications;
  }

  static Future<void> _saveNotifications(List<NotificationItem> notifications) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = notifications.map((n) => n.toJson()).toList();
    await prefs.setString(_notificationsKey, jsonEncode(jsonList));
  }

  static Future<void> markAsRead(String notificationId) async {
    final notifications = await getNotifications();
    final updatedNotifications = notifications.map((n) {
      if (n.id == notificationId) {
        return NotificationItem(
          id: n.id,
          title: n.title,
          message: n.message,
          timestamp: n.timestamp,
          isRead: true,
          type: n.type,
        );
      }
      return n;
    }).toList();
    
    await _saveNotifications(updatedNotifications);
  }

  static Future<void> addNotification(NotificationItem notification) async {
    final notifications = await getNotifications();
    notifications.insert(0, notification);
    await _saveNotifications(notifications);
  }

  static Future<int> getUnreadCount() async {
    final notifications = await getNotifications();
    return notifications.where((n) => !n.isRead).length;
  }
}