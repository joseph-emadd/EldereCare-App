import 'dart:convert';
import 'package:http/http.dart' as http;

class TwilioService {
  // Twilio credentials are passed at build time, never stored in the code:
  // flutter run --dart-define=TWILIO_ACCOUNT_SID=... --dart-define=TWILIO_AUTH_TOKEN=... --dart-define=TWILIO_NUMBER=+1...
  final String accountSid = const String.fromEnvironment('TWILIO_ACCOUNT_SID');
  final String authToken = const String.fromEnvironment('TWILIO_AUTH_TOKEN');
  final String twilioNumber = const String.fromEnvironment('TWILIO_NUMBER');

  Future<void> sendEmergencySMS(String toNumber, String message) async {
    final url = Uri.parse('https://api.twilio.com/2010-04-01/Accounts/$accountSid/Messages.json');
    final credentials = '$accountSid:$authToken';
    final basicAuth = 'Basic ${base64Encode(utf8.encode(credentials))}';

    try {
      final response = await http.post(
        url,
        headers: {'Authorization': basicAuth},
        body: {
          'From': twilioNumber,
          'To': toNumber,
          'Body': message,
        },
      );

      if (response.statusCode == 201) {
        print('SMS sent successfully');
      } else {
        print('Failed to send SMS: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Error sending SMS: $e');
    }
  }

  Future<void> makeEmergencyCall(String toNumber) async {
    final url = Uri.parse('https://api.twilio.com/2010-04-01/Accounts/$accountSid/Calls.json');
    final credentials = '$accountSid:$authToken';
    final basicAuth = 'Basic ${base64Encode(utf8.encode(credentials))}';

    try {
      final response = await http.post(
        url,
        headers: {'Authorization': basicAuth},
        body: {
          'From': twilioNumber,
          'To': toNumber,
          'Url': 'http://demo.twilio.com/docs/voice.xml', // Twilio-hosted URL for the call
        },
      );

      if (response.statusCode == 201) {
        print('Call placed successfully');
      } else {
        print('Failed to place call: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      print('Error making call: $e');
    }
  }
}
