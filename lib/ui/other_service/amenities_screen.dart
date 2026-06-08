import 'package:flutter/material.dart';
import 'package:society_management/ui/form/add_amenities_screen.dart';

class AmenitiesScreen extends StatelessWidget {
  const AmenitiesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Amenities"),
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF2C3E50),
          elevation: 0,
          titleTextStyle: const TextStyle(
            color: Color(0xFF2C3E50),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        body:  SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              const Text(
                'Available Amenities',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AddAmenityScreen(),));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3CE792),
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Amenities Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85,
            children: [
              _buildAmenityCard(
                'Swimming Pool',
                Icons.pool,
                'Open 6 AM - 8 PM',
                'Available',
                const Color(0xFF3498DB),
                true,
              ),
              _buildAmenityCard(
                'Gym',
                Icons.fitness_center,
                'Open 24/7',
                'Available',
                const Color(0xFF27AE60),
                true,
              ),
              _buildAmenityCard(
                'Party Hall',
                Icons.celebration,
                'Booking Required',
                'Booked',
                const Color(0xFFE74C3C),
                false,
              ),
              _buildAmenityCard(
                'Clubhouse',
                Icons.house,
                'Open 8 AM - 10 PM',
                'Available',
                const Color(0xFF9B59B6),
                true,
              ),
              _buildAmenityCard(
                'Tennis Court',
                Icons.sports_tennis,
                'Open 6 AM - 8 PM',
                'Available',
                const Color(0xFFF39C12),
                true,
              ),
              _buildAmenityCard(
                'Children Park',
                Icons.child_care,
                'Open 6 AM - 8 PM',
                'Available',
                const Color(0xFF1ABC9C),
                true,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Recent Bookings
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Bookings',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {},
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Booking List
          ...List.generate(
            5,
                (index) => _buildBookingCard(
              index % 2 == 0 ? 'Party Hall' : 'Tennis Court',
              'Flat ${101 + index}',
              'Feb ${15 + index}, 2026',
              '${6 + index}:00 PM - ${10 + index}:00 PM',
              index % 3 == 0 ? 'Confirmed' : (index % 3 == 1 ? 'Pending' : 'Completed'),
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildAmenityCard(
      String name,
      IconData icon,
      String timing,
      String status,
      Color color,
      bool isAvailable,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: isAvailable ? const Color(0xFF27AE60) : const Color(0xFFE74C3C),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                timing,
                style: TextStyle(fontSize: 11, color: Colors.grey[600]),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: isAvailable ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  minimumSize: const Size(double.infinity, 36),
                ),
                child: Text(
                  isAvailable ? 'Book Now' : 'Booked',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBookingCard(
      String amenity,
      String flat,
      String date,
      String time,
      String status,
      ) {
    Color statusColor;
    if (status == 'Confirmed') {
      statusColor = const Color(0xFF27AE60);
    } else if (status == 'Pending') {
      statusColor = const Color(0xFFF39C12);
    } else {
      statusColor = const Color(0xFF95A5A6);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  amenity,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.home, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(flat, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                    const SizedBox(width: 12),
                    Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(date, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(time, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}