import 'package:flutter/foundation.dart';
import '../services/ground_service.dart';

class SampleData {
  static final GroundService _groundService = GroundService();

  static Future<void> addSampleGrounds() async {
    try {
      await _groundService.addSampleGrounds();
      debugPrint('Sample grounds added successfully!');
    } catch (e) {
      debugPrint('Error adding sample grounds: $e');
    }
  }
}
