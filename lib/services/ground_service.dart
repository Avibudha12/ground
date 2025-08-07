import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/ground.dart';

class GroundService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get all grounds
  Future<List<Ground>> getGrounds() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection('grounds').get();
      final grounds = snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        return Ground.fromMap(data);
      }).toList();

      // If no grounds found in database, return demo grounds for prototype
      if (grounds.isEmpty) {
        return _getDemoGrounds();
      }

      return grounds;
    } catch (e) {
      print('Error fetching grounds: $e');
      // Return demo grounds if there's an error
      return _getDemoGrounds();
    }
  }

  // Get demo grounds for prototype
  List<Ground> _getDemoGrounds() {
    return [
      Ground(
        id: 'demo_1',
        name: 'Premium Futsal Arena',
        description:
            'Professional futsal ground with artificial turf and floodlights',
        imageUrl:
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500',
        pricePerHour: 150.0,
        location: 'Downtown Sports Complex',
        latitude: 14.5995,
        longitude: 120.9842,
        amenities: ['Floodlights', 'Parking', 'Shower', 'Equipment'],
        rating: 4.5,
        reviewCount: 128,
      ),
      Ground(
        id: 'demo_2',
        name: 'Green Valley Futsal',
        description: 'Natural grass futsal ground with scenic views',
        imageUrl:
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=500',
        pricePerHour: 120.0,
        location: 'Green Valley Park',
        latitude: 14.6091,
        longitude: 120.9742,
        amenities: ['Natural Grass', 'Parking', 'Refreshments'],
        rating: 4.2,
        reviewCount: 95,
      ),
      Ground(
        id: 'demo_3',
        name: 'Urban Futsal Center',
        description: 'Modern indoor futsal facility with climate control',
        imageUrl:
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=500',
        pricePerHour: 180.0,
        location: 'Urban Sports Hub',
        latitude: 14.5895,
        longitude: 120.9942,
        amenities: ['Air Conditioning', 'Premium Turf', 'Locker Rooms', 'Cafe'],
        rating: 4.8,
        reviewCount: 156,
      ),
      Ground(
        id: 'demo_4',
        name: 'Community Sports Hub',
        description: 'Affordable futsal ground perfect for local teams',
        imageUrl:
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500',
        pricePerHour: 80.0,
        location: 'Community Center',
        latitude: 14.6195,
        longitude: 120.9642,
        amenities: ['Basic Turf', 'Parking', 'Water Dispenser'],
        rating: 4.0,
        reviewCount: 67,
      ),
      Ground(
        id: 'demo_5',
        name: 'Elite Sports Center',
        description: 'High-end futsal facility with premium amenities',
        imageUrl:
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=500',
        pricePerHour: 160.0,
        location: 'Elite Sports Complex',
        latitude: 14.5695,
        longitude: 121.0142,
        amenities: [
          'Premium Turf',
          'Floodlights',
          'Locker Rooms',
          'Shower Facilities',
          'Equipment Shop'
        ],
        rating: 4.7,
        reviewCount: 142,
      ),
    ];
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
      {
        'name': 'Champions League Arena',
        'description':
            'Professional-grade futsal facility with tournament standards',
        'imageUrl':
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500',
        'pricePerHour': 200.0,
        'location': 'Sports District',
        'latitude': 14.5795,
        'longitude': 121.0042,
        'amenities': [
          'Professional Turf',
          'Floodlights',
          'VIP Lounge',
          'Equipment Rental',
          'First Aid'
        ],
        'rating': 4.9,
        'reviewCount': 203,
      },
      {
        'name': 'Community Sports Hub',
        'description': 'Affordable futsal ground perfect for local teams',
        'imageUrl':
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=500',
        'pricePerHour': 80.0,
        'location': 'Community Center',
        'latitude': 14.6195,
        'longitude': 120.9642,
        'amenities': ['Basic Turf', 'Parking', 'Water Dispenser'],
        'rating': 4.0,
        'reviewCount': 67,
      },
      {
        'name': 'Elite Sports Center',
        'description': 'High-end futsal facility with premium amenities',
        'imageUrl':
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500',
        'pricePerHour': 160.0,
        'location': 'Elite Sports Complex',
        'latitude': 14.5695,
        'longitude': 121.0142,
        'amenities': [
          'Premium Turf',
          'Floodlights',
          'Locker Rooms',
          'Shower Facilities',
          'Equipment Shop'
        ],
        'rating': 4.7,
        'reviewCount': 142,
      },
      {
        'name': 'Pro Futsal Stadium',
        'description': 'Large capacity futsal stadium for major events',
        'imageUrl':
            'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=500',
        'pricePerHour': 250.0,
        'location': 'Sports Stadium District',
        'latitude': 14.5595,
        'longitude': 121.0242,
        'amenities': [
          'Stadium Seating',
          'Professional Turf',
          'Broadcast Facilities',
          'VIP Areas',
          'Food Court'
        ],
        'rating': 4.6,
        'reviewCount': 89,
      },
      {
        'name': 'Neighborhood Futsal',
        'description': 'Cozy neighborhood futsal ground for casual play',
        'imageUrl':
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=500',
        'pricePerHour': 60.0,
        'location': 'Residential Area',
        'latitude': 14.6295,
        'longitude': 120.9542,
        'amenities': ['Basic Turf', 'Simple Lighting', 'Benches'],
        'rating': 3.8,
        'reviewCount': 45,
      },
    ];

    for (var ground in grounds) {
      await _firestore.collection('grounds').add(ground);
    }
  }
}
