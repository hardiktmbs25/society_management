import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'form_final.dart';

// ═══════════════════════════════════════════════════════════════════
//  ADD RESIDENT SCREEN
//  Uses: appBar, banner, card, row2, tf, dd, dateFld, actions, ok
// ═══════════════════════════════════════════════════════════════════

class AddResidentScreen extends StatefulWidget {
  const AddResidentScreen({Key? key}) : super(key: key);
  @override
  State<AddResidentScreen> createState() => _AddResidentScreenState();
}

class _AddResidentScreenState extends State<AddResidentScreen> {
  final _formKey   = GlobalKey<FormState>();

  // Controllers
  final _name      = TextEditingController();
  final _phone     = TextEditingController();
  final _email     = TextEditingController();
  final _aadhar    = TextEditingController();
  final _dob       = TextEditingController();
  final _flat      = TextEditingController();
  final _moveIn    = TextEditingController();
  final _moveOut   = TextEditingController();
  final _emergency = TextEditingController();
  final _vehicle1  = TextEditingController();
  final _vehicle2  = TextEditingController();
  final _remarks   = TextEditingController();
  final _password  = TextEditingController();

  String? _gender, _type, _status;
  bool _obscure   = true;
  bool _hasVehicle = false;

  static const _accent = Color(0xFF3498DB);

  @override
  void dispose() {
    for (final c in [_name, _phone, _email, _aadhar, _dob, _flat,
      _moveIn, _moveOut, _emergency, _vehicle1, _vehicle2,
      _remarks, _password]) c.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      ok(context, 'Resident added successfully!', _accent);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: appBar('Add Resident',
        colors: const [Color(0xFF3498DB), Color(0xFF1A5276)]),
    body: Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [

          // banner from form_widgets.dart
          banner('New Resident', 'Register a flat resident with full details',
              Icons.person_rounded,
              const [Color(0xFF3498DB), Color(0xFF1A5276)]),

          // ── Personal Information ─────────────────────────────
          card(
            title: 'Personal Information',
            icon: Icons.badge_rounded,
            accent: _accent,
            children: [
              tf(_name, label: 'Full Name', hint: 'e.g. Ramesh Sharma',
                  icon: Icons.person_rounded, accent: _accent, req: true),
              row2(
                dd(label: 'Gender', hint: 'Select',
                    icon: Icons.wc_rounded, accent: _accent,
                    value: _gender,
                    items: const ['Male', 'Female', 'Other'],
                    onChanged: (v) => setState(() => _gender = v)),
                dateFld(_dob, context, label: 'Date of Birth',
                    accent: _accent, last: DateTime.now()),
              ),
              tf(_aadhar, label: 'Aadhar Number', hint: 'XXXX XXXX XXXX',
                  icon: Icons.credit_card_rounded, accent: _accent,
                  kb: TextInputType.number,
                  fmt: [FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(12)],
                  validator: (v) => (v != null && v.isNotEmpty && v.length != 12)
                      ? 'Aadhar must be 12 digits' : null),
            ],
          ),

          // ── Contact Details ──────────────────────────────────
          card(
            title: 'Contact Details',
            icon: Icons.contact_phone_rounded,
            accent: const Color(0xFF27AE60),
            children: [
              tf(_phone, label: 'Mobile Number', hint: '98765 43210',
                  icon: Icons.phone_rounded, accent: const Color(0xFF27AE60),
                  req: true, kb: TextInputType.phone,
                  fmt: [FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10)],
                  validator: (v) => (v == null || v.length != 10)
                      ? 'Enter valid 10-digit number' : null),
              tf(_email, label: 'Email Address', hint: 'resident@email.com',
                  icon: Icons.email_rounded, accent: const Color(0xFF27AE60),
                  req: true, kb: TextInputType.emailAddress,
                  validator: (v) => (v == null || !v.contains('@'))
                      ? 'Enter valid email' : null),
              tf(_emergency, label: 'Emergency Contact',
                  hint: 'Relative or friend number',
                  icon: Icons.emergency_rounded, accent: const Color(0xFFE74C3C),
                  kb: TextInputType.phone,
                  fmt: [FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10)]),
            ],
          ),

