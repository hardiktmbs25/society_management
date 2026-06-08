import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:society_management/ui/auth/verify_otp_screen.dart';

import '../form/form_final.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({Key? key}) : super(key: key);
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey  = GlobalKey<FormState>();
  final _name     = TextEditingController();
  final _email    = TextEditingController();
  final _phone    = TextEditingController();
  final _flat     = TextEditingController();
  final _society  = TextEditingController();
  final _password = TextEditingController();
  final _confirm  = TextEditingController();

  bool _obscure1  = true;
  bool _obscure2  = true;
  bool _agree     = false;

  static const _grad = [Color(0xFF3498DB), Color(0xFF1A5276)];

  @override
  void dispose() {
    for (final c in [_name, _email, _phone, _flat,
      _society, _password, _confirm]) c.dispose();
    super.dispose();
  }

  void _register() {
    if (!_agree) {
      ok(context, 'Please accept the Terms & Conditions', const Color(0xFFE74C3C));
      return;
    }
    if (_formKey.currentState!.validate()) {
      ok(context, 'Account created! Please verify your email.', const Color(0xFF27AE60));
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const VerifyOtpScreen()));
    }
  }

  Widget _passField(TextEditingController c, String label, bool obs,
      VoidCallback toggle, String? Function(String?) val) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextFormField(
          controller: c,
          obscureText: obs,
          validator: val,
          decoration: dec(label, 'Enter password', Icons.lock_rounded,
              const Color(0xFF3498DB),
              req: true,
              suffix: IconButton(
                icon: Icon(
                  obs ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                  color: Colors.grey[400], size: 20,
                ),
                onPressed: toggle,
              )),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xffffffff),
    body: SingleChildScrollView(
      child: Column(children: [
        authHeader(
          icon: Icons.person_add_alt_1_rounded,
          title: 'Create Account',
          subtitle: 'Join your society management app',
          gradient: _grad,
        ),
        bodyCard([
          Form(
            key: _formKey,
            child: Column(children: [
              // ── Personal ──────────────────────────────────
              Align(alignment: Alignment.centerLeft,
                  child: Text('Personal Information',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold,
                          color: Colors.grey[700]))),
              const SizedBox(height: 12),
              tf(_name, label: 'Full Name', hint: 'e.g. Ramesh Sharma',
                  icon: Icons.person_rounded, accent: const Color(0xFF3498DB), req: true),

                tf(_email, label: 'Email Address', hint: 'you@email.com',
                    icon: Icons.email_rounded, accent: const Color(0xFF3498DB),
                    req: true, kb: TextInputType.emailAddress,
                    validator: (v) => (v == null || !v.contains('@'))
                        ? 'Enter valid email' : null),

              const SizedBox(height: 6),

              // ── Password ───────────────────────────────────
              Align(alignment: Alignment.centerLeft,
                  child: Text('Set Password',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold,
                          color: Colors.grey[700]))),
              const SizedBox(height: 12),
              _passField(_password, 'Password *', _obscure1,
                      () => setState(() => _obscure1 = !_obscure1),
                      (v) => (v == null || v.length < 6) ? 'Min 6 characters' : null),
              _passField(_confirm, 'Confirm Password *', _obscure2,
                      () => setState(() => _obscure2 = !_obscure2),
                      (v) => v != _password.text ? 'Passwords do not match' : null),

              // ── Terms ──────────────────────────────────────
              Row(children: [
                Checkbox(
                  value: _agree,
                  activeColor: const Color(0xFF3498DB),
                  onChanged: (v) => setState(() => _agree = v ?? false),
                ),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      children: [
                        const TextSpan(text: 'I agree to the '),
                        TextSpan(text: 'Terms & Conditions',
                            style: const TextStyle(
                                color: Color(0xFF3498DB),
                                fontWeight: FontWeight.bold)),
                        const TextSpan(text: ' and '),
                        TextSpan(text: 'Privacy Policy',
                            style: const TextStyle(
                                color: Color(0xFF3498DB),
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ]),
              const SizedBox(height: 20),

              gradBtn('Create Account', _register, _grad,
                  icon: Icons.how_to_reg_rounded),

              orDivider(),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('Already have an account?  ',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                link('Sign In', () => Navigator.pop(context)),
              ]),
              const SizedBox(height: 12),
            ]),
          ),
        ]),
      ]),
    ),
  );
}
