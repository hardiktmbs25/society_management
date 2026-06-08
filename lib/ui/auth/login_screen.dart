import 'package:flutter/material.dart';
import 'package:society_management/ui/auth/registration_screen.dart';
import '../form/form_final.dart';
import '../home/main_screen.dart';
import '../secretory/ui/secretory_app.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey  = GlobalKey<FormState>();
  final _email    = TextEditingController();
  final _password = TextEditingController();
  bool _obscure   = true;
  bool _loading   = false;

  static const _grad = [Color(0xFF3498DB), Color(0xFF1A5276)];

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    if(_email.text == 'admin@gmail.com'){
      Navigator.push(context, MaterialPageRoute(
          builder: (_) => const MainScreen()));
    }
    if(_email.text == 'secretory@gmail.com'){
      Navigator.push(context, MaterialPageRoute(
          builder: (_) => const SecretaryApp()));
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _loading = false);
    ok(context, 'Login successful! Welcome back.', const Color(0xFF27AE60));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: const Color(0xffffffff),
    body: SingleChildScrollView(
      child: Column(children: [
        authHeader(
          icon: Icons.lock_open_rounded,
          title: 'Welcome Back!',
          subtitle: 'Sign in to your society account',
          gradient: _grad,
        ),
        bodyCard([
            // ── Email ──────────────────────────────────────────
          Form(
            key: _formKey,
            child: Column(children: [
              tf(_email, label: 'Email Address', hint: 'you@email.com',
                  icon: Icons.email_rounded, accent: const Color(0xFF3498DB),
                  req: true, kb: TextInputType.emailAddress,
                  validator: (v) => (v == null || !v.contains('@'))
                      ? 'Enter valid email' : null),

              // ── Password ───────────────────────────────────
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: TextFormField(
                  controller: _password,
                  obscureText: _obscure,
                  validator: (v) => (v == null || v.length < 6)
                      ? 'Minimum 6 characters'
                      : null,
                  decoration: dec(
                    'Password *', 'Enter your password',
                    Icons.lock_rounded, const Color(0xFF3498DB),
                    req: false,
                    suffix: IconButton(
                      icon: Icon(
                        _obscure
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        color: Colors.grey[400],
                        size: 20,
                      ),
                      onPressed: () =>
                          setState(() => _obscure = !_obscure),
                    ),
                  ),
                ),
              ),

              // ── Forgot password link ───────────────────────
              Align(
                alignment: Alignment.centerRight,
                child: link('Forgot Password?', () {
                  Navigator.push(context, MaterialPageRoute(
                      builder: (_) => const ForgotPasswordScreen()));
                }),
              ),
              const SizedBox(height: 24),

              // ── Login button ───────────────────────────────
              _loading
                  ? const Center(child: CircularProgressIndicator())
                  : gradBtn('Sign In', _login, _grad,
                  icon: Icons.login_rounded),
              orDivider(),

              // ── Register link ──────────────────────────────
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text("Don't have an account?  ",
                    style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                link('Register', () {
                  Navigator.push(context, MaterialPageRoute(
                      builder: (_) => const RegistrationScreen()));
                }),
              ]),
              const SizedBox(height: 12),
            ]),
          ),
        ]),
      ]),
    ),
  );
  }
}
