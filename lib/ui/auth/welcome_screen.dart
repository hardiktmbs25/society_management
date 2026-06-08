import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../payment/subscription_screen.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  final PageController _page = PageController();
  int _current = 0;

  late AnimationController _floatCtrl;
  late Animation<double>   _floatAnim;

  // ── Light palette ────────────────────────────────────────────────
  static const _bg     = Color(0xFFF4F8FF);  // very light blue-white
  static const _white  = Colors.white;
  static const _text   = Color(0xFF1A2D45);
  static const _sub    = Color(0xFF6B7E96);

  final List<Map<String, dynamic>> _slides = [
    {
      'icon':     Icons.apartment_rounded,
      'icon2':    Icons.people_rounded,
      'grad':     [Color(0xFF3498DB), Color(0xFF1ABC9C)],
      'bgTint':   Color(0xFFE8F6FF),
      'chipBg':   Color(0xFFD6EFFE),
      'chipFg':   Color(0xFF1A7AC8),
      'title':    'Smart Society\nManagement',
      'subtitle': 'Everything your society needs — residents, staff, parking, finances — in one powerful app.',
      'tag':      'ALL-IN-ONE PLATFORM',
    },
    {
      'icon':     Icons.payments_rounded,
      'icon2':    Icons.bar_chart_rounded,
      'grad':     [Color(0xFF27AE60), Color(0xFF1ABC9C)],
      'bgTint':   Color(0xFFE6FAF3),
      'chipBg':   Color(0xFFCDF5E2),
      'chipFg':   Color(0xFF1A8A50),
      'title':    'Effortless\nFinancials',
      'subtitle': 'Collect fees, track expenses, generate reports, and send automated payment reminders.',
      'tag':      'ZERO PAPERWORK',
    },
    {
      'icon':     Icons.security_rounded,
      'icon2':    Icons.notifications_active_rounded,
      'grad':     [Color(0xFF9B59B6), Color(0xFF3498DB)],
      'bgTint':   Color(0xFFF0E9FF),
      'chipBg':   Color(0xFFE2D4F7),
      'chipFg':   Color(0xFF6A3AAA),
      'title':    'Secure &\nConnected',
      'subtitle': 'Real-time visitor tracking, emergency alerts, and instant notices keep your community safe.',
      'tag':      'REAL-TIME ALERTS',
    },
  ];

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 3))
      ..repeat(reverse: true);
    _floatAnim = Tween<double>(begin: -10, end: 10).animate(
        CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut));
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));
  }

  @override
  void dispose() {
    _page.dispose();
    _floatCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_current < 2) {
      _page.nextPage(
          duration: const Duration(milliseconds: 480),
          curve: Curves.easeInOutCubic);
    } else {
      _goLogin();
    }
  }

  void _goLogin() => Navigator.pushReplacement(
      context, MaterialPageRoute(builder: (_) => const LoginScreen()));

  void _goSubscription() => Navigator.push(
      context, MaterialPageRoute(builder: (_) => const SubscriptionScreen()));

  @override
  Widget build(BuildContext context) {
    final slide  = _slides[_current];
    final grad   = slide['grad'] as List<Color>;
    final bgTint = slide['bgTint'] as Color;

    return Scaffold(
      backgroundColor: bgTint,
      body: Stack(children: [

        // ── Soft background blobs ────────────────────────────────
        Positioned(top: -60, right: -60,
            child: Container(width: 220, height: 220,
                decoration: BoxDecoration(shape: BoxShape.circle,
                    color: grad.first.withOpacity(0.10)))),
        Positioned(top: 120, left: -80,
            child: Container(width: 160, height: 160,
                decoration: BoxDecoration(shape: BoxShape.circle,
                    color: grad.last.withOpacity(0.08)))),

        // ── Page view ────────────────────────────────────────────
        PageView.builder(
          controller: _page,
          onPageChanged: (i) => setState(() => _current = i),
          itemCount: 3,
          itemBuilder: (_, i) => _buildSlide(_slides[i]),
        ),

        // ── Skip ─────────────────────────────────────────────────
        Positioned(top: 52, right: 20,
          child: GestureDetector(
            onTap: _goLogin,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10, offset: const Offset(0, 3))],
              ),
              child: Text('Skip',
                  style: TextStyle(color: _sub, fontSize: 13,
                      fontWeight: FontWeight.w600)),
            ),
          ),
        ),

        // ── Bottom controls ──────────────────────────────────────
        Positioned(bottom: 0, left: 0, right: 0,
          child: Container(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 44),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(30)),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.06),
                    blurRadius: 20, offset: const Offset(0, -6)),
              ],
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [

              // Dots
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  final active = i == _current;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 28 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? grad.first : Colors.grey[300],
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 22),

              // Next / Get Started
              GestureDetector(
                onTap: _next,
                child: Container(
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: grad),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(
                        color: grad.first.withOpacity(0.35),
                        blurRadius: 16, offset: const Offset(0, 6))],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _current == 2 ? 'Get Started' : 'Next',
                        style: const TextStyle(color: Colors.white,
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded,
                          color: Colors.white, size: 20),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Society Manager link
              GestureDetector(
                onTap: _goSubscription,
                child: Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Society Manager? ',
                        style: TextStyle(color: _sub, fontSize: 13)),
                    Text('View Subscription Plans',
                        style: TextStyle(color: grad.first,
                            fontWeight: FontWeight.bold, fontSize: 13)),
                    Icon(Icons.arrow_forward_ios_rounded,
                        size: 11, color: grad.first),
                  ],
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _buildSlide(Map<String, dynamic> s) {
    final grad    = s['grad'] as List<Color>;
    final chipBg  = s['chipBg'] as Color;
    final chipFg  = s['chipFg'] as Color;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(children: [
        const SizedBox(height: 90),

        // ── Floating icon ──────────────────────────────────────
        AnimatedBuilder(
          animation: _floatAnim,
          builder: (_, __) => Transform.translate(
            offset: Offset(0, _floatAnim.value),
            child: SizedBox(
              height: 200,
              child: Stack(alignment: Alignment.center, children: [
                // Outer glow ring
                Container(width: 190, height: 190,
                    decoration: BoxDecoration(shape: BoxShape.circle,
                        color: grad.first.withOpacity(0.10))),
                // Middle ring
                Container(width: 155, height: 155,
                    decoration: BoxDecoration(shape: BoxShape.circle,
                        color: grad.first.withOpacity(0.14))),
                // Main circle
                Container(
                  width: 118, height: 118,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                        colors: grad,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight),
                    boxShadow: [BoxShadow(
                        color: grad.first.withOpacity(0.40),
                        blurRadius: 30, offset: const Offset(0, 10))],
                  ),
                  child: Icon(s['icon'] as IconData,
                      color: Colors.white, size: 52),
                ),
                // Mini floating badge
                Positioned(right: 18, top: 22,
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(
                          color: grad.first.withOpacity(0.20),
                          blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: Icon(s['icon2'] as IconData,
                        color: grad.first, size: 20),
                  ),
                ),
              ]),
            ),
          ),
        ),
        const SizedBox(height: 28),

        // ── Tag chip ───────────────────────────────────────────
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: chipBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(s['tag'] as String,
              style: TextStyle(color: chipFg, fontSize: 10,
                  fontWeight: FontWeight.bold, letterSpacing: 1.4)),
        ),
        const SizedBox(height: 18),

        // ── Title ──────────────────────────────────────────────
        Text(s['title'] as String,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _text, fontSize: 32,
                fontWeight: FontWeight.bold, height: 1.2,
                letterSpacing: -0.5)),
        const SizedBox(height: 14),

        // ── Subtitle ───────────────────────────────────────────
        Text(s['subtitle'] as String,
            textAlign: TextAlign.center,
            style: TextStyle(color: _sub, fontSize: 15, height: 1.55)),

        const SizedBox(height: 180), // space for bottom panel
      ]),
    );
  }
}