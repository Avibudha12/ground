import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/booking.dart';

class DemoBookingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Add demo bookings for testing
  Future<void> addDemoBookings() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        debugPrint('No user logged in for demo bookings');
        return;
      }

      final userId = user.uid;
      final now = DateTime.now();

      // Demo booking 1 - Today
      final booking1 = {
        'userId': userId,
        'groundId': 'demo_ground_1',
        'groundName': 'Premium Futsal Arena',
        'date': Timestamp.fromDate(now),
        'startTime': '14:00',
        'endTime': '16:00',
        'totalPrice': 80.0,
        'status': 'confirmed',
        'createdAt': Timestamp.fromDate(now),
        'notes': 'Demo booking for testing - confirmed status',
      };

      // Demo booking 2 - Tomorrow
      final booking2 = {
        'userId': userId,
        'groundId': 'demo_ground_2',
        'groundName': 'Elite Sports Center',
        'date': Timestamp.fromDate(now.add(const Duration(days: 1))),
        'startTime': '18:00',
        'endTime': '20:00',
        'totalPrice': 120.0,
        'status': 'pending',
        'createdAt': Timestamp.fromDate(now),
        'notes': 'Demo booking for testing - pending status',
      };

      // Demo booking 3 - Yesterday (cancelled)
      final booking3 = {
        'userId': userId,
        'groundId': 'demo_ground_3',
        'groundName': 'Community Sports Hub',
        'date': Timestamp.fromDate(now.subtract(const Duration(days: 1))),
        'startTime': '10:00',
        'endTime': '12:00',
        'totalPrice': 60.0,
        'status': 'cancelled',
        'createdAt': Timestamp.fromDate(now.subtract(const Duration(days: 2))),
        'notes': 'Demo booking for testing - cancelled status',
      };

      // Demo booking 4 - Next week
      final booking4 = {
        'userId': userId,
        'groundId': 'demo_ground_4',
        'groundName': 'Pro Futsal Stadium',
        'date': Timestamp.fromDate(now.add(const Duration(days: 7))),
        'startTime': '20:00',
        'endTime': '22:00',
        'totalPrice': 100.0,
        'status': 'confirmed',
        'createdAt': Timestamp.fromDate(now),
        'notes': 'Demo booking for testing - next week confirmed',
      };

      // Demo booking 5 - This weekend
      final booking5 = {
        'userId': userId,
        'groundId': 'demo_ground_5',
        'groundName': 'Champions League Arena',
        'date': Timestamp.fromDate(now.add(const Duration(days: 3))),
        'startTime': '16:00',
        'endTime': '18:00',
        'totalPrice': 90.0,
        'status': 'pending',
        'createdAt': Timestamp.fromDate(now),
        'notes': 'Demo booking for testing - weekend pending',
      };

      final bookings = [booking1, booking2, booking3, booking4, booking5];

      // Add all demo bookings
      for (int i = 0; i < bookings.length; i++) {
        final booking = bookings[i];
        await _firestore.collection('bookings').add(booking);
        debugPrint('Added demo booking ${i + 1}: ${booking['groundName']}');
      }

      debugPrint('Successfully added ${bookings.length} demo bookings');
    } catch (e) {
      debugPrint('Error adding demo bookings: $e');
    }
  }

  // Add a single demo booking
  Future<void> addDemoBooking({
    required String groundId,
    required String date,
    required String time,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        debugPrint('No user logged in for demo booking');
        return;
      }

      final userId = user.uid;
      final now = DateTime.now();

      final booking = {
        'userId': userId,
        'groundId': groundId,
        'groundName': 'Demo Futsal Ground',
        'date': Timestamp.fromDate(now),
        'startTime': time,
        'endTime':
            '${time.split(':')[0]}:${(int.parse(time.split(':')[1]) + 2).toString().padLeft(2, '0')}',
        'totalPrice': 50.0,
        'status': 'confirmed',
        'createdAt': Timestamp.fromDate(now),
        'notes': 'Quick demo booking for testing',
      };

      await _firestore.collection('bookings').add(booking);
      debugPrint('Added quick demo booking');
    } catch (e) {
      debugPrint('Error adding quick demo booking: $e');
      rethrow;
    }
  }

  // Clear all demo bookings for current user
  Future<void> clearDemoBookings() async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        debugPrint('No user logged in to clear demo bookings');
        return;
      }

      final userId = user.uid;

      // Get all bookings for current user
      final querySnapshot = await _firestore
          .collection('bookings')
          .where('userId', isEqualTo: userId)
          .get();

      // Delete all bookings
      for (final doc in querySnapshot.docs) {
        await doc.reference.delete();
      }

      debugPrint('Cleared ${querySnapshot.docs.length} demo bookings');
    } catch (e) {
      debugPrint('Error clearing demo bookings: $e');
    }
  }

  // Check if user has any bookings
  Future<bool> hasBookings() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      final userId = user.uid;

      final querySnapshot = await _firestore
          .collection('bookings')
          .where('userId', isEqualTo: userId)
          .limit(1)
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      debugPrint('Error checking bookings: $e');
      return false;
    }
  }
}