          // ── Society / Flat Details ───────────────────────────
          card(
            title: 'Society & Flat Details',
            icon: Icons.apartment_rounded,
            accent: const Color(0xFFF39C12),
            children: [
              tf(_flat, label: 'Flat Number', hint: 'e.g. A-101',
                  icon: Icons.door_front_door_rounded,
                  accent: const Color(0xFFF39C12), req: true),
              row2(
                dd(label: 'Resident Type', hint: 'Select Type',
                    icon: Icons.person_pin_rounded,
                    accent: const Color(0xFFF39C12),
                    value: _type, req: true,
                    items: const ['Owner', 'Tenant', 'Family Member',
                      'PG / Paying Guest'],
                    onChanged: (v) => setState(() => _type = v)),
                dd(label: 'Status', hint: 'Select',
                    icon: Icons.toggle_on_rounded,
                    accent: const Color(0xFFF39C12),
                    value: _status, req: true,
                    items: const ['Active', 'Inactive', 'Moved Out'],
                    onChanged: (v) => setState(() => _status = v)),
              ),
              row2(
                dateFld(_moveIn, context, label: 'Move-in Date',
                    accent: const Color(0xFFF39C12), req: true),
                dateFld(_moveOut, context, label: 'Move-out Date (opt)',
                    accent: const Color(0xFFF39C12)),
              ),
            ],
          ),

          // ── Vehicle Details (toggle) ─────────────────────────
          card(
            title: 'Vehicle Details',
            icon: Icons.directions_car_rounded,
            accent: const Color(0xFF9B59B6),
            children: [
              // Toggle row
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: _hasVehicle
                      ? const Color(0xFF9B59B6).withOpacity(0.07)
                      : Colors.grey[50],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: _hasVehicle
                          ? const Color(0xFF9B59B6).withOpacity(0.25)
                          : Colors.grey[200]!),
                ),
                child: Row(children: [
                  Icon(Icons.directions_car_rounded,
                      color: _hasVehicle
                          ? const Color(0xFF9B59B6)
                          : Colors.grey[400],
                      size: 20),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text('Has Vehicle(s)',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 13)),
                  ),
                  Switch(
                    value: _hasVehicle,
                    activeColor: const Color(0xFF9B59B6),
                    onChanged: (v) => setState(() => _hasVehicle = v),
                  ),
                ]),
              ),
              if (_hasVehicle) ...[
                tf(_vehicle1, label: 'Vehicle 1 Number', hint: 'e.g. MH 01 AB 1234',
                    icon: Icons.pin_rounded, accent: const Color(0xFF9B59B6),
                    fmt: [UpperCaseFormatter()]),
                tf(_vehicle2, label: 'Vehicle 2 Number (optional)',
                    hint: 'e.g. MH 01 CD 5678',
                    icon: Icons.pin_rounded, accent: const Color(0xFF9B59B6),
                    fmt: [UpperCaseFormatter()]),
              ],
            ],
          ),

          // ── Login Credentials ────────────────────────────────
          card(
            title: 'App Login Credentials',
            icon: Icons.lock_rounded,
            accent: const Color(0xFFE74C3C),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: TextFormField(
                  controller: _password,
                  obscureText: _obscure,
                  validator: (v) => (v == null || v.length < 6)
                      ? 'Minimum 6 characters' : null,
                  decoration: dec(
                    'Password *', 'Set app login password',
                    Icons.lock_outline_rounded, const Color(0xFFE74C3C),
                    suffix: IconButton(
                      icon: Icon(
                        _obscure
                            ? Icons.visibility_off_rounded
                            : Icons.visibility_rounded,
                        color: Colors.grey[400], size: 20,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                  ),
                ),
              ),
              tf(_remarks, label: 'Remarks', hint: 'Optional notes...',
                  icon: Icons.notes_rounded, accent: const Color(0xFFE74C3C),
                  lines: 2),
            ],
          ),

          // actions from form_widgets.dart
          actions(context,
              label: 'Add Resident',
              color: _accent,
              icon: Icons.person_add_rounded,
              onSave: _save),
        ]),
      ),
    ),
  );
}
class UpperCaseFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue old, TextEditingValue next) =>
      next.copyWith(text: next.text.toUpperCase());
}