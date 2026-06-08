import 'package:flutter/material.dart';

import '../../form/form_final.dart';

class MemberListScreen extends StatefulWidget {
  const MemberListScreen({Key? key}) : super(key: key);

  @override
  State<MemberListScreen> createState() => _MemberListScreenState();
}

class _MemberListScreenState extends State<MemberListScreen> {
  String _filter = 'All';

  static const _members = [
    {
      'name': 'Rahul Sharma',
      'flat': 'A-101',
      'phone': '9876543210',
      'role': 'Owner',
      'status': 'Active',
    },
    {
      'name': 'Sunita Patel',
      'flat': 'A-204',
      'phone': '9812345678',
      'role': 'Tenant',
      'status': 'Active',
    },
    {
      'name': 'Amit Verma',
      'flat': 'B-101',
      'phone': '9988776655',
      'role': 'Owner',
      'status': 'Active',
    },
    {
      'name': 'Kavita Joshi',
      'flat': 'B-303',
      'phone': '9867453210',
      'role': 'Tenant',
      'status': 'Inactive',
    },
    {
      'name': 'Manoj Gupta',
      'flat': 'C-202',
      'phone': '9765432100',
      'role': 'Owner',
      'status': 'Active',
    },
    {
      'name': 'Ritu Singh',
      'flat': 'C-405',
      'phone': '9754321000',
      'role': 'Tenant',
      'status': 'Active',
    },
    {
      'name': 'Suresh Kumar',
      'flat': 'D-101',
      'phone': '9843210000',
      'role': 'Owner',
      'status': 'Active',
    },
    {
      'name': 'Deepa Nair',
      'flat': 'D-302',
      'phone': '9832100000',
      'role': 'Committee',
      'status': 'Active',
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    if (_filter == 'All') return _members;
    return _members.where((m) => m['role'] == _filter).toList();
  }

  Color _roleColor(String r) {
    switch (r) {
      case 'Owner':
        return kBlue;
      case 'Tenant':
        return kOrange;
      case 'Committee':
        return kPurple;
      default:
        return kGreen;
    }
  }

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
      title: const Text(
        'Members',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      elevation: 0,
    ),
    body: Column(
      children: [
        // ── Search + Filter bar ────────────────────────────────
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [kBlue, Color(0xFF3D566E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            children: [
              // Search
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Search member name, flat...',
                    hintStyle: TextStyle(color: kTextLight, fontSize: 13),
                    prefixIcon: Icon(Icons.search_rounded, color: kTextLight),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ['All', 'Owner', 'Tenant', 'Committee'].map((f) {
                    final sel = _filter == f;
                    return GestureDetector(
                      onTap: () => setState(() => _filter = f),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: sel ? kBlue : Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: sel ? kBlue : Colors.white.withOpacity(0.30),
                          ),
                        ),
                        child: Text(
                          f,
                          style: TextStyle(
                            color: sel ? Colors.white : Colors.white70,
                            fontWeight: sel
                                ? FontWeight.bold
                                : FontWeight.normal,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),

        // ── Member list ────────────────────────────────────────
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _filtered.length,
            itemBuilder: (_, i) {
              final m = _filtered[i];
              final rc = _roleColor(m['role'] as String);
              final isActive = m['status'] == 'Active';
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: kCardDec(),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(14),
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundColor: rc.withOpacity(0.15),
                    child: Text(
                      (m['name'] as String)
                          .split(' ')
                          .map((w) => w[0])
                          .take(2)
                          .join(),
                      style: TextStyle(
                        color: rc,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  title: Row(
                    children: [
                      Text(
                        m['name'] as String,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: kTextDark,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (!isActive)
                        kBadge('Inactive', kRed.withOpacity(0.10), kRed),
                    ],
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.home_rounded,
                              size: 12,
                              color: kTextLight,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Flat ${m['flat']}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: kTextLight,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Icon(
                              Icons.phone_rounded,
                              size: 12,
                              color: kTextLight,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              m['phone'] as String,
                              style: const TextStyle(
                                fontSize: 12,
                                color: kTextLight,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        kBadge(m['role'] as String, rc.withOpacity(0.10), rc),
                      ],
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: kBlue,
                    ),
                    onPressed: () {},
                    tooltip: 'View Profile',
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
