import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:society_management/ui/auth/verify_otp_screen.dart';

import '../form/form_final.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email   = TextEditingController();

  static const _grad = [Color(0xFF3498DB), Color(0xFF1A5276)];

  @override
  void dispose() { _email.dispose(); super.dispose(); }

  void _send() {
    if (_formKey.currentState!.validate()) {
      ok(context, 'OTP sent to your ${_email.text}!',
          const Color(0xFF3498DB));
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => const VerifyOtpScreen()));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xffffffff),
    body: SingleChildScrollView(
      child: Column(children: [
        authHeader(
          icon: Icons.lock_reset_rounded,
          title: 'Forgot Password?',
          subtitle: "No worries — we'll send you a reset OTP",
          gradient: _grad,
        ),
        bodyCard([
          Form(
            key: _formKey,
            child: Column(children: [
              // ── Input ──────────────────────────────────────
              tf(_email,
                  label:'Email Address',
                  hint: 'Enter registered email',
                  icon: Icons.email_rounded,
                  accent: const Color(0xFF3498DB),
                  req: true,
                  kb: TextInputType.emailAddress,
                  fmt: null),

              // ── Info chip ──────────────────────────────────
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFF3498DB).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: const Color(0xFF3498DB).withOpacity(0.25)),
                ),
                child: Row(children: [
                  const Icon(Icons.info_outline_rounded,
                      color: Color(0xFF3498DB), size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'A 6-digit OTP will be sent to your registered ${_email.text}. '
                          'It will be valid for 10 minutes.',
                      style: TextStyle(
                          color: Colors.grey[700], fontSize: 12),
                    ),
                  ),
                ]),
              ),

              gradBtn('Send OTP', _send, _grad,
                  icon: Icons.send_rounded),
              const SizedBox(height: 20),

              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.arrow_back_rounded,
                          size: 16, color: Colors.grey[500]),
                      const SizedBox(width: 6),
                      Text('Back to Login',
                          style: TextStyle(
                              color: Colors.grey[500], fontSize: 14)),
                    ]),
              ),
              const SizedBox(height: 12),
            ]),
          ),
        ]),
      ]),
    ),
  );
}
