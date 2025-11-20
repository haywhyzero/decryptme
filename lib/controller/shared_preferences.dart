import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class MessageService {
  static const _key = 'message_history';

  // Save a new message
  static Future<void> saveMessage(String message) async {
    final prefs = await SharedPreferences.getInstance();
    final messages = await getMessages();
    
    if (!messages.contains(message)) {
      messages.add(message);
    }

    await prefs.setString(_key, jsonEncode(messages));
  }

  // Get all messages
  static Future<List<String>> getMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);
    if (data == null) return [];
    return List<String>.from(jsonDecode(data));
  }

  // Clear all history
  static Future<void> clearMessages() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
