import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';

class AddStaffScreen extends StatefulWidget {
  const AddStaffScreen({Key? key}) : super(key: key);
  @override
  State<AddStaffScreen> createState() => _AddStaffScreenState();
}

class _AddStaffScreenState extends State<AddStaffScreen> {
  final _key = GlobalKey<FormState>();

  final _name    = TextEditingController();
  final _phone   = TextEditingController();
  final _email   = TextEditingController();
  final _aadhar  = TextEditingController();
  final _address = TextEditingController();
  final _salary  = TextEditingController();
  final _joined  = TextEditingController();
  final _dob     = TextEditingController();
  final _remarks = TextEditingController();

  String? _role, _shift, _status, _gender;

  static const _accent = Color(0xFF8E44AD);

  @override
  void dispose() {
    for (final c in [_name, _phone, _email, _aadhar, _address,
      _salary, _joined, _dob, _remarks]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_key.currentState!.validate()) {
      showSuccess(context, 'Staff member added successfully!', _accent);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: GradientAppBar('Add Staff Member',
        gradient: const [Color(0xFF8E44AD), Color(0xFF6C3483)]),
    body: Form(
      key: _key,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            bannerCard(
              'New Staff Member',
              'Add society employee with work details',
              Icons.badge_rounded,
              const [Color(0xFF8E44AD), Color(0xFF6C3483)],
            ),

            // ── Personal ───────────────────────
            SectionCard(
              title: 'Personal Information',
              accent: _accent,
              icon: Icons.person_rounded,
              children: [
                textField(_name,
                    label: 'Full Name',
                    hint: 'e.g. Rajesh Kumar',
                    icon: Icons.person_rounded,
                    accent: _accent,
                    required: true),
                row(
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
                ),
                textField(_aadhar,
                    label: 'Aadhar / ID Number',
                    hint: 'XXXX XXXX XXXX',
                    icon: Icons.credit_card_rounded,
                    accent: _accent,
                    keyboard: TextInputType.number,
                    formatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(12)
                    ]),
                textField(_address,
                    label: 'Residential Address',
                    hint: 'Full address',
                    icon: Icons.home_rounded,
                    accent: _accent,
                    maxLines: 2),
              ],
            ),

            // ── Contact ────────────────────────
            SectionCard(
              title: 'Contact Information',
              accent: const Color(0xFF3498DB),
              icon: Icons.contact_phone_rounded,
              children: [
                textField(_phone,
                    label: 'Mobile Number',
                    hint: '98765 43210',
                    icon: Icons.phone_rounded,
                    accent: const Color(0xFF3498DB),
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
                    label: 'Email (Optional)',
                    hint: 'staff@email.com',
                    icon: Icons.email_rounded,
                    accent: const Color(0xFF3498DB),
                    keyboard: TextInputType.emailAddress),
              ],
            ),

            // ── Employment ─────────────────────
            SectionCard(
              title: 'Employment Details',
              accent: const Color(0xFFF39C12),
              icon: Icons.work_rounded,
              children: [
                row(
                  dropdownField(
                    label: 'Role / Designation',
                    hint: 'Select Role',
                    icon: Icons.work_outline_rounded,
                    accent: const Color(0xFFF39C12),
                    value: _role,
                    required: true,
                    items: [
                      'Security Guard',
                      'Housekeeper / Cleaner',
                      'Gardener',
                      'Maintenance Technician',
                      'Electrician',
                      'Plumber',
                      'Lift Operator',
                      'Watchman',
                      'Driver',
                      'Others',
                    ],
                    onChanged: (v) => setState(() => _role = v),
                  ),
                  dropdownField(
                    label: 'Shift',
                    hint: 'Select Shift',
                    icon: Icons.schedule_rounded,
                    accent: const Color(0xFFF39C12),
                    value: _shift,
                    required: true,
                    items: [
                      'Day  (6 AM – 6 PM)',
                      'Night  (6 PM – 6 AM)',
                      'Morning  (6 AM – 2 PM)',
                      'Afternoon  (2 PM – 10 PM)',
                      'Full Day',
                    ],
                    onChanged: (v) => setState(() => _shift = v),
                  ),
                ),
                row(
                  textField(_salary,
                      label: 'Monthly Salary (₹)',
                      hint: 'e.g. 15000',
                      icon: Icons.currency_rupee_rounded,
                      accent: const Color(0xFFF39C12),
                      required: true,
                      keyboard: TextInputType.number,
                      formatters: [
                        FilteringTextInputFormatter.digitsOnly
                      ]),
                  dropdownField(
                    label: 'Status',
                    hint: 'Select',
                    icon: Icons.toggle_on_rounded,
                    accent: const Color(0xFFF39C12),
                    value: _status,
                    required: true,
                    items: ['Active', 'On Leave', 'Inactive'],
                    onChanged: (v) => setState(() => _status = v),
                  ),
                ),
                dateField(_joined, context,
                    label: 'Joining Date',
                    accent: const Color(0xFFF39C12),
                    required: true),
                textField(_remarks,
                    label: 'Remarks',
                    hint: 'Any notes about this staff...',
                    icon: Icons.notes_rounded,
                    accent: const Color(0xFFF39C12),
                    maxLines: 2),
              ],
            ),

            submitRow(context,
                label: 'Add Staff',
                color: _accent,
                icon: Icons.badge_rounded,
                onSubmit: _save),
          ],
        ),
      ),
    ),
  );
}
