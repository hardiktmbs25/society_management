import 'package:flutter/material.dart';
import 'package:society_management/ui/auth/login_screen.dart';
import 'package:society_management/ui/dashboard/staff_management_screen.dart';
import '../dashboard/complaints_screen.dart';
import '../management_service/dashboard_screen.dart';
import '../dashboard/management_screen.dart';
import '../dashboard/payments_screen.dart';
import '../other_service/reports_screen.dart';
import '../dashboard/residents_screen.dart';
import '../management_service/parking_management_screen.dart';
import '../management_service/vendor_management_screen.dart';
import '../other_service/amenities_screen.dart';
import '../management_service/expense_management_screen.dart';
import '../management_service/flat_management_screen.dart';
import '../management_service/income_management_screen.dart';
import '../management_service/member_management_screen.dart';
import '../other_service/document_screen.dart';
import '../other_service/emergency_contacts_screen.dart';
import '../other_service/event_booking_screen.dart';
import '../other_service/notices_screen.dart';
import '../other_service/settings_screen.dart';
import '../other_service/visitors_screen.dart';


class MainScreen extends StatefulWidget {
const MainScreen({Key? key}) : super(key: key);

static MainScreenState? of(BuildContext context) {
return context.findAncestorStateOfType<MainScreenState>();
}

@override
State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  String _currentPage = 'Management';

  void pushScreen(String page) {
    Widget screen;

    switch (page) {
      case 'Dashboard':
        screen = const DashboardScreen();
        break;
      case 'Notices':
        screen = const NoticesScreen();
        break;
      case 'Amenities':
        screen = const AmenitiesScreen();
        break;
      case 'Visitors':
        screen = const VisitorsScreen();
        break;
      case 'Reports':
        screen = const ReportsScreen();
        break;
      case 'Settings':
        screen = const SettingsScreen();
        break;
      case 'Member Management':
        screen = const MemberManagementScreen();
        break;
      case 'Flat/Unit Management':
        screen = const FlatManagementScreen();
        break;
      case 'Expense Management':
        screen = const ExpenseManagementScreen();
        break;
      case 'Income Management':
        screen = const IncomeManagementScreen();
        break;
      case 'Parking Management':
        screen = const ParkingManagementScreen();
        break;
      case 'Documents':
        screen = const DocumentsScreen();
        break;
      case 'Emergency Contacts':
        screen = const EmergencyContactsScreen();
        break;
      case 'Vendor Management':
        screen = const VendorManagementScreen();
        break;
      case 'Events & Booking':
        screen = const EventsBookingScreen();
        break;
      case 'AI Insights':
        screen = const AIInsightsScreen();
        break;
      case 'Residents':
        screen = const ResidentsScreen();
        break;
      case 'Staff':
        screen = const StaffManagementScreen();
        break;
      case 'Payments':
        screen = const PaymentsScreen();
        break;
      case 'Complaints':
        screen = const ComplaintsScreen();
        break;
      default:
        screen = const MainScreen();
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_currentPage),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF2C3E50),
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: Color(0xFF2C3E50),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        // Back arrow when NOT on a bottom-nav root page
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => NoticesScreen(),));
                },
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),
      drawer: _buildDrawer(),
      body: ManagementScreen(),
    );
  }

  // ── Drawer ─────────────────────────────────
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: const Color(0xFF37495E),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF37495E)),
            currentAccountPicture: CircleAvatar(
              backgroundColor: const Color(0xFF3498DB),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  image: const DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/logo.png'),
                  ),
                ),
              ),
            ),
            accountName: const Text(
              'Super Admin',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            accountEmail: const Text('admin@society.com'),
          ),
          _drawerItem('Dashboard',          Icons.dashboard),
          _drawerItem('Residents',           Icons.people),
          _drawerItem('Staff',               Icons.badge),
          _drawerItem('Payments',            Icons.payment),
          _drawerItem('Complaints',          Icons.report_problem),
          _drawerItem('Notices',             Icons.notifications_active),
          _drawerItem('Amenities',           Icons.pool),
          _drawerItem('Visitors',            Icons.person_search),
          _drawerItem('Reports',             Icons.bar_chart),
          _drawerItem('Settings',            Icons.settings),
          _sectionDivider('MANAGEMENT'),
          _drawerItem('Member Management',   Icons.person_add),
          _drawerItem('Flat/Unit Management',Icons.home_work),
          _drawerItem('Expense Management',  Icons.money_off),
          _drawerItem('Income Management',   Icons.attach_money),
          _drawerItem('Parking Management',  Icons.local_parking),
          _drawerItem('Documents',           Icons.folder),
          _drawerItem('Emergency Contacts',  Icons.emergency),
          _drawerItem('Vendor Management',   Icons.store),
          _drawerItem('Events & Booking',    Icons.event),
          _sectionDivider('INSIGHTS'),
          _drawerItem('AI Insights',         Icons.psychology),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.white70),
              title: const Text('Logout',
                  style: TextStyle(color: Colors.white70, fontSize: 15)),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return LoginScreen();
                },));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(String title, IconData icon) {
    final isSelected = _currentPage == title;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF3498DB)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: ListTile(
          leading: Icon(icon, color: Colors.white, size: 22),
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          onTap: () {
              pushScreen(title);
          },
        ),
      ),
    );
  }

  Widget _sectionDivider(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Divider(color: Colors.white24, thickness: 1),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 6),
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class AIInsightsScreen extends StatelessWidget {
  const AIInsightsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("AI Insights"),
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF2C3E50),
          elevation: 0,
          titleTextStyle: const TextStyle(
            color: Color(0xFF2C3E50),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        body: Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: const Color(0xFF9B59B6).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.psychology, size: 80, color: Color(0xFF9B59B6)),
            ),
            const SizedBox(height: 24),
            const Text(
              'AI Expense Insights',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'Intelligent analysis of your society expenses, payment patterns and maintenance predictions.',
              style: TextStyle(fontSize: 15, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Generate Insights'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9B59B6),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}