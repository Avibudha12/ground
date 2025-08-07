import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/ground.dart';

class GroundService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get all grounds
  Future<List<Ground>> getGrounds() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('grounds').get();
      return snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return Ground.fromMap(data);
      }).toList();
    } catch (e) {
      print('Error fetching grounds: $e');
      return [];
    }
  }

  // Get ground by ID
  Future<Ground?> getGroundById(String id) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('grounds').doc(id).get();
      if (doc.exists) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return Ground.fromMap(data);
      }
      return null;
    } catch (e) {
      print('Error fetching ground: $e');
      return null;
    }
  }

  // Add sample grounds (for development)
  Future<void> addSampleGrounds() async {
    final grounds = [
      {
        'name': 'Premium Futsal Arena',
        'description':
            'Professional futsal ground with artificial turf and floodlights',
        'imageUrl':
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500',
        'pricePerHour': 150.0,
        'location': 'Downtown Sports Complex',
        'latitude': 14.5995,
        'longitude': 120.9842,
        'amenities': ['Floodlights', 'Parking', 'Shower', 'Equipment'],
        'rating': 4.5,
        'reviewCount': 128,
      },
      {
        'name': 'Green Valley Futsal',
        'description': 'Natural grass futsal ground with scenic views',
        'imageUrl':
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=500',
        'pricePerHour': 120.0,
        'location': 'Green Valley Park',
        'latitude': 14.6091,
        'longitude': 120.9742,
        'amenities': ['Natural Grass', 'Parking', 'Refreshments'],
        'rating': 4.2,
        'reviewCount': 95,
      },
      {
        'name': 'Urban Futsal Center',
        'description': 'Modern indoor futsal facility with climate control',
        'imageUrl':
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=500',
        'pricePerHour': 180.0,
        'location': 'Urban Sports Hub',
        'latitude': 14.5895,
        'longitude': 120.9942,
        'amenities': [
          'Air Conditioning',
          'Premium Turf',
          'Locker Rooms',
          'Cafe'
        ],
        'rating': 4.8,
        'reviewCount': 156,
      },
    ];

    for (var ground in grounds) {
      await _firestore.collection('grounds').add(ground);
    }
  }
}
