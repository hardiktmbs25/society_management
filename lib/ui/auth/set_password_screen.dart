import 'package:flutter/material.dart';
import '../form/form_final.dart';
import 'login_screen.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({Key? key}) : super(key: key);
  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final _formKey  = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm  = TextEditingController();
  bool _obscure1  = true;
  bool _obscure2  = true;

  static const _grad = [Color(0xFF3498DB), Color(0xFF1A5276)];
  static const _accent = Color(0xFF3498DB);

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  // ── Strength checker ─────────────────────────────────────────────
  int get _strength {
    final p = _password.text;
    int score = 0;
    if (p.length >= 8)                                score++;
    if (p.contains(RegExp(r'[A-Z]')))                 score++;
    if (p.contains(RegExp(r'[0-9]')))                 score++;
    if (p.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) score++;
    return score;
  }

  Color get _strengthColor {
    switch (_strength) {
      case 1:  return const Color(0xFFE74C3C);
      case 2:  return const Color(0xFFF39C12);
      case 3:  return const Color(0xFF3498DB);
      default: return const Color(0xFF27AE60);
    }
  }

  String get _strengthLabel {
    switch (_strength) {
      case 0:  return '';
      case 1:  return 'Weak';
      case 2:  return 'Fair';
      case 3:  return 'Good';
      default: return 'Strong';
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      ok(context, 'Password set successfully! Please login.', _accent);
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
            (_) => false,
      );
    }
  }

  Widget _ruleRow(String label, bool met) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Row(children: [
      Icon(
        met ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
        size: 14,
        color: met ? const Color(0xFF27AE60) : Colors.grey[400],
      ),
      const SizedBox(width: 8),
      Text(label,
          style: TextStyle(
              fontSize: 12,
              color: met ? const Color(0xFF27AE60) : Colors.grey[500])),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final p = _password.text;
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: SingleChildScrollView(
        child: Column(children: [
          authHeader(
            icon: Icons.lock_rounded,
            title: 'Set New Password',
            subtitle: 'Create a strong password for your account',
            gradient: _grad,
          ),
          bodyCard([
            Form(
              key: _formKey,
              child: Column(children: [
                // ── New password ─────────────────────────────
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: TextFormField(
                    controller: _password,
                    obscureText: _obscure1,
                    onChanged: (_) => setState(() {}),
                    validator: (v) => (v == null || v.length < 8)
                        ? 'Minimum 8 characters required' : null,
                    decoration: dec(
                      'New Password *', 'Enter new password',
                      Icons.lock_rounded, _accent,
                      req: false,
                      suffix: IconButton(
                        icon: Icon(
                          _obscure1
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: Colors.grey[400], size: 20,
                        ),
                        onPressed: () =>
                            setState(() => _obscure1 = !_obscure1),
                      ),
                    ),
                  ),
                ),

                // ── Strength bar ──────────────────────────────
                if (p.isNotEmpty) ...[
                  Row(
                    children: List.generate(4, (i) => Expanded(
                      child: Container(
                        height: 5,
                        margin: EdgeInsets.only(right: i < 3 ? 4 : 0),
                        decoration: BoxDecoration(
                          color: i < _strength
                              ? _strengthColor
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    )),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(_strengthLabel,
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: _strengthColor)),
                  ),
                  const SizedBox(height: 10),

                  // ── Rules checklist ───────────────────────
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFB),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFDDE3EC)),
                    ),
                    child: Column(children: [
                      _ruleRow('At least 8 characters', p.length >= 8),
                      _ruleRow('One uppercase letter',
                          p.contains(RegExp(r'[A-Z]'))),
                      _ruleRow('One number',
                          p.contains(RegExp(r'[0-9]'))),
                      _ruleRow('One special character (!@#\$...)',
                          p.contains(RegExp(r'[!@#\$%^&*]'))),
                    ]),
                  ),
                  const SizedBox(height: 14),
                ],

                // ── Confirm password ──────────────────────────
                Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: TextFormField(
                    controller: _confirm,
                    obscureText: _obscure2,
                    validator: (v) => v != _password.text
                        ? 'Passwords do not match' : null,
                    decoration: dec(
                      'Confirm Password *', 'Re-enter new password',
                      Icons.lock_outline_rounded, _accent,
                      req: false,
                      suffix: IconButton(
                        icon: Icon(
                          _obscure2
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: Colors.grey[400], size: 20,
                        ),
                        onPressed: () =>
                            setState(() => _obscure2 = !_obscure2),
                      ),
                    ),
                  ),
                ),

                gradBtn('Save New Password', _save, _grad,
                    icon: Icons.check_rounded),
                const SizedBox(height: 16),
              ]),
            ),
          ]),
        ]),
      ),
    );
  }
}