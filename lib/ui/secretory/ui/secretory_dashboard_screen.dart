import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../form/form_final.dart';

class SecretaryDashboardScreen extends StatelessWidget {
  const SecretaryDashboardScreen({Key? key}) : super(key: key);

  // ── Dummy data ───────────────────────────────────────────────────
  static const _summaryItems = [
    {'label': 'Total Complaints', 'value': '42',  'icon': Icons.report_problem_rounded,    'color': kRed},
    {'label': 'Pending',          'value': '11',  'icon': Icons.pending_actions_rounded,    'color': kOrange},
    {'label': 'Visitors Today',   'value': '28',  'icon': Icons.people_alt_rounded,         'color': kBlue},
    {'label': 'Active Notices',   'value': '6',   'icon': Icons.campaign_rounded,           'color': kPurple},
    {'label': 'Staff On Duty',    'value': '14',  'icon': Icons.badge_rounded,              'color': kGreen},
    {'label': 'Documents',        'value': '93',  'icon': Icons.folder_rounded,             'color': kTeal},
  ];

  static const _quickActions = [
    {'label': 'Create Notice',      'icon': Icons.add_alert_rounded,       'color': kBlue},
    {'label': 'Assign Complaint',   'icon': Icons.assignment_ind_rounded,  'color': kOrange},
    {'label': 'View Visitors',      'icon': Icons.visibility_rounded,      'color': kGreen},
    {'label': 'Upload Doc',         'icon': Icons.upload_file_rounded,     'color': kPurple},
  ];

  static const _activities = [
    {'icon': Icons.report_rounded,         'color': kRed,    'title': 'New complaint from A-204',          'time': '10 min ago'},
    {'icon': Icons.campaign_rounded,       'color': kBlue,   'title': 'Notice: Water shutdown on 20th',   'time': '1 hr ago'},
    {'icon': Icons.person_add_rounded,     'color': kGreen,  'title': 'Visitor approved for B-101',       'time': '2 hrs ago'},
    {'icon': Icons.upload_file_rounded,    'color': kPurple, 'title': 'Annual Report 2024 uploaded',      'time': '3 hrs ago'},
    {'icon': Icons.check_circle_rounded,   'color': kTeal,   'title': 'Complaint C-034 resolved',         'time': 'Yesterday'},
    {'icon': Icons.badge_rounded,          'color': kOrange, 'title': 'Security shift updated',           'time': 'Yesterday'},
  ];

