import 'package:flutter/material.dart';

import '../../form/form_final.dart';

class VisitorMonitoringScreen extends StatefulWidget {
  const VisitorMonitoringScreen({Key? key}) : super(key: key);
  @override
  State<VisitorMonitoringScreen> createState() =>
      _VisitorMonitoringScreenState();
}

class _VisitorMonitoringScreenState extends State<VisitorMonitoringScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  static const _visitors = [
    {'name': 'Arjun Mehta',    'flat': 'A-101', 'time': '09:15 AM', 'purpose': 'Guest',    'status': 'Checked In',  'tab': 0, 'phone': '9876543210'},
    {'name': 'Priya Delivery', 'flat': 'B-202', 'time': '10:30 AM', 'purpose': 'Delivery', 'status': 'Pending',     'tab': 1, 'phone': '9812345678'},
    {'name': 'Cab - Ola',      'flat': 'C-303', 'time': '11:00 AM', 'purpose': 'Cab',      'status': 'Pending',     'tab': 1, 'phone': '9988776655'},
    {'name': 'Ramesh Plumber', 'flat': 'D-401', 'time': '11:45 AM', 'purpose': 'Service',  'status': 'Checked Out', 'tab': 2, 'phone': '9867453210'},
    {'name': 'Sunita Maid',    'flat': 'A-302', 'time': '07:00 AM', 'purpose': 'Domestic', 'status': 'Checked Out', 'tab': 2, 'phone': '9765432100'},
    {'name': 'Akash Kumar',    'flat': 'B-101', 'time': 'N/A',      'purpose': 'Unknown',  'status': 'Blacklisted', 'tab': 3, 'phone': '9800000000'},
  ];

  Color _statusColor(String s) {
    switch (s) {
      case 'Checked In':   return kGreen;
      case 'Pending':      return kOrange;
      case 'Checked Out':  return kBlue;
      case 'Blacklisted':  return kRed;
      default:             return kTextLight;
    }
  }

  List<Map<String, dynamic>> _filtered(int tab) =>
      _visitors.where((v) => v['tab'] == tab).toList();

  @override
  Widget build(BuildContext context) => Scaffold(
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
      ),
      title: const Text('Visitors',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold)),
      iconTheme: const IconThemeData(color: Colors.white),
      elevation: 0,
      bottom: TabBar(
        controller: _tabs,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white54,
        indicatorColor: kBlue,
        indicatorWeight: 3,
        labelStyle: const TextStyle(
            fontWeight: FontWeight.bold, fontSize: 12),
        tabs: const [
          Tab(text: 'Today'),
          Tab(text: 'Pending'),
          Tab(text: 'History'),
          Tab(text: 'Blacklist'),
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
                  Icon(Icons.person_off_rounded,
                      size: 60,
                      color: kTextLight.withOpacity(0.4)),
                  const SizedBox(height: 12),
                  const Text('No visitors here',
                      style: TextStyle(color: kTextLight)),
                ]),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (_, i) {
            final v = items[i];
            final sc = _statusColor(v['status'] as String);
            final isPending = v['status'] == 'Pending';
            final isBlacklisted = v['status'] == 'Blacklisted';

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: kCardDec(
                border: isBlacklisted
                    ? kRed.withOpacity(0.30)
                    : null,
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: sc.withOpacity(0.12),
                        child: Text(
                          (v['name'] as String)[0].toUpperCase(),
                          style: TextStyle(
                              color: sc,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(v['name'] as String,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: kTextDark)),
                            const SizedBox(height: 2),
                            Row(children: [
                              const Icon(Icons.home_rounded,
                                  size: 12, color: kTextLight),
                              const SizedBox(width: 4),
                              Text('Flat ${v['flat']}',
                                  style: const TextStyle(
                                      fontSize: 12, color: kTextLight)),
                              const SizedBox(width: 10),
                              const Icon(Icons.access_time_rounded,
                                  size: 12, color: kTextLight),
                              const SizedBox(width: 4),
                              Text(v['time'] as String,
                                  style: const TextStyle(
                                      fontSize: 12, color: kTextLight)),
                            ]),
                          ],
                        ),
                      ),
                      kBadge(v['status'] as String,
                          sc.withOpacity(0.12), sc),
                    ]),
                    const SizedBox(height: 10),
                    Row(children: [
                      kBadge(v['purpose'] as String,
                          kPrimary.withOpacity(0.08),
                          kPrimary),
                      const SizedBox(width: 8),
                      const Icon(Icons.phone_rounded,
                          size: 13, color: kTextLight),
                      const SizedBox(width: 4),
                      Text(v['phone'] as String,
                          style: const TextStyle(
                              fontSize: 12, color: kTextLight)),
                    ]),
                    if (isPending) ...[
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.close_rounded, size: 16),
                            label: const Text('Reject'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kRed.withOpacity(0.10),
                              foregroundColor: kRed,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.check_rounded, size: 16),
                            label: const Text('Approve'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kGreen,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                          ),
                        ),
                      ]),
                    ],
                    if (isBlacklisted) ...[
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: kRed.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: kRed.withOpacity(0.20)),
                        ),
                        child: const Row(children: [
                          Icon(Icons.warning_amber_rounded,
                              color: kRed, size: 16),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'This visitor has been blacklisted. Deny entry.',
                              style: TextStyle(
                                  color: kRed,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ]),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      }),
    ),
  );
}