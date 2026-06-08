import 'package:flutter/material.dart';
import '../auth/registration_screen.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({Key? key}) : super(key: key);
  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  bool _annual   = true;
  int  _selected = 1; // Pro selected by default

  // ── Light palette ────────────────────────────────────────────────
  static const _bg    = Color(0xFFF4F8FF);
  static const _white = Colors.white;
  static const _text  = Color(0xFF1A2D45);
  static const _sub   = Color(0xFF6B7E96);
  static const _card  = Colors.white;

  final List<Map<String, dynamic>> _plans = [
    {
      'name':    'Basic',
      'tagline': 'Perfect for small societies',
      'monthly': 999,
      'annual':  799,
      'color':   Color(0xFF3498DB),
      'lightBg': Color(0xFFEAF4FF),
      'icon':    Icons.home_rounded,
      'flats':   'Up to 50 Flats',
      'features': [
        'Resident Management',
        'Payment Collection',
        'Notice Board',
        'Visitor Tracking',
        'Basic Reports',
        'Email Support',
      ],
      'locked': [
        'AI Insights',
        'Advanced Analytics',
        'Multi-tower Support',
      ],
    },
    {
      'name':    'Pro',
      'tagline': 'Most popular choice',
      'monthly': 2499,
      'annual':  1999,
      'color':   Color(0xFF27AE60),
      'lightBg': Color(0xFFE6FAF3),
      'icon':    Icons.star_rounded,
      'flats':   'Up to 200 Flats',
      'features': [
        'Everything in Basic',
        'Staff Management',
        'Parking Management',
        'Expense Tracking',
        'Vendor Management',
        'Events & Booking',
        'Document Storage',
        'AI Expense Insights',
        'Priority Support',
        'Multi-tower Support',
      ],
      'locked': [],
    },
    {
      'name':    'Enterprise',
      'tagline': 'For large societies',
      'monthly': 5999,
      'annual':  4799,
      'color':   Color(0xFF9B59B6),
      'lightBg': Color(0xFFF3EBFF),
      'icon':    Icons.business_rounded,
      'flats':   'Unlimited Flats',
      'features': [
        'Everything in Pro',
        'Custom Branding',
        'Dedicated Manager',
        'API Access',
        'Advanced Analytics',
        'Custom Reports',
        'Bulk SMS & Email',
        'SLA Support 24/7',
        'Data Export',
        'On-site Training',
      ],
      'locked': [],
    },
  ];

  void _subscribe(int i) {
    final plan  = _plans[i];
    final price = _annual ? plan['annual'] as int : plan['monthly'] as int;
    final c     = plan['color'] as Color;

    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: c.withOpacity(0.10),
                  shape: BoxShape.circle),
              child: Icon(plan['icon'] as IconData, color: c, size: 32),
            ),
            const SizedBox(height: 16),
            Text('${plan['name']} Plan',
                style: const TextStyle(color: _text, fontSize: 20,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('₹$price/month • ${_annual ? 'Billed annually' : 'Billed monthly'}',
                style: TextStyle(color: _sub, fontSize: 14)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: c.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.withOpacity(0.20)),
              ),
              child: Row(children: [
                Icon(Icons.verified_rounded, color: c, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('14-day free trial included. Cancel anytime.',
                      style: TextStyle(color: c, fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ),
              ]),
            ),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey[300]!),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text('Cancel',
                      style: TextStyle(color: _sub)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(context, MaterialPageRoute(
                        builder: (_) => const RegistrationScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: c,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: const Text('Start Free Trial',
                      style: TextStyle(color: Colors.white,
                          fontWeight: FontWeight.bold)),
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        slivers: [

          // ── App Bar ──────────────────────────────────────────────
          SliverAppBar(
            backgroundColor: _bg,
            elevation: 0,
            expandedHeight: 200,
            pinned: true,
            iconTheme: const IconThemeData(color: _text),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(children: [
                Positioned(top: -40, right: -40,
                    child: Container(width: 200, height: 200,
                        decoration: BoxDecoration(shape: BoxShape.circle,
                            color: const Color(0xFF3498DB).withOpacity(0.07)))),
                Positioned(bottom: 0, left: 40,
                    child: Container(width: 120, height: 120,
                        decoration: BoxDecoration(shape: BoxShape.circle,
                            color: const Color(0xFF27AE60).withOpacity(0.06)))),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 80, 24, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Free trial badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF27AE60).withOpacity(0.10),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: const Color(0xFF27AE60).withOpacity(0.25)),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.workspace_premium_rounded,
                              color: Color(0xFF27AE60), size: 14),
                          const SizedBox(width: 6),
                          const Text('14-DAY FREE TRIAL ON ALL PLANS',
                              style: TextStyle(color: Color(0xFF27AE60),
                                  fontSize: 10, fontWeight: FontWeight.bold,
                                  letterSpacing: 0.8)),
                        ]),
                      ),
                      const SizedBox(height: 10),
                      const Text('Choose Your Plan',
                          style: TextStyle(color: _text, fontSize: 28,
                              fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                      const SizedBox(height: 4),
                      Text('Powerful society management — starting at ₹799/month',
                          style: TextStyle(color: _sub, fontSize: 13)),
                    ],
                  ),
                ),
              ]),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              child: Column(children: [

                // ── Billing toggle ───────────────────────────────
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06),
                        blurRadius: 10, offset: const Offset(0, 2))],
                  ),
                  child: Row(
                    children: ['Monthly', 'Annual'].map((t) {
                      final sel = (t == 'Annual') == _annual;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => _annual = t == 'Annual'),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              gradient: sel
                                  ? const LinearGradient(colors: [
                                Color(0xFF3498DB), Color(0xFF1ABC9C)])
                                  : null,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: sel
                                  ? [BoxShadow(
                                  color: const Color(0xFF3498DB)
                                      .withOpacity(0.25),
                                  blurRadius: 8)]
                                  : [],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(t,
                                    style: TextStyle(
                                        color: sel ? Colors.white : _sub,
                                        fontWeight: sel
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                        fontSize: 14)),
                                if (t == 'Annual') ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 7, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: sel
                                          ? Colors.white.withOpacity(0.22)
                                          : const Color(0xFF27AE60)
                                          .withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text('Save 20%',
                                        style: TextStyle(
                                            color: sel
                                                ? Colors.white
                                                : const Color(0xFF27AE60),
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold)),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 24),

                // ── Plan cards ───────────────────────────────────
                ...List.generate(_plans.length, (i) => _planCard(i)),

                // ── Trust badges ─────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: Column(children: [
                    Row(children: [
                      const Icon(Icons.verified_user_rounded,
                          color: Color(0xFF27AE60), size: 18),
                      const SizedBox(width: 10),
                      const Text('All plans include',
                          style: TextStyle(color: _text,
                              fontWeight: FontWeight.bold, fontSize: 14)),
                    ]),
                    const SizedBox(height: 14),
                    Wrap(spacing: 8, runSpacing: 8,
                      children: [
                        'SSL Secure', 'Daily Backup', 'GDPR Compliant',
                        'Mobile App', '99.9% Uptime', 'Free Updates',
                      ].map((tag) => Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F8F2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: const Color(0xFF27AE60).withOpacity(0.25)),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          const Icon(Icons.check_rounded,
                              color: Color(0xFF27AE60), size: 12),
                          const SizedBox(width: 5),
                          Text(tag, style: const TextStyle(
                              color: Color(0xFF1A7A4A),
                              fontSize: 12, fontWeight: FontWeight.w600)),
                        ]),
                      )).toList(),
                    ),
                  ]),
                ),
                const SizedBox(height: 20),

                // ── FAQ ──────────────────────────────────────────
                ...[
                  ('Can I upgrade anytime?',
                  'Yes! Upgrade or downgrade your plan at any time. Changes take effect immediately.'),
                  ('What happens after free trial?',
                  'After 14 days you will be charged as per the selected plan. Cancel before to avoid charges.'),
                  ('Is my data safe if I cancel?',
                  'Your data is retained for 90 days. You can export everything before cancellation.'),
                ].map((faq) => _faqTile(faq.$1, faq.$2)),

                const SizedBox(height: 20),

                // ── Contact Sales ────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3498DB), Color(0xFF1ABC9C)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(
                        color: const Color(0xFF3498DB).withOpacity(0.30),
                        blurRadius: 16, offset: const Offset(0, 6))],
                  ),
                  child: Row(children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.20),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.headset_mic_rounded,
                          color: Colors.white, size: 26),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Need a custom plan?',
                              style: TextStyle(color: Colors.white,
                                  fontWeight: FontWeight.bold, fontSize: 15)),
                          SizedBox(height: 4),
                          Text('Contact us for 500+ flat societies.',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 12)),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text('Contact',
                            style: TextStyle(
                                color: Color(0xFF3498DB),
                                fontWeight: FontWeight.bold,
                                fontSize: 13)),
                      ),
                    ),
                  ]),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // ── Plan card ────────────────────────────────────────────────────
  Widget _planCard(int i) {
    final p          = _plans[i];
    final isSelected = _selected == i;
    final isPopular  = i == 1;
    final c          = p['color'] as Color;
    final lightBg    = p['lightBg'] as Color;
    final price      = _annual ? p['annual'] as int : p['monthly'] as int;
    final features   = p['features'] as List<dynamic>;
    final locked     = p['locked'] as List<dynamic>;

    return GestureDetector(
      onTap: () => setState(() => _selected = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? c : Colors.grey[200]!,
            width: isSelected ? 2.0 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? c.withOpacity(0.15)
                  : Colors.black.withOpacity(0.05),
              blurRadius: isSelected ? 20 : 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

          // ── Coloured top strip ───────────────────────────────
          Container(
            height: 6,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [c, c.withOpacity(0.60)]),
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(19)),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── Plan header ────────────────────────────────
                Row(children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: lightBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(p['icon'] as IconData, color: c, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Text(p['name'] as String,
                              style: const TextStyle(color: _text,
                                  fontSize: 20, fontWeight: FontWeight.bold)),
                          if (isPopular) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(colors: [
                                  Color(0xFFF39C12), Color(0xFFE67E22)]),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('POPULAR',
                                  style: TextStyle(color: Colors.white,
                                      fontSize: 9, fontWeight: FontWeight.bold,
                                      letterSpacing: 0.8)),
                            ),
                          ],
                        ]),
                        Text(p['tagline'] as String,
                            style: TextStyle(color: _sub, fontSize: 12)),
                      ],
                    ),
                  ),
                  // Selection indicator
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 22, height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected ? c : Colors.transparent,
                      border: Border.all(
                          color: isSelected ? c : Colors.grey[300]!,
                          width: 2),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check_rounded,
                        color: Colors.white, size: 13)
                        : null,
                  ),
                ]),
                const SizedBox(height: 18),

                // ── Price ──────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: lightBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('₹', style: TextStyle(color: c, fontSize: 15,
                          fontWeight: FontWeight.bold)),
                      Text('$price', style: TextStyle(color: c, fontSize: 30,
                          fontWeight: FontWeight.bold, height: 1.0,
                          letterSpacing: -1)),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5, left: 4),
                        child: Text('/month',
                            style: TextStyle(color: _sub, fontSize: 12)),
                      ),
                      const Spacer(),
                      Column(crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: c.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(children: [
                              Icon(Icons.home_rounded, color: c, size: 12),
                              const SizedBox(width: 4),
                              Text(p['flats'] as String,
                                  style: TextStyle(color: c, fontSize: 11,
                                      fontWeight: FontWeight.bold)),
                            ]),
                          ),
                          if (_annual) ...[
                            const SizedBox(height: 4),
                            Text(
                              'Save ₹${((p['monthly'] as int) * 12)}/yr',
                              style: const TextStyle(
                                  color: Color(0xFF27AE60),
                                  fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── Features ────────────────────────────────────
                ...features.map((f) => _featureRow(f, c, true)),
                if (locked.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Expanded(child: Divider(color: Colors.grey[200])),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text('Not included',
                            style: TextStyle(color: Colors.grey[400],
                                fontSize: 11)),
                      ),
                      Expanded(child: Divider(color: Colors.grey[200])),
                    ]),
                  ),
                  ...locked.map((f) => _featureRow(f, c, false)),
                ],
                const SizedBox(height: 16),

                // ── CTA ─────────────────────────────────────────
                GestureDetector(
                  onTap: () => _subscribe(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: isSelected
                          ? LinearGradient(
                          colors: [c, c.withOpacity(0.80)])
                          : null,
                      color: isSelected ? null : lightBg,
                      borderRadius: BorderRadius.circular(13),
                      boxShadow: isSelected
                          ? [BoxShadow(color: c.withOpacity(0.30),
                          blurRadius: 12, offset: const Offset(0, 5))]
                          : [],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.rocket_launch_rounded,
                            color: isSelected ? Colors.white : c, size: 18),
                        const SizedBox(width: 8),
                        Text('Start Free Trial',
                            style: TextStyle(
                                color: isSelected ? Colors.white : c,
                                fontWeight: FontWeight.bold, fontSize: 15)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _featureRow(String label, Color c, bool included) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Row(children: [
      Container(
        width: 18, height: 18,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: included
              ? c.withOpacity(0.12)
              : Colors.grey[100],
        ),
        child: Icon(
          included ? Icons.check_rounded : Icons.lock_outline_rounded,
          color: included ? c : Colors.grey[350],
          size: 11,
        ),
      ),
      const SizedBox(width: 10),
      Text(label, style: TextStyle(
          color: included ? _text : Colors.grey[400],
          fontSize: 13)),
    ]),
  );

  Widget _faqTile(String q, String a) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04),
          blurRadius: 8, offset: const Offset(0, 2))],
    ),
    child: Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        childrenPadding:
        const EdgeInsets.fromLTRB(16, 0, 16, 16),
        iconColor: const Color(0xFF3498DB),
        collapsedIconColor: Colors.grey[400],
        title: Text(q, style: const TextStyle(color: _text,
            fontSize: 13, fontWeight: FontWeight.w600)),
        children: [
          Text(a, style: TextStyle(color: _sub, fontSize: 13, height: 1.5)),
        ],
      ),
    ),
  );
}