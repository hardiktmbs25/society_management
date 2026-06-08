import 'package:flutter/material.dart';
import 'package:society_management/ui/form/add_emergency_screen.dart';

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({Key? key}) : super(key: key);

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Emergency Contacts"),
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF2C3E50),
          elevation: 0,
          titleTextStyle: const TextStyle(
            color: Color(0xFF2C3E50),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        body: SingleChildScrollView(
          scrollDirection:  Axis.vertical,
          child: Column(
                children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search contacts...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF8F9FA),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => AddEmergencyContactScreen(),));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE74C3C),
                        padding: const EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Icon(Icons.add, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Category Filters
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All'),
                      _buildFilterChip('Emergency'),
                      _buildFilterChip('Medical'),
                      _buildFilterChip('Utility'),
                      _buildFilterChip('Committee'),
                      _buildFilterChip('Services'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Quick Emergency Buttons
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Quick Emergency Dial',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildQuickDialButton(
                        '🚓 Police',
                        '100',
                        const Color(0xFF3498DB),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildQuickDialButton(
                        '🚒 Fire',
                        '101',
                        const Color(0xFFE74C3C),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildQuickDialButton(
                        '🚑 Ambulance',
                        '102',
                        const Color(0xFF27AE60),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildQuickDialButton(
                        '⚡ Electricity',
                        '1912',
                        const Color(0xFFF39C12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Divider(),
          ),

          // All Contacts List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'All Contacts',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${_getContactCount()} contacts',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          // Contacts List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                // Emergency Services
                _buildSectionHeader('Emergency Services'),
                _buildContactCard(
                  'Police Station',
                  'Emergency',
                  '100',
                  'police@station.gov',
                  '24/7 Available',
                  Icons.local_police,
                  const Color(0xFF3498DB),
                  true,
                ),
                _buildContactCard(
                  'Fire Brigade',
                  'Emergency',
                  '101',
                  'fire@brigade.gov',
                  '24/7 Available',
                  Icons.local_fire_department,
                  const Color(0xFFE74C3C),
                  true,
                ),
                _buildContactCard(
                  'Ambulance Service',
                  'Emergency',
                  '102',
                  'ambulance@hospital.com',
                  '24/7 Available',
                  Icons.local_hospital,
                  const Color(0xFF27AE60),
                  true,
                ),

                // Medical Services
                _buildSectionHeader('Medical Services'),
                _buildContactCard(
                  'City Hospital',
                  'Medical',
                  '+91 98765 43210',
                  'info@cityhospital.com',
                  'Open 24/7',
                  Icons.medical_services,
                  const Color(0xFF27AE60),
                  false,
                ),
                _buildContactCard(
                  'Apollo Pharmacy',
                  'Medical',
                  '+91 98765 43211',
                  'apollo@pharmacy.com',
                  '8 AM - 10 PM',
                  Icons.local_pharmacy,
                  const Color(0xFF1ABC9C),
                  false,
                ),
                _buildContactCard(
                  'Dr. Sharma - General Physician',
                  'Medical',
                  '+91 98765 43212',
                  'dr.sharma@clinic.com',
                  'Mon-Sat, 9 AM - 6 PM',
                  Icons.person,
                  const Color(0xFF27AE60),
                  false,
                ),

                // Utility Services
                _buildSectionHeader('Utility Services'),
                _buildContactCard(
                  'Electricity Board',
                  'Utility',
                  '1912',
                  'helpdesk@electricity.gov',
                  '24/7 Helpline',
                  Icons.electric_bolt,
                  const Color(0xFFF39C12),
                  false,
                ),
                _buildContactCard(
                  'Water Supply Department',
                  'Utility',
                  '+91 98765 43213',
                  'water@municipal.gov',
                  '8 AM - 8 PM',
                  Icons.water_drop,
                  const Color(0xFF3498DB),
                  false,
                ),
                _buildContactCard(
                  'Gas Agency',
                  'Utility',
                  '+91 98765 43214',
                  'gas@agency.com',
                  '9 AM - 6 PM',
                  Icons.local_gas_station,
                  const Color(0xFFE74C3C),
                  false,
                ),

                // Committee Members
                _buildSectionHeader('Society Committee'),
                _buildContactCard(
                  'Mr. Rajesh Kumar - President',
                  'Committee',
                  '+91 98765 43215',
                  'president@society.com',
                  'Flat 101, Tower A',
                  Icons.person_outline,
                  const Color(0xFF9B59B6),
                  false,
                ),
                _buildContactCard(
                  'Mrs. Priya Sharma - Secretary',
                  'Committee',
                  '+91 98765 43216',
                  'secretary@society.com',
                  'Flat 205, Tower B',
                  Icons.person_outline,
                  const Color(0xFF9B59B6),
                  false,
                ),
                _buildContactCard(
                  'Mr. Amit Patel - Treasurer',
                  'Committee',
                  '+91 98765 43217',
                  'treasurer@society.com',
                  'Flat 310, Tower C',
                  Icons.person_outline,
                  const Color(0xFF9B59B6),
                  false,
                ),

                // Essential Services
                _buildSectionHeader('Essential Services'),
                _buildContactCard(
                  'Plumber - Ram Singh',
                  'Services',
                  '+91 98765 43218',
                  'plumber@service.com',
                  'Available 24/7',
                  Icons.plumbing,
                  const Color(0xFF3498DB),
                  false,
                ),
                _buildContactCard(
                  'Electrician - Vijay Kumar',
                  'Services',
                  '+91 98765 43219',
                  'electrician@service.com',
                  '8 AM - 8 PM',
                  Icons.electrical_services,
                  const Color(0xFFF39C12),
                  false,
                ),
                _buildContactCard(
                  'Pest Control Service',
                  'Services',
                  '+91 98765 43220',
                  'pest@control.com',
                  'Mon-Sat, 9 AM - 6 PM',
                  Icons.pest_control,
                  const Color(0xFF27AE60),
                  false,
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
                ],
              ),
        ));
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedCategory == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedCategory = label;
          });
        },
        selectedColor: const Color(0xFFE74C3C).withOpacity(0.2),
        checkmarkColor: const Color(0xFFE74C3C),
        labelStyle: TextStyle(
          color: isSelected ? const Color(0xFFE74C3C) : Colors.grey[700],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildQuickDialButton(String label, String number, Color color) {
    return ElevatedButton(
      onPressed: () {
        // Implement phone call functionality
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            number,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF95A5A6),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildContactCard(
      String name,
      String category,
      String phone,
      String email,
      String availability,
      IconData icon,
      Color color,
      bool isEmergency,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isEmergency
            ? Border.all(color: const Color(0xFFE74C3C), width: 2)
            : null,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          if (isEmergency)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE74C3C),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'EMERGENCY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            color: color,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.phone, size: 14, color: Colors.grey[600]),
                          const SizedBox(width: 6),
                          Text(
                            phone,
                            style:
                            TextStyle(fontSize: 13, color: Colors.grey[700]),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.email, size: 14, color: Colors.grey[600]),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              email,
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey[600]),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.access_time,
                              size: 14, color: Colors.grey[600]),
                          const SizedBox(width: 6),
                          Text(
                            availability,
                            style:
                            TextStyle(fontSize: 12, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: () {
                    // Implement call functionality
                  },
                  icon: const Icon(Icons.phone, size: 18),
                  label: const Text('Call', style: TextStyle(fontSize: 13)),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF27AE60),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    // Implement SMS functionality
                  },
                  icon: const Icon(Icons.message, size: 18),
                  label: const Text('Message', style: TextStyle(fontSize: 13)),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF3498DB),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  int _getContactCount() {
    // In real app, filter based on selected category
    return 18;
  }
}