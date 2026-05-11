import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class WasteService {
  // Use 10.0.2.2 for Android emulator, localhost for others
  String get baseUrl {
    if (!kIsWeb && Platform.isAndroid) {
      return 'http://10.0.2.2:3000/api';
    }
    return 'http://127.0.0.1:3000/api';
  }

  Future<Map<String, dynamic>> getStats() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/stats')).timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Error fetching stats: $e. Falling back to mock data.');
    }
    return {
      'totalDetections': 12840,
      'todayCount': 154,
      'accuracy': 98.4,
      'activeCameras': 12
    };
  }

  Future<List<dynamic>> getDetections() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/detections')).timeout(const Duration(seconds: 15));
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
    } catch (e) {
      debugPrint('Error fetching detections: $e. Falling back to mock data.');
    }
    return [
      {'id': '1', 'label': 'Plastic Bottle', 'confidence': 0.998, 'timestamp': DateTime.now().subtract(const Duration(minutes: 5)).toIso8601String(), 'imageUrl': 'https://placeholder.com/100'},
      {'id': '2', 'label': 'Aluminum Can', 'confidence': 0.942, 'timestamp': DateTime.now().subtract(const Duration(minutes: 15)).toIso8601String(), 'imageUrl': 'https://placeholder.com/100'},
    ];
  }
}
