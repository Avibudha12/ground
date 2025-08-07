import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/booking.dart';

class BookingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Create a new booking
  Future<Booking?> createBooking({
    required String groundId,
    required String groundName,
    required DateTime date,
    required String startTime,
    required String endTime,
    required double totalPrice,
    String? notes,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return null;

      final booking = {
        'userId': user.uid,
        'groundId': groundId,
        'groundName': groundName,
        'date': Timestamp.fromDate(date),
        'startTime': startTime,
        'endTime': endTime,
        'totalPrice': totalPrice,
        'status': 'pending',
        'createdAt': Timestamp.now(),
        'notes': notes,
      };

      final docRef = await _firestore.collection('bookings').add(booking);
      final createdBooking = {
        ...booking,
        'id': docRef.id,
      };
      return Booking.fromMap(createdBooking);
    } catch (e) {
      debugPrint('Error creating booking: $e');
      return null;
    }
  }

  // Get user's bookings
  Future<List<Booking>> getUserBookings() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return [];

      QuerySnapshot snapshot = await _firestore
          .collection('bookings')
          .where('userId', isEqualTo: user.uid)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return Booking.fromMap(data);
      }).toList();
    } catch (e) {
      debugPrint('Error fetching user bookings: $e');
      return [];
    }
  }

  // Cancel booking
  Future<bool> cancelBooking(String bookingId) async {
    try {
      await _firestore
          .collection('bookings')
          .doc(bookingId)
          .update({'status': 'cancelled'});
      return true;
    } catch (e) {
      debugPrint('Error cancelling booking: $e');
      return false;
    }
  }

  // Check if ground is available for given time
  Future<bool> isGroundAvailable(
      String groundId, DateTime date, String startTime, String endTime) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('bookings')
          .where('groundId', isEqualTo: groundId)
          .where('date', isEqualTo: Timestamp.fromDate(date))
          .where('status', whereIn: ['pending', 'confirmed']).get();

      for (var doc in snapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String existingStart = data['startTime'];
        String existingEnd = data['endTime'];

        // Check for time overlap using proper string comparison
        if (_hasTimeOverlap(startTime, endTime, existingStart, existingEnd)) {
          return false;
        }
      }
      return true;
    } catch (e) {
      debugPrint('Error checking availability: $e');
      return false;
    }
  }

  // Helper method to check time overlap
  bool _hasTimeOverlap(String start1, String end1, String start2, String end2) {
    // Convert time strings to minutes for easier comparison
    int start1Minutes = _timeStringToMinutes(start1);
    int end1Minutes = _timeStringToMinutes(end1);
    int start2Minutes = _timeStringToMinutes(start2);
    int end2Minutes = _timeStringToMinutes(end2);

    // Check for overlap: if one booking starts before another ends and ends after the other starts
    return start1Minutes < end2Minutes && end1Minutes > start2Minutes;
  }

  // Helper method to convert time string (HH:MM) to minutes
  int _timeStringToMinutes(String timeString) {
    List<String> parts = timeString.split(':');
    int hours = int.parse(parts[0]);
    int minutes = int.parse(parts[1]);
    return hours * 60 + minutes;
  }
}
