import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'form_final.dart';

class AddMemberScreen extends StatefulWidget {
  const AddMemberScreen({Key? key}) : super(key: key);
  @override
  State<AddMemberScreen> createState() => _AddMemberScreenState();
}

class _AddMemberScreenState extends State<AddMemberScreen> {
  final _key = GlobalKey<FormState>();

  final _name     = TextEditingController();
  final _email    = TextEditingController();
  final _phone    = TextEditingController();
  final _password = TextEditingController();
  final _flat     = TextEditingController();
  final _dob      = TextEditingController();
  final _joined   = TextEditingController();
  final _emergency= TextEditingController();
  final _remarks  = TextEditingController();

  String? _role, _gender;
  bool _obscure = true;

  static const _accent = Color(0xFF3498DB);

  @override
  void dispose() {
    for (final c in [_name, _email, _phone, _password, _flat,
       _dob, _joined, _emergency, _remarks]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_key.currentState!.validate()) {
      showSuccess(context, 'Member added successfully!', _accent);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: GradientAppBar('Add Member',
        gradient: const [Color(0xFF3498DB), Color(0xFF8E44AD)]),
    body: Form(
      key: _key,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            bannerCard(
              'New Society Member',
              'Register a member with login access',
              Icons.person_add_alt_1_rounded,
              const [Color(0xFF3498DB), Color(0xFF8E44AD)],
            ),

            // ── Personal ───────────────────────
            SectionCard(
              title: 'Personal Information',
              accent: _accent,
              icon: Icons.badge_rounded,
              children: [
                textField(_name,
                    label: 'Full Name',
                    hint: 'e.g. Anita Desai',
                    icon: Icons.person_rounded,
                    accent: _accent,
                    required: true),
                  dropdownField(
                    label: 'Gender',
                    hint: 'Select',
                    icon: Icons.wc_rounded,
                    accent: _accent,
                    value: _gender,
                    items: ['Male', 'Female', 'Other'],
                    onChanged: (v) => setState(() => _gender = v),
                  ),
                  dateField(_dob, context,
                      label: 'Date of Birth',
                      accent: _accent,
                      lastDate: DateTime.now()),
              ],
            ),

            // ── Contact ────────────────────────
            SectionCard(
              title: 'Contact Details',
              accent: const Color(0xFF27AE60),
              icon: Icons.contact_phone_rounded,
              children: [
                textField(_phone,
                    label: 'Mobile Number',
                    hint: '98765 43210',
                    icon: Icons.phone_rounded,
                    accent: const Color(0xFF27AE60),
                    required: true,
                    keyboard: TextInputType.phone,
                    formatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10)
                    ],
                    validator: (v) => (v == null || v.length != 10)
                        ? 'Enter valid 10-digit number'
                        : null),
                textField(_email,
                    label: 'Email Address',
                    hint: 'member@email.com',
                    icon: Icons.email_rounded,
                    accent: const Color(0xFF27AE60),
                    required: true,
                    keyboard: TextInputType.emailAddress,
                    validator: (v) =>
                    (v == null || !v.contains('@'))
                        ? 'Enter valid email'
                        : null),
                textField(_emergency,
                    label: 'Emergency Contact',
                    hint: 'Relative phone number',
                    icon: Icons.emergency_rounded,
                    accent: const Color(0xFFE74C3C),
                    keyboard: TextInputType.phone,
                    formatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10)
                    ]),
              ],
            ),

            // ── Society ────────────────────────
            SectionCard(
              title: 'Society Details',
              accent: const Color(0xFFF39C12),
              icon: Icons.apartment_rounded,
              children: [
                textField(_flat,
                    label: 'Flat Number',
                    hint: 'e.g. A-101',
                    icon: Icons.door_front_door_rounded,
                    accent: const Color(0xFFF39C12),
                    required: true),
                  dropdownField(
                    label: 'Role',
                    hint: 'Select Role',
                    icon: Icons.admin_panel_settings_rounded,
                    accent: const Color(0xFFF39C12),
                    value: _role,
                    required: true,
                    items: [
                      'Admin',
                      'Manager',
                      'Committee Member',
                      'Resident',
                      'Tenant'
                    ],
                    onChanged: (v) => setState(() => _role = v),
                  ),
                dateField(_joined, context,
                    label: 'Joining Date',
                    accent: const Color(0xFFF39C12)),
              ],
            ),

            // ── Credentials ────────────────────
            SectionCard(
              title: 'Login Credentials',
              accent: const Color(0xFFE74C3C),
              icon: Icons.lock_rounded,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: TextFormField(
                    controller: _password,
                    obscureText: _obscure,
                    validator: (v) => (v == null || v.length < 6)
                        ? 'Minimum 6 characters'
                        : null,
                    decoration: inputDecoration(
                        'Password *',
                        'Set login password',
                        Icons.lock_outline_rounded,
                        const Color(0xFFE74C3C),
                        required: true)
                        .copyWith(
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: Colors.grey,
                          size: 20,
                        ),
                        onPressed: () =>
                            setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                ),
                textField(_remarks,
                    label: 'Remarks',
                    hint: 'Optional notes...',
                    icon: Icons.notes_rounded,
                    accent: const Color(0xFFE74C3C),
                    maxLines: 2),
              ],
            ),

            submitRow(context,
                label: 'Add Member',
                color: _accent,
                icon: Icons.person_add_alt_1_rounded,
                onSubmit: _save),
          ],
        ),
      ),
    ),
  );
}