  // ── Bar chart dummy data (Visitors per day Mon-Sun) ───────────────
  static const _barData = [12.0, 20.0, 15.0, 28.0, 22.0, 31.0, 18.0];
  static const _barDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  // ── Pie chart dummy (complaints by status) ─────────────────────
  static const _pieData = [
    {'label': 'Resolved',    'value': 0.50, 'color': kGreen},
    {'label': 'In Progress', 'value': 0.23, 'color': kBlue},
    {'label': 'Pending',     'value': 0.18, 'color': kOrange},
    {'label': 'Closed',      'value': 0.09, 'color': kTextLight},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: CustomScrollView(
        slivers: [
          // ── Header ──────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            elevation: 0,
            backgroundColor: kPrimary,
            iconTheme: const IconThemeData(color: Colors.white),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined,
                    color: Colors.white),
                onPressed: () {},
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: kBlue,
                  child: const Text('PS',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13)),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [kBlue, Color(0xFF3D566E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 72, 20, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('Good Morning,',
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.70),
                              fontSize: 13)),
                      const SizedBox(height: 2),
                      const Text('Avi Sharma  👋',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Text('Society Secretary  •  Green Valley Apts',
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.55),
                              fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Summary grid ──────────────────────────────
                  kSection('Overview'),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _summaryItems.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.0),
                    itemBuilder: (_, i) {
                      final item = _summaryItems[i];
                      final c = item['color'] as Color;
                      return Container(
                        decoration: kCardDec(),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: c.withOpacity(0.12),
                                  shape: BoxShape.circle),
                              child: Icon(item['icon'] as IconData,
                                  color: c, size: 22),
                            ),
                            const SizedBox(height: 6),
                            Text(item['value'] as String,
                                style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: c)),
                            const SizedBox(height: 2),
                            Text(item['label'] as String,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: kTextLight,
                                    height: 1.2)),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  // ── Pie chart ─────────────────────────────────
                  kSection('Complaint Status'),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: kCardDec(),
                    child: Row(children: [
                      // Custom painter pie
                      CustomPaint(
                          size: const Size(110, 110),
                          painter: _PiePainter(_pieData
                              .map((e) => _PieSlice(
                            e['value'] as double,
                            e['color'] as Color,
                          ))
                              .toList())),
                      const SizedBox(width: 20),
                      // Legend
                      Expanded(
                        child: Column(
                          children: _pieData
                              .map((e) => Padding(
                            padding:
                            const EdgeInsets.only(bottom: 10),
                            child: Row(children: [
                              Container(
                                  width: 10,
                                  height: 10,
                                  decoration: BoxDecoration(
                                      color: e['color'] as Color,
                                      shape: BoxShape.circle)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(e['label'] as String,
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: kTextDark)),
                              ),
                              Text(
                                '${((e['value'] as double) * 100).round()}%',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: e['color'] as Color),
                              ),
                            ]),
                          ))
                              .toList(),
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 20),

                  // ── Bar chart ─────────────────────────────────
                  kSection('Visitor Trend — This Week'),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: kCardDec(),
                    child: Column(children: [
                      SizedBox(
                        height: 130,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: List.generate(_barData.length, (i) {
                            final max = _barData.reduce(
                                    (a, b) => a > b ? a : b);
                            final h = (_barData[i] / max) * 100;
                            final isToday = i == 3;
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 3),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      _barData[i].toInt().toString(),
                                      style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                          color: isToday
                                              ? kBlue
                                              : kTextLight),
                                    ),
                                    const SizedBox(height: 3),
                                    AnimatedContainer(
                                      duration:
                                      const Duration(milliseconds: 600),
                                      height: h,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: isToday
                                              ? [kBlue, kTeal]
                                              : [
                                            kBlue.withOpacity(0.30),
                                            kBlue.withOpacity(0.12)
                                          ],
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                        ),
                                        borderRadius:
                                        BorderRadius.circular(6),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: _barDays.map((d) => Expanded(
                          child: Text(d,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 10, color: kTextLight)),
                        )).toList(),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 20),

                  // ── Quick Actions ─────────────────────────────
                  kSection('Quick Actions'),
                  SizedBox(
                    height: 90,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _quickActions.length,
                      separatorBuilder: (_, __) =>
                      const SizedBox(width: 12),
                      itemBuilder: (_, i) {
                        final a = _quickActions[i];
                        final c = a['color'] as Color;
                        return GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 100,
                            decoration: kCardDec(),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                      color: c.withOpacity(0.12),
                                      borderRadius:
                                      BorderRadius.circular(10)),
                                  child: Icon(a['icon'] as IconData,
                                      color: c, size: 22),
                                ),
                                const SizedBox(height: 6),
                                Text(a['label'] as String,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: kTextDark)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Recent Activity ───────────────────────────
                  kSection('Recent Activity',
                      action: TextButton(
                          onPressed: () {},
                          child: const Text('See All',
                              style: TextStyle(color: kBlue, fontSize: 12)))),
                  Container(
                    decoration: kCardDec(),
                    child: Column(
                      children: List.generate(_activities.length, (i) {
                        final a = _activities[i];
                        final c = a['color'] as Color;
                        return Column(children: [
                          ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 4),
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                  color: c.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Icon(a['icon'] as IconData,
                                  color: c, size: 20),
                            ),
                            title: Text(a['title'] as String,
                                style: const TextStyle(
                                    fontSize: 13, color: kTextDark,
                                    fontWeight: FontWeight.w500)),
                            trailing: Text(a['time'] as String,
                                style: const TextStyle(
                                    fontSize: 11, color: kTextLight)),
                          ),
                          if (i < _activities.length - 1)
                            Divider(
                                height: 1,
                                indent: 60,
                                color: kBorder.withOpacity(0.5)),
                        ]);
                      }),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Simple Pie painter ────────────────────────────────────────────
class _PieSlice {
  final double value;
  final Color color;
  _PieSlice(this.value, this.color);
}

class _PiePainter extends CustomPainter {
  final List<_PieSlice> slices;
  _PiePainter(this.slices);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;
    double start = -math.pi / 2;
    for (final s in slices) {
      final sweep = s.value * 2 * math.pi;
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        start, sweep, true,
        Paint()..color = s.color,
      );
      start += sweep;
    }
    // Donut hole
    canvas.drawCircle(
        c, r * 0.55, Paint()..color = Colors.white);
    // Centre label
    final tp = TextPainter(
      text: const TextSpan(
          text: '42', style: TextStyle(fontSize: 16,
          fontWeight: FontWeight.bold, color: kTextDark)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas,
        Offset(c.dx - tp.width / 2, c.dy - tp.height / 2));
  }

  @override
  bool shouldRepaint(_) => false;
}
