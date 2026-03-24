import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';

class EmailService {
  static const String serviceId = 'service_v3d7z39';
  static const String templateId = 'template_nrj8kjv';
  static const String userId = 'KP3fHJ_hXK_eoORsM';
  static const String apiUrl = 'https://api.emailjs.com/api/v1.0/email/send';

  Future<Map<String, dynamic>> sendEmailNotification({
    required String name,
    required String email,
    required String message,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'service_id': serviceId,
          'template_id': templateId,
          'user_id': userId,
          'template_params': {
            'to_name': 'Sabarinathan',
            'from_name': name,
            'from_email': email,
            'message': message,
            'reply_to': email,
            'timestamp': DateTime.now().toLocal().toString(),
          },
        }),
      );

      if (response.statusCode == 200) {
        return {'success': true, 'response': response.body};
      } else {
        return {'success': false, 'error': response.body};
      }
    } catch (e) {
      return {'success': false, 'error': e.toString()};
    }
  }
}
