import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';

class AddComplaintScreen extends StatefulWidget {
  const AddComplaintScreen({Key? key}) : super(key: key);
  @override
  State<AddComplaintScreen> createState() => _AddComplaintState();
}

class _AddComplaintState extends State<AddComplaintScreen> {
  final _k = GlobalKey<FormState>();

  final _subject  = TextEditingController();
  final _desc     = TextEditingController();
  final _flat     = TextEditingController();
  final _name     = TextEditingController();
  final _phone    = TextEditingController();
  final _location = TextEditingController();

  String? _category, _priority, _assignTo;

  static const _c = Color(0xFFE74C3C);

  @override
  void dispose() {
    for (final x in [_subject,_desc,_flat,_name,_phone,_location]) x.dispose();
    super.dispose();
  }

  void _save() {
    if (_k.currentState!.validate()) {
      ok(context, 'Complaint registered! Ticket raised.', _c);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: appBar('Add Complaint',
        colors: const [Color(0xFFE74C3C), Color(0xFFC0392B)]),
    body: Form(
      key: _k,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          banner('Register Complaint', 'Submit and track society issues',
              Icons.report_problem_rounded,
              const [Color(0xFFE74C3C), Color(0xFFC0392B)]),

          // ── Complaint ─────────────────────────
          card(title: 'Complaint Details', icon: Icons.report_rounded, accent: _c, children: [
            tf(_subject, label: 'Complaint Subject',
                hint: 'Short description of the issue',
                icon: Icons.subject_rounded, accent: _c, req: true),
            row2(
              dd(label: 'Category', hint: 'Select Type', icon: Icons.category_rounded,
                  accent: _c, value: _category, req: true,
                  items: ['Plumbing / Water Leakage','Electrical Issue',
                    'Lift / Elevator','Cleaning / Hygiene',
                    'Noise Complaint','Security Issue',
                    'Parking Violation','Common Area',
                    'Pest / Infestation','Internet / Cable',
                    'Maintenance Request','Staff Behaviour',
                    'Billing Dispute','Others'],
                  onChanged: (v) => setState(() => _category = v)),
              dd(label: 'Priority', hint: 'Urgency level',
                  icon: Icons.flag_rounded, accent: _c, value: _priority, req: true,
                  items: ['🔴  High — Urgent','🟡  Medium','🟢  Low'],
                  onChanged: (v) => setState(() => _priority = v)),
            ),
            tf(_location, label: 'Location / Area',
                hint: 'e.g. Flat 302 bathroom / Tower B corridor',
                icon: Icons.location_on_rounded, accent: _c, req: true),
            tf(_desc, label: 'Detailed Description',
                hint: 'Describe the issue in detail. Include when it started, frequency, etc.',
                icon: Icons.notes_rounded, accent: _c, req: true, lines: 5),
            attachTile(
              label: 'Upload Photo / Video',
              sub: 'JPG, PNG, MP4 — max 10 MB',
              icon: Icons.add_photo_alternate_rounded,
              accent: _c,
              onTap: () {},
            ),
          ]),

          // ── Complainant ───────────────────────
          card(title: 'Raised By', icon: Icons.person_rounded, accent: const Color(0xFF3498DB), children: [
            row2(
              tf(_name, label: 'Resident Name', hint: 'Your name',
                  icon: Icons.person_rounded, accent: const Color(0xFF3498DB), req: true),
              tf(_flat, label: 'Flat Number', hint: 'e.g. A-101',
                  icon: Icons.door_front_door_rounded, accent: const Color(0xFF3498DB), req: true),
            ),
            tf(_phone, label: 'Contact Number', hint: '98765 43210',
                icon: Icons.phone_rounded, accent: const Color(0xFF3498DB), req: true,
                kb: TextInputType.phone,
                fmt: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
                validator: (v) => (v==null||v.length!=10) ? 'Enter valid 10-digit number' : null),
          ]),

          // ── Assignment ────────────────────────
          card(title: 'Assign To (Admin Only)', icon: Icons.assignment_ind_rounded, accent: const Color(0xFF9B59B6), children: [
            dd(label: 'Assign To', hint: 'Select staff / department',
                icon: Icons.person_pin_circle_rounded, accent: const Color(0xFF9B59B6),
                value: _assignTo,
                items: ['Society Manager','Maintenance Dept.','Plumber',
                  'Electrician','Security In-Charge','Housekeeping',
                  'Committee President','Pending Assignment'],
                onChanged: (v) => setState(() => _assignTo = v)),
          ]),

          actions(context, label: 'Submit Complaint', color: _c,
              icon: Icons.send_rounded, onSave: _save),
        ]),
      ),
    ),
  );
}
