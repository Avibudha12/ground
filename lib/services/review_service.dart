import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/review.dart';

class ReviewService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get reviews for a specific ground
  Future<List<Review>> getGroundReviews(String groundId) async {
    try {
      final querySnapshot = await _firestore
          .collection('reviews')
          .where('groundId', isEqualTo: groundId)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => Review.fromMap({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      debugPrint('Error getting ground reviews: $e');
      return [];
    }
  }

  // Add a new review
  Future<bool> addReview({
    required String groundId,
    required String groundName,
    required double rating,
    required String comment,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Check if user has already reviewed this ground
      final existingReview = await _firestore
          .collection('reviews')
          .where('userId', isEqualTo: user.uid)
          .where('groundId', isEqualTo: groundId)
          .get();

      if (existingReview.docs.isNotEmpty) {
        debugPrint('User has already reviewed this ground');
        return false;
      }

      final review = {
        'userId': user.uid,
        'groundId': groundId,
        'groundName': groundName,
        'userName': user.email?.split('@')[0] ?? 'Anonymous',
        'rating': rating,
        'comment': comment,
        'createdAt': Timestamp.now(),
      };

      await _firestore.collection('reviews').add(review);
      debugPrint('Review added successfully');
      return true;
    } catch (e) {
      debugPrint('Error adding review: $e');
      return false;
    }
  }

  // Update an existing review
  Future<bool> updateReview({
    required String reviewId,
    required double rating,
    required String comment,
  }) async {
    try {
      await _firestore.collection('reviews').doc(reviewId).update({
        'rating': rating,
        'comment': comment,
        'updatedAt': Timestamp.now(),
      });
      debugPrint('Review updated successfully');
      return true;
    } catch (e) {
      debugPrint('Error updating review: $e');
      return false;
    }
  }

  // Delete a review
  Future<bool> deleteReview(String reviewId) async {
    try {
      await _firestore.collection('reviews').doc(reviewId).delete();
      debugPrint('Review deleted successfully');
      return true;
    } catch (e) {
      debugPrint('Error deleting review: $e');
      return false;
    }
  }

  // Get user's reviews
  Future<List<Review>> getUserReviews() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return [];

      final querySnapshot = await _firestore
          .collection('reviews')
          .where('userId', isEqualTo: user.uid)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => Review.fromMap({...doc.data(), 'id': doc.id}))
          .toList();
    } catch (e) {
      debugPrint('Error getting user reviews: $e');
      return [];
    }
  }

  // Check if user has reviewed a ground
  Future<bool> hasUserReviewed(String groundId) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      final querySnapshot = await _firestore
          .collection('reviews')
          .where('userId', isEqualTo: user.uid)
          .where('groundId', isEqualTo: groundId)
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      debugPrint('Error checking if user has reviewed: $e');
      return false;
    }
  }

  // Get average rating for a ground
  Future<double> getAverageRating(String groundId) async {
    try {
      final querySnapshot = await _firestore
          .collection('reviews')
          .where('groundId', isEqualTo: groundId)
          .get();

      if (querySnapshot.docs.isEmpty) return 0.0;

      double totalRating = 0.0;
      int reviewCount = 0;

      for (final doc in querySnapshot.docs) {
        final data = doc.data();
        totalRating += (data['rating'] ?? 0.0).toDouble();
        reviewCount++;
      }

      return reviewCount > 0 ? totalRating / reviewCount : 0.0;
    } catch (e) {
      debugPrint('Error getting average rating: $e');
      return 0.0;
    }
  }
}
