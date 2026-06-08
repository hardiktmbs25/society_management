import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'form_final.dart';

class AddEmergencyContactScreen extends StatefulWidget {
  const AddEmergencyContactScreen({Key? key}) : super(key: key);
  @override
  State<AddEmergencyContactScreen> createState() => _AddEmergencyContactState();
}

class _AddEmergencyContactState extends State<AddEmergencyContactScreen> {

  final _k = GlobalKey<FormState>();
  final _name    = TextEditingController();
  final _org     = TextEditingController();
  final _phone1  = TextEditingController();
  final _phone2  = TextEditingController();
  final _email   = TextEditingController();
  final _address = TextEditingController();
  final _avail   = TextEditingController();
  final _notes   = TextEditingController();

  String? _category;
  bool _isEmergency = false;

  static const _c = Color(0xFFE74C3C);

  @override
  void dispose() {
    for (final x in [_name,_org,_phone1,_phone2,
      _email,_address,_avail,_notes]) x.dispose();
    super.dispose();
  }

  void _save() {
    if (_k.currentState!.validate()) {
      ok(context, 'Emergency contact added!', _c);
      Navigator.pop(context);
    }
  }

  // category → icon+color map
  Map<String, dynamic> get _meta {
    switch (_category) {
      case 'Police / Law Enforcement':
        return {'icon': Icons.local_police_rounded, 'color': const Color(0xFF3498DB)};
      case 'Fire Department':
        return {'icon': Icons.local_fire_department_rounded, 'color': const Color(0xFFE74C3C)};
      case 'Medical / Ambulance':
        return {'icon': Icons.local_hospital_rounded, 'color': const Color(0xFF27AE60)};
      case 'Electricity':
        return {'icon': Icons.electric_bolt_rounded, 'color': const Color(0xFFF39C12)};
      case 'Water Supply':
        return {'icon': Icons.water_drop_rounded, 'color': const Color(0xFF3498DB)};
      default:
        return {'icon': Icons.contact_phone_rounded, 'color': _c};
    }
  }

  @override
  Widget build(BuildContext context) {
    final meta = _meta;
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      appBar: appBar('Add Emergency Contact',
          colors: const [Color(0xFFE74C3C), Color(0xFF922B21)]),
      body: Form(
        key: _k,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            banner('Emergency Contact', 'Add critical contacts for quick access',
                Icons.emergency_rounded,
                const [Color(0xFFE74C3C), Color(0xFF922B21)]),

            // ── Preview Card ──────────────────────
            if (_category != null)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: (meta['color'] as Color).withOpacity(0.3)),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: (meta['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(meta['icon'] as IconData, color: meta['color'] as Color, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_name.text.isEmpty ? 'Contact Name' : _name.text,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text(_category ?? '',
                            style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                        if (_phone1.text.isNotEmpty)
                          Text(_phone1.text,
                              style: TextStyle(color: meta['color'] as Color, fontSize: 13, fontWeight: FontWeight.w600)),
                      ],
                    )),
                    if (_isEmergency)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: _c, borderRadius: BorderRadius.circular(12)),
                        child: const Text('EMERGENCY',
                            style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                      ),
                  ],
                ),
              ),

            // ── Contact Info ──────────────────────
            card(title: 'Contact Information', icon: Icons.contact_phone_rounded, accent: _c, children: [
              dd(label: 'Category', hint: 'Select Category', icon: Icons.category_rounded,
                  accent: _c, value: _category, req: true,
                  items: ['Police / Law Enforcement','Fire Department',
                    'Medical / Ambulance','Electricity','Water Supply',
                    'Gas Agency','Disaster Management',
                    'Society Committee','Maintenance Service',
                    'Security Agency','Hospital / Clinic','Others'],
                  onChanged: (v) => setState(() => _category = v)),
              tf(_name, label: 'Contact / Service Name',
                  hint: 'e.g. City Police Station / Dr. Sharma',
                  icon: Icons.badge_rounded, accent: _c, req: true),
              tf(_org, label: 'Organisation / Department',
                  hint: 'e.g. Mumbai Police Dept.',
                  icon: Icons.business_rounded, accent: _c),
              row2(
                tf(_phone1, label: 'Primary Number', hint: 'e.g. 100 or +91 98765 43210',
                    icon: Icons.phone_rounded, accent: _c, req: true, kb: TextInputType.phone,
                    fmt: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(12)]),
                tf(_phone2, label: 'Alternate Number', hint: 'Optional',
                    icon: Icons.phone_outlined, accent: _c, kb: TextInputType.phone,
                    fmt: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(12)]),
              ),
              tf(_email, label: 'Email (Optional)', hint: 'contact@service.gov',
                  icon: Icons.email_rounded, accent: _c, kb: TextInputType.emailAddress),
            ]),

            // ── Details ───────────────────────────
            card(title: 'Additional Details', icon: Icons.info_rounded, accent: const Color(0xFF3498DB), children: [
              tf(_avail, label: 'Availability / Hours',
                  hint: 'e.g. 24/7  or  Mon-Sat 9AM-6PM',
                  icon: Icons.access_time_rounded, accent: const Color(0xFF3498DB), req: true),
              tf(_address, label: 'Address / Location',
                  hint: 'Street address or landmark',
                  icon: Icons.location_on_rounded, accent: const Color(0xFF3498DB), lines: 2),
              tf(_notes, label: 'Notes',
                  hint: 'Any important instructions or remarks...',
                  icon: Icons.notes_rounded, accent: const Color(0xFF3498DB), lines: 2),
              // Emergency toggle
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: _isEmergency ? _c.withOpacity(0.07) : Colors.grey[50],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: _isEmergency ? _c.withOpacity(0.3) : Colors.grey[200]!),
                ),
                child: Row(children: [
                  Icon(Icons.emergency_rounded, color: _isEmergency ? _c : Colors.grey[400], size: 22),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Mark as Emergency', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    Text('Show red badge & border on contact card', style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                  ])),
                  Switch(value: _isEmergency, onChanged: (v) => setState(() => _isEmergency = v), activeColor: _c),
                ]),
              ),
            ]),

            actions(context, label: 'Add Contact', color: _c,
                icon: Icons.contacts_rounded, onSave: _save),
          ]),
        ),
      ),
    );
  }
}