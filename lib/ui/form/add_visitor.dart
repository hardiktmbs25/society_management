
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';

class AddVisitorScreen extends StatefulWidget {
  const AddVisitorScreen({Key? key}) : super(key: key);
  @override
  State<AddVisitorScreen> createState() => _AddVisitorScreenState();
}

class _AddVisitorScreenState extends State<AddVisitorScreen> {
  final _formKey    = GlobalKey<FormState>();

  // Controllers
  final _visitorName  = TextEditingController();
  final _visitorPhone = TextEditingController();
  final _hostFlat     = TextEditingController();
  final _hostName     = TextEditingController();
  final _purpose      = TextEditingController();
  final _idNumber     = TextEditingController();
  final _vehicleNo    = TextEditingController();
  final _visitDate    = TextEditingController();
  final _inTime       = TextEditingController();
  final _outTime      = TextEditingController();
  final _remarks      = TextEditingController();

  String? _idType, _visitType, _status;
  bool _hasVehicle = false;
  bool _preApproved = false;

  static const _accent = Color(0xFF1ABC9C);

  @override
  void dispose() {
    for (final c in [_visitorName, _visitorPhone, _hostFlat, _hostName,
      _purpose, _idNumber, _vehicleNo, _visitDate,
      _inTime, _outTime, _remarks]) c.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      ok(context, 'Visitor entry logged successfully!', _accent);
      Navigator.pop(context);
    }
  }

  Widget _toggleRow(String label, String sub, IconData icon,
      Color c, bool val, ValueChanged<bool> cb) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: val ? c.withOpacity(0.07) : Colors.grey[50],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: val ? c.withOpacity(0.25) : Colors.grey[200]!),
        ),
        child: Row(children: [
          Icon(icon, color: val ? c : Colors.grey[400], size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13)),
              Text(sub, style: TextStyle(
                  fontSize: 11, color: Colors.grey[500])),
            ]),
          ),
          Switch(value: val, onChanged: cb, activeColor: c),
        ]),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: appBar('Add Visitor',
        colors: const [Color(0xFF1ABC9C), Color(0xFF148F77)]),
    body: Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [

          // banner from form_widgets.dart
          banner('Log Visitor Entry',
              'Record visitor details for society security',
              Icons.person_search_rounded,
              const [Color(0xFF1ABC9C), Color(0xFF148F77)]),

          // ── Visitor Details ──────────────────────────────────
          card(
            title: 'Visitor Information',
            icon: Icons.person_search_rounded,
            accent: _accent,
            children: [
              tf(_visitorName, label: 'Visitor Full Name',
                  hint: 'e.g. Suresh Patel',
                  icon: Icons.person_rounded, accent: _accent, req: true),
              row2(
                tf(_visitorPhone, label: 'Mobile Number',
                    hint: '98765 43210',
                    icon: Icons.phone_rounded, accent: _accent,
                    req: true, kb: TextInputType.phone,
                    fmt: [FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10)],
                    validator: (v) => (v == null || v.length != 10)
                        ? 'Enter valid 10-digit number' : null),
                dd(label: 'Visit Type', hint: 'Select',
                    icon: Icons.category_rounded, accent: _accent,
                    value: _visitType, req: true,
                    items: const ['Guest', 'Delivery', 'Cab / Driver',
                      'Service Person', 'Vendor / Worker',
                      'Domestic Help', 'Cab', 'Others'],
                    onChanged: (v) => setState(() => _visitType = v)),
              ),
              tf(_purpose, label: 'Purpose of Visit',
                  hint: 'e.g. Meeting relative, Delivery, Repair work...',
                  icon: Icons.notes_rounded, accent: _accent,
                  req: true, lines: 2),
            ],
          ),

          // ── Host Details ─────────────────────────────────────
          card(
            title: 'Visiting Details',
            icon: Icons.home_rounded,
            accent: const Color(0xFF3498DB),
            children: [
              row2(
                tf(_hostFlat, label: 'Host Flat Number',
                    hint: 'e.g. A-101',
                    icon: Icons.door_front_door_rounded,
                    accent: const Color(0xFF3498DB), req: true),
                tf(_hostName, label: 'Host Name',
                    hint: 'Resident being visited',
                    icon: Icons.person_pin_rounded,
                    accent: const Color(0xFF3498DB), req: true),
              ),
              dd(label: 'Status', hint: 'Select Status',
                  icon: Icons.info_rounded,
                  accent: const Color(0xFF3498DB),
                  value: _status, req: true,
                  items: const ['Expected', 'Checked In',
                    'Checked Out', 'Denied Entry'],
                  onChanged: (v) => setState(() => _status = v)),
              _toggleRow(
                'Pre-approved Visit',
                'Resident has already approved this visitor',
                Icons.verified_rounded,
                const Color(0xFF27AE60),
                _preApproved,
                    (v) => setState(() => _preApproved = v),
              ),
            ],
          ),

          // ── ID Proof ─────────────────────────────────────────
          card(
            title: 'ID Proof',
            icon: Icons.credit_card_rounded,
            accent: const Color(0xFF9B59B6),
            children: [
              row2(
                dd(label: 'ID Type', hint: 'Select ID',
                    icon: Icons.badge_rounded,
                    accent: const Color(0xFF9B59B6),
                    value: _idType,
                    items: const ['Aadhar Card', 'Driving Licence',
                      'PAN Card', 'Voter ID',
                      'Passport', 'Employee ID', 'Other'],
                    onChanged: (v) => setState(() => _idType = v)),
                tf(_idNumber, label: 'ID Number',
                    hint: 'Enter ID number',
                    icon: Icons.pin_rounded,
                    accent: const Color(0xFF9B59B6),
                    fmt: [UpperCaseFormatter()]),
              ),
            ],
          ),

          // ── Visit Timing ─────────────────────────────────────
          card(
            title: 'Visit Timing',
            icon: Icons.schedule_rounded,
            accent: const Color(0xFFF39C12),
            children: [
              dateFld(_visitDate, context,
                  label: 'Visit Date',
                  accent: const Color(0xFFF39C12), req: true),
              row2(
                timeFld(_inTime, context,
                    label: 'Check-in Time',
                    accent: const Color(0xFFF39C12), req: true),
                timeFld(_outTime, context,
                    label: 'Check-out Time',
                    accent: const Color(0xFFF39C12)),
              ),
            ],
          ),

          // ── Vehicle ──────────────────────────────────────────
          card(
            title: 'Vehicle Details',
            icon: Icons.directions_car_rounded,
            accent: const Color(0xFF3498DB),
            children: [
              _toggleRow(
                'Has Vehicle',
                'Visitor arriving with a vehicle',
                Icons.directions_car_rounded,
                const Color(0xFF3498DB),
                _hasVehicle,
                    (v) => setState(() => _hasVehicle = v),
              ),
              if (_hasVehicle)
                tf(_vehicleNo, label: 'Vehicle Number',
                    hint: 'e.g. MH 01 AB 1234',
                    icon: Icons.pin_rounded,
                    accent: const Color(0xFF3498DB),
                    req: true,
                    fmt: [UpperCaseFormatter()]),
            ],
          ),

          // ── Remarks ──────────────────────────────────────────
          card(
            title: 'Security Remarks',
            icon: Icons.security_rounded,
            accent: const Color(0xFFE74C3C),
            children: [
              tf(_remarks, label: 'Security Notes',
                  hint: 'Any observations by security guard...',
                  icon: Icons.notes_rounded,
                  accent: const Color(0xFFE74C3C),
                  lines: 3),
            ],
          ),

          // actions from form_widgets.dart
          actions(context,
              label: 'Log Visitor Entry',
              color: _accent,
              icon: Icons.how_to_reg_rounded,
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