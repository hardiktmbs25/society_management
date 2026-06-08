import 'package:flutter/material.dart';

import '../../form/form_final.dart';

class ComplaintManagementScreen extends StatefulWidget {
  const ComplaintManagementScreen({Key? key}) : super(key: key);
  @override
  State<ComplaintManagementScreen> createState() =>
      _ComplaintManagementScreenState();
}

class _ComplaintManagementScreenState
    extends State<ComplaintManagementScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 4, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  static const _complaints = [
    {'flat': 'A-204', 'category': 'Plumbing',    'priority': 'High',   'status': 'Open',        'staff': 'Ravi Kumar',   'tab': 0},
    {'flat': 'B-101', 'category': 'Electrical',  'priority': 'Medium', 'status': 'In Progress', 'staff': 'Suresh P.',    'tab': 1},
    {'flat': 'C-305', 'category': 'Lift',         'priority': 'High',   'status': 'In Progress', 'staff': 'Anil S.',     'tab': 1},
    {'flat': 'A-102', 'category': 'Cleaning',    'priority': 'Low',    'status': 'Resolved',    'staff': 'Meena T.',     'tab': 2},
    {'flat': 'D-202', 'category': 'Noise',        'priority': 'Medium', 'status': 'Open',        'staff': 'Unassigned',  'tab': 0},
    {'flat': 'B-303', 'category': 'Security',    'priority': 'High',   'status': 'Resolved',    'staff': 'Ramesh G.',   'tab': 2},
    {'flat': 'C-104', 'category': 'Parking',     'priority': 'Low',    'status': 'Open',        'staff': 'Unassigned',  'tab': 0},
    {'flat': 'A-401', 'category': 'Water',        'priority': 'High',   'status': 'In Progress', 'staff': 'Vijay M.',   'tab': 1},
  ];

  Color _priorityColor(String p) {
    switch (p) {
      case 'High':   return kRed;
      case 'Medium': return kOrange;
      default:       return kGreen;
    }
  }

  Color _statusColor(String s) {
    switch (s) {
      case 'Open':        return kRed;
      case 'In Progress': return kBlue;
      case 'Resolved':    return kGreen;
      default:            return kTextLight;
    }
  }

  List<Map<String, dynamic>> _filtered(int tab) {
    if (tab == 0) return _complaints; // All
    return _complaints
        .where((c) => c['tab'] == tab - 1)
        .toList();
  }

  void _showAssignSheet(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => const _AssignStaffSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [kBlue, Color(0xFF3D566E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),        title: const Text('Complaints',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        actions: [
          IconButton(
              icon: const Icon(Icons.filter_list_rounded, color: Colors.white),
              onPressed: () {}),
        ],
        bottom: TabBar(
          controller: _tabs,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white54,
          indicatorColor: kBlue,
          indicatorWeight: 3,
          labelStyle: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 13),
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Open'),
            Tab(text: 'In Progress'),
            Tab(text: 'Resolved'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: List.generate(4, (tab) {
          final items = _filtered(tab);
          if (items.isEmpty) {
            return Center(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle_outline_rounded,
                        size: 60, color: kGreen.withOpacity(0.4)),
                    const SizedBox(height: 12),
                    const Text('No complaints here!',
                        style: TextStyle(color: kTextLight)),
                  ]),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (ctx, i) =>
                _ComplaintCard(
                  item: items[i],
                  onAssign: () => _showAssignSheet(ctx),
                  priorityColor: _priorityColor(items[i]['priority']!),
                  statusColor: _statusColor(items[i]['status']!),
                ),
          );
        }),
      ),
    );
  }
}

class _ComplaintCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onAssign;
  final Color priorityColor;
  final Color statusColor;
  const _ComplaintCard({
    required this.item,
    required this.onAssign,
    required this.priorityColor,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: kCardDec(border: priorityColor.withOpacity(0.25)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // ── Coloured top strip ──────────────────────────────
      Container(
        height: 5,
        decoration: BoxDecoration(
          color: priorityColor,
          borderRadius:
          const BorderRadius.vertical(top: Radius.circular(15)),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: flat + badges
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: priorityColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('Flat ${item['flat']}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12)),
              ),
              const SizedBox(width: 8),
              kBadge(item['priority']!,
                  priorityColor.withOpacity(0.12), priorityColor),
              const Spacer(),
              kBadge(item['status']!,
                  statusColor.withOpacity(0.12), statusColor),
            ]),
            const SizedBox(height: 10),
            // Category
            Row(children: [
              const Icon(Icons.category_rounded,
                  size: 15, color: kTextLight),
              const SizedBox(width: 6),
              Text(item['category']!,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: kTextDark)),
            ]),
            const SizedBox(height: 6),
            // Assigned staff
            Row(children: [
              const Icon(Icons.person_rounded,
                  size: 15, color: kTextLight),
              const SizedBox(width: 6),
              Text('Assigned: ${item['staff']}',
                  style: const TextStyle(
                      fontSize: 12, color: kTextLight)),
            ]),
            const SizedBox(height: 12),
            // Buttons
            Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onAssign,
                  icon: const Icon(Icons.assignment_ind_rounded, size: 16),
                  label: const Text('Assign Staff'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: kBlue,
                    side: const BorderSide(color: kBlue),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.open_in_new_rounded, size: 16),
                  label: const Text('View Details'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: priorityColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ]),
          ],
        ),
      ),
    ]),
  );
}

// ── Assign Staff Bottom Sheet ─────────────────────────────────────
class _AssignStaffSheet extends StatelessWidget {
  const _AssignStaffSheet();

  static const _staff = [
    {'name': 'Ravi Kumar',   'role': 'Plumber',      'status': 'Available', 'icon': Icons.plumbing_rounded,         'color': kBlue},
    {'name': 'Anil Sharma',  'role': 'Electrician',  'status': 'On Duty',   'icon': Icons.electric_bolt_rounded,    'color': kOrange},
    {'name': 'Meena Tiwari', 'role': 'Housekeeping', 'status': 'Available', 'icon': Icons.cleaning_services_rounded,'color': kGreen},
    {'name': 'Ramesh Gupta', 'role': 'Security',     'status': 'On Duty',   'icon': Icons.security_rounded,         'color': kRed},
    {'name': 'Suresh Patel', 'role': 'Gardener',     'status': 'Available', 'icon': Icons.grass_rounded,            'color': kTeal},
  ];

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      // Handle
      Container(
        width: 40, height: 4,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      const SizedBox(height: 16),
      Row(children: [
        const Text('Assign Staff Member',
            style: TextStyle(fontSize: 17,
                fontWeight: FontWeight.bold, color: kTextDark)),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ]),
      const SizedBox(height: 12),
      ..._staff.map((s) {
        final c = s['color'] as Color;
        final avail = s['status'] == 'Available';
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: avail ? Colors.white : Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
                color: avail ? c.withOpacity(0.30) : kBorder),
          ),
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: c.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(s['icon'] as IconData, color: c, size: 22),
            ),
            title: Text(s['name'] as String,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 14)),
            subtitle: Text(s['role'] as String,
                style: const TextStyle(
                    fontSize: 12, color: kTextLight)),
            trailing: avail
                ? ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: c,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 8),
              ),
              child: const Text('Assign',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold)),
            )
                : kBadge('On Duty',
                kOrange.withOpacity(0.12), kOrange),
          ),
        );
      }).toList(),
    ]),
  );
}




