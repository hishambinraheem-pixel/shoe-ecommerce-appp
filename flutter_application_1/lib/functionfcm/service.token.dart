import 'dart:convert';

import 'package:http/http.dart' as http;

class FCMService {

  Future<void> sendNotification({
    required String token,
    required String title,
    required String body,
  }) async {

    await http.post(

      Uri.parse(
          'https://fcm.googleapis.com/fcm/send'),

      headers: {

        'Content-Type': 'application/json',

        'Authorization':
        'key=YOUR_SERVER_KEY',
      },

      body: jsonEncode({

        "to": token,

        "notification": {
          "title": title,
          "body": body,
        }

      }),

    );

  }

}