import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:society_management/ui/auth/set_password_screen.dart';

import '../form/form_final.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({Key? key}) : super(key: key);
  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final List<TextEditingController> _ctrls =
  List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _nodes = List.generate(6, (_) => FocusNode());
  int _seconds = 59;
  bool _canResend = false;

  static const _grad = [Color(0xFF3498DB), Color(0xFF1A5276)];
  static const _accent = Color(0xFF3498DB);

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        if (_seconds > 0) {
          _seconds--;
        } else {
          _canResend = true;
        }
      });
      return _seconds > 0;
    });
  }

  @override
  void dispose() {
    for (final c in _ctrls) c.dispose();
    for (final n in _nodes) n.dispose();
    super.dispose();
  }

  String get _otp => _ctrls.map((c) => c.text).join();

  void _verify() {
    if (_otp.length < 6) {
      ok(context, 'Please enter all 6 digits', const Color(0xFFE74C3C));
      return;
    }
    ok(context, 'OTP verified successfully!', const Color(0xFF27AE60));
    Navigator.pushReplacement(context,
        MaterialPageRoute(builder: (_) => const SetPasswordScreen()));
  }

  void _resend() {
    setState(() { _seconds = 59; _canResend = false; });
    _startTimer();
    ok(context, 'New OTP sent!', _accent);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xffffffff),
    body: SingleChildScrollView(
      child: Column(children: [
        authHeader(
          icon: Icons.verified_rounded,
          title: 'Verify OTP',
          subtitle: 'Enter the 6-digit code we sent you',
          gradient: _grad,
        ),
        bodyCard([
          // ── OTP boxes ────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (i) => SizedBox(
                width: 46,
                height: 56,
                child: TextFormField(
                  controller: _ctrls[i],
                  focusNode: _nodes[i],
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(1),
                  ],
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                  onChanged: (v) {
                    if (v.isNotEmpty && i < 5) {
                      _nodes[i + 1].requestFocus();
                    }
                    if (v.isEmpty && i > 0) {
                      _nodes[i - 1].requestFocus();
                    }
                    setState(() {});
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: _ctrls[i].text.isNotEmpty
                        ? _accent.withOpacity(0.10)
                        : const Color(0xFFF8FAFB),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                        const BorderSide(color: Color(0xFFDDE3EC))),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                        const BorderSide(color: Color(0xFFDDE3EC))),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: _accent, width: 2)),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              )),
            ),
          ),
          const SizedBox(height: 24),

          // ── Progress ──────────────────────────────────────
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: _otp.length / 6,
              backgroundColor: Colors.grey[200],
              valueColor: const AlwaysStoppedAnimation(_accent),
              minHeight: 5,
            ),
          ),
          const SizedBox(height: 6),
          Text('${_otp.length}/6 digits entered',
              style: TextStyle(
                  fontSize: 11,
                  color: _otp.length == 6 ? _accent : Colors.grey[400])),
          const SizedBox(height: 24),

          gradBtn('Verify OTP', _verify, _grad,
              icon: Icons.verified_rounded),
          const SizedBox(height: 20),

          // ── Resend ────────────────────────────────────────
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text("Didn't receive the code?  ",
                style: TextStyle(color: Colors.grey[500], fontSize: 13)),
            _canResend
                ? link('Resend OTP', _resend, color: _accent)
                : Text('Resend in 0:${_seconds.toString().padLeft(2, '0')}',
                style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: 16),

          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_back_rounded,
                      size: 16, color: Colors.grey[400]),
                  const SizedBox(width: 6),
                  Text('Change Email / Number',
                      style: TextStyle(color: Colors.grey[400], fontSize: 13)),
                ]),
          ),
          const SizedBox(height: 12),
        ]),
      ]),
    ),
  );
}
