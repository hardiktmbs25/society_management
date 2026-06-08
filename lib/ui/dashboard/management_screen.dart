import 'package:flutter/material.dart';
import 'package:society_management/ui/dashboard/payments_screen.dart';
import 'package:society_management/ui/dashboard/staff_management_screen.dart';
import '../home/main_screen.dart';
import '../management_service/expense_management_screen.dart';
import '../management_service/flat_management_screen.dart';
import '../management_service/income_management_screen.dart';
import '../management_service/member_management_screen.dart';
import '../management_service/parking_management_screen.dart';
import '../management_service/vendor_management_screen.dart';
import '../other_service/amenities_screen.dart';
import '../other_service/document_screen.dart';
import '../other_service/emergency_contacts_screen.dart';
import '../other_service/event_booking_screen.dart';
import '../other_service/notices_screen.dart';
import '../other_service/reports_screen.dart';
import '../other_service/settings_screen.dart';
import '../other_service/visitors_screen.dart';
import 'complaints_screen.dart';

class ManagementScreen extends StatelessWidget {
  const ManagementScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Banner card ─────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3498DB), Color(0xFF2980B9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF3498DB).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Society Management',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Manage all society operations\nfrom one place',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.85),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.domain,
                      color: Colors.white, size: 36),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Quick Stats Row ─────────────────
          Row(
            children: [
              _miniStat('Flats', '60', Icons.home_work,
                  const Color(0xFF3498DB)),
              const SizedBox(width: 10),
              _miniStat('Members', '125', Icons.people,
                  const Color(0xFF27AE60)),
              const SizedBox(width: 10),
              _miniStat('Vendors', '28', Icons.store,
                  const Color(0xFF9B59B6)),
              const SizedBox(width: 10),
              _miniStat('Parking', '80', Icons.local_parking,
                  const Color(0xFFF39C12)),
            ],
          ),
          const SizedBox(height: 28),

          // ── Section: Core Management ────────
          _sectionTitle('Core Management'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.2,
            children: [
              _navCard(context, 'Member\nManagement',
                  Icons.person_add, const Color(0xFF3498DB),
                  'Member Management', '125 members'),
              _navCard(context, 'Flat / Unit\nManagement',
                  Icons.home_work, const Color(0xFF27AE60),
                  'Flat/Unit Management', '60 units'),
              _navCard(context, 'Staff\nManagement',
                  Icons.badge, const Color(0xFF9B59B6),
                  'Staff', '24 staff'),
              _navCard(context, 'Vendor\nManagement',
                  Icons.store, const Color(0xFFF39C12),
                  'Vendor Management', '28 vendors'),
            ],
          ),
          const SizedBox(height: 24),

          // ── Section: Financial ──────────────
          _sectionTitle('Financial'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.2,
            children: [
              _navCard(context, 'Income\nManagement',
                  Icons.trending_up, const Color(0xFF27AE60),
                  'Income Management', '₹6,00,000'),
              _navCard(context, 'Expense\nManagement',
                  Icons.trending_down, const Color(0xFFE74C3C),
                  'Expense Management', '₹2,45,000'),
              _navCard(context, 'Reports &\nAnalytics',
                  Icons.bar_chart, const Color(0xFF3498DB),
                  'Reports', 'View reports'),
              _navCard(context, 'Payments',
                  Icons.payment, const Color(0xFF1ABC9C),
                  'Payments', 'Billing & dues'),
            ],
          ),
          const SizedBox(height: 24),

          // ── Section: Facilities ─────────────
          _sectionTitle('Facilities & Services'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.2,
            children: [
              _navCard(context, 'Parking\nManagement',
                  Icons.local_parking, const Color(0xFF3498DB),
                  'Parking Management', '80 slots'),
              _navCard(context, 'Amenities\nBooking',
                  Icons.pool, const Color(0xFF9B59B6),
                  'Amenities', '6 amenities'),
              _navCard(context, 'Events &\nBooking',
                  Icons.event, const Color(0xFF1ABC9C),
                  'Events & Booking', '12 events'),
              _navCard(context, 'Visitor\nManagement',
                  Icons.person_search, const Color(0xFFF39C12),
                  'Visitors', 'Track visitors'),
            ],
          ),
          const SizedBox(height: 24),

          // ── Section: Communication ──────────
          _sectionTitle('Communication & Documents'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.2,
            children: [
              _navCard(context, 'Notice\nBoard',
                  Icons.notifications_active, const Color(0xFF3498DB),
                  'Notices', '24 notices'),
              _navCard(context, 'Society\nDocuments',
                  Icons.folder, const Color(0xFFF39C12),
                  'Documents', '48 documents'),
              _navCard(context, 'Emergency\nContacts',
                  Icons.emergency, const Color(0xFFE74C3C),
                  'Emergency Contacts', '18 contacts'),
              _navCard(context, 'Complaints',
                  Icons.report_problem, const Color(0xFF9B59B6),
                  'Complaints', 'Track issues'),
            ],
          ),
          const SizedBox(height: 24),

          // ── Section: Advanced ───────────────
          _sectionTitle('Advanced'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.2,
            children: [
              _navCard(context, 'AI Expense\nInsights',
                  Icons.psychology, const Color(0xFF9B59B6),
                  'AI Insights', 'Smart analysis'),
              _navCard(context, 'App\nSettings',
                  Icons.settings, const Color(0xFF95A5A6),
                  'Settings', 'Configure app'),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // ── Helpers ─────────────────────────────────
  Widget _sectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 20,
          decoration: BoxDecoration(
            color: const Color(0xFF3498DB),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2C3E50),
          ),
        ),
      ],
    );
  }

  Widget _miniStat(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 6),
            Text(value,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(label,
                style: TextStyle(fontSize: 9, color: Colors.grey[600]),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }

  Widget _navCard(
      BuildContext context,
      String label,
      IconData icon,
      Color color,
      String destination,
      String subtitle,
      ) {
    return GestureDetector(
      onTap: () {
        // Push New Screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => _getScreen(destination),
            ),
          );
        },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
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
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                Icon(Icons.arrow_forward_ios_rounded,
                    size: 14, color: Colors.grey[400]),
              ],
            ),
            // Label + subtitle
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _getScreen(String page) {
    switch (page) {
      case 'Member Management':
        return const MemberManagementScreen();
      case 'Flat/Unit Management':
        return const FlatManagementScreen();
      case 'Staff':
        return const StaffManagementScreen();
      case 'Vendor Management':
        return const VendorManagementScreen();
      case 'Income Management':
        return const IncomeManagementScreen();
      case 'Expense Management':
        return const ExpenseManagementScreen();
      case 'Reports':
        return const ReportsScreen();
      case 'Payments':
        return const PaymentsScreen();
      case 'Parking Management':
        return const ParkingManagementScreen();
      case 'Amenities':
        return const AmenitiesScreen();
      case 'Events & Booking':
        return const EventsBookingScreen();
      case 'Visitors':
        return const VisitorsScreen();
      case 'Notices':
        return const NoticesScreen();
      case 'Documents':
        return const DocumentsScreen();
      case 'Emergency Contacts':
        return const EmergencyContactsScreen();
      case 'Complaints':
        return const ComplaintsScreen();
      case 'AI Insights':
        return const AIInsightsScreen();
      case 'Settings':
        return const SettingsScreen();
      default:
        return const ManagementScreen();
    }
  }
  }
