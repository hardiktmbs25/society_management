import 'package:flutter/material.dart';
import 'package:society_management/ui/secretory/ui/secretory_dashboard_screen.dart';
import 'package:society_management/ui/secretory/ui/visitor_management_screen.dart';
import '../../form/form_final.dart';
import 'complaint_management_screen.dart';
import 'document_screen.dart';
import 'member_list_screen.dart';
import 'notice_managemet.dart';

class SecretaryApp extends StatefulWidget {
  const SecretaryApp({Key? key}) : super(key: key);
  @override
  State<SecretaryApp> createState() => _SecretaryAppState();
}

class _SecretaryAppState extends State<SecretaryApp> {
  int _idx = 0;

  static const _screens = [
    SecretaryDashboardScreen(),
    ComplaintManagementScreen(),
    NoticeManagementScreen(),
    VisitorMonitoringScreen(),
    MemberListScreen(),
    DocumentsScreenSecretory(),
  ];

  static const _navItems = [
    BottomNavigationBarItem(
        icon: Icon(Icons.dashboard_rounded),       label: 'Dashboard'),
    BottomNavigationBarItem(
        icon: Icon(Icons.report_rounded),          label: 'Complaints'),
    BottomNavigationBarItem(
        icon: Icon(Icons.campaign_rounded),        label: 'Notices'),
    BottomNavigationBarItem(
        icon: Icon(Icons.people_rounded),          label: 'Visitors'),
    BottomNavigationBarItem(
        icon: Icon(Icons.person_rounded),          label: 'Members'),
    BottomNavigationBarItem(
        icon: Icon(Icons.folder_rounded),          label: 'Docs'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: _idx, children: _screens),
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: _idx,
      onTap: (i) => setState(() => _idx = i),
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: kBlue,
      unselectedItemColor: kTextLight,
      selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold, fontSize: 10),
      unselectedLabelStyle: const TextStyle(fontSize: 10),
      elevation: 12,
      items: _navItems,
    ),
  );
}




