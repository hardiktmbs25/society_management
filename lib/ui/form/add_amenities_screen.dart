import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';

class AddAmenityScreen extends StatefulWidget {
  const AddAmenityScreen({Key? key}) : super(key: key);
  @override
  State<AddAmenityScreen> createState() => _AddAmenityState();
}

class _AddAmenityState extends State<AddAmenityScreen> {
  final _k = GlobalKey<FormState>();

  final _name     = TextEditingController();
  final _desc     = TextEditingController();
  final _location = TextEditingController();
  final _capacity = TextEditingController();
  final _deposit  = TextEditingController();
  final _charge   = TextEditingController();
  final _rules    = TextEditingController();
  final _openTime = TextEditingController();
  final _closeTime= TextEditingController();

  String? _type, _status;
  bool _bookingReq = true, _paidBooking = false;
  final List<String> _days = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
  final Set<String> _selectedDays = {'Mon','Tue','Wed','Thu','Fri','Sat','Sun'};

  static const _c = Color(0xFF3498DB);

  @override
  void dispose() {
    for (final x in [_name,_desc,_location,_capacity,
      _deposit,_charge,_rules,_openTime,_closeTime]) x.dispose();
    super.dispose();
  }

  void _save() {
    if (_k.currentState!.validate()) {
      ok(context, 'Amenity added successfully!', _c);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: appBar('Add Amenity',
        colors: const [Color(0xFF3498DB), Color(0xFF1A5276)]),
    body: Form(
      key: _k,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          banner('New Amenity', 'Add a bookable society facility',
              Icons.pool_rounded,
              const [Color(0xFF3498DB), Color(0xFF1A5276)]),

          // ── Basic Info ────────────────────────
          card(title: 'Amenity Information', icon: Icons.pool_rounded, accent: _c, children: [
            tf(_name, label: 'Amenity Name', hint: 'e.g. Swimming Pool',
                icon: Icons.label_rounded, accent: _c, req: true),
            row2(
              dd(label: 'Amenity Type', hint: 'Select Type', icon: Icons.category_rounded,
                  accent: _c, value: _type, req: true,
                  items: ['Swimming Pool','Gymnasium / Gym','Party Hall / Banquet',
                    'Clubhouse','Tennis Court','Badminton Court',
                    'Basketball Court','Children\'s Play Area',
                    'Jogging Track','Yoga / Meditation Room',
                    'Library / Reading Room','Conference Room',
                    'Rooftop Garden','Amphitheatre','Others'],
                  onChanged: (v) => setState(() => _type = v)),
              dd(label: 'Status', hint: 'Select', icon: Icons.toggle_on_rounded,
                  accent: _c, value: _status, req: true,
                  items: ['Available','Under Maintenance','Temporarily Closed'],
                  onChanged: (v) => setState(() => _status = v)),
            ),
            tf(_location, label: 'Location / Floor',
                hint: 'e.g. Ground Floor, Tower A Podium',
                icon: Icons.location_on_rounded, accent: _c, req: true),
            tf(_capacity, label: 'Max Capacity (persons)',
                hint: 'e.g. 50',
                icon: Icons.people_rounded, accent: _c,
                kb: TextInputType.number,
                fmt: [FilteringTextInputFormatter.digitsOnly]),
            tf(_desc, label: 'Description / Features',
                hint: 'Describe available equipment and highlights...',
                icon: Icons.description_rounded, accent: _c, lines: 3),
          ]),

          // ── Timings ───────────────────────────
          card(title: 'Operating Hours', icon: Icons.schedule_rounded, accent: const Color(0xFF27AE60), children: [
            row2(
              timeFld(_openTime, context, label: 'Opening Time',
                  accent: const Color(0xFF27AE60), req: true),
              timeFld(_closeTime, context, label: 'Closing Time',
                  accent: const Color(0xFF27AE60), req: true),
            ),
            // Day picker
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Available Days',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey[700])),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: _days.map((day) {
                    final sel = _selectedDays.contains(day);
                    return GestureDetector(
                      onTap: () => setState(() =>
                      sel ? _selectedDays.remove(day) : _selectedDays.add(day)),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: sel ? const Color(0xFF27AE60) : Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: sel ? const Color(0xFF27AE60) : Colors.grey[300]!),
                        ),
                        child: Text(day,
                            style: TextStyle(
                                color: sel ? Colors.white : Colors.grey[600],
                                fontSize: 12,
                                fontWeight: FontWeight.w600)),
                      ),
                    );
                  }).toList(),
                ),
              ]),
            ),
          ]),

          // ── Booking Settings ──────────────────
          card(title: 'Booking Settings', icon: Icons.book_online_rounded, accent: const Color(0xFF9B59B6), children: [
            _boolRow('Booking Required', Icons.how_to_reg_rounded,
                const Color(0xFF9B59B6), _bookingReq,
                    (v) => setState(() => _bookingReq = v)),
            const SizedBox(height: 10),
            _boolRow('Paid Booking', Icons.currency_rupee_rounded,
                const Color(0xFF27AE60), _paidBooking,
                    (v) => setState(() => _paidBooking = v)),
            if (_paidBooking) ...[
              const SizedBox(height: 12),
              row2(
                tf(_charge, label: 'Booking Charge (₹)', hint: 'e.g. 500',
                    icon: Icons.currency_rupee_rounded, accent: const Color(0xFF27AE60),
                    kb: TextInputType.number,
                    fmt: [FilteringTextInputFormatter.digitsOnly]),
                tf(_deposit, label: 'Security Deposit (₹)', hint: 'e.g. 2000',
                    icon: Icons.account_balance_wallet_rounded,
                    accent: const Color(0xFF27AE60),
                    kb: TextInputType.number,
                    fmt: [FilteringTextInputFormatter.digitsOnly]),
              ),
            ],
          ]),

          // ── Rules ─────────────────────────────
          card(title: 'Usage Rules & Guidelines', icon: Icons.rule_rounded, accent: const Color(0xFFF39C12), children: [
            tf(_rules, label: 'Rules & Guidelines',
                hint: '• No outside food\n• Proper attire required\n• No smoking\n...',
                icon: Icons.format_list_bulleted_rounded,
                accent: const Color(0xFFF39C12), lines: 5),
            attachTile(
              label: 'Upload Amenity Photo',
              sub: 'JPG, PNG — max 5 MB',
              icon: Icons.add_photo_alternate_rounded,
              accent: _c,
              onTap: () {},
            ),
          ]),
             actions(context, label: 'Add Amenity', color: _c,
              icon: Icons.check_circle_rounded, onSave: _save),
        ]),
      ),
    ),
  );

  Widget _boolRow(String label, IconData icon, Color c, bool val, ValueChanged<bool> cb) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: val ? c.withOpacity(0.07) : Colors.grey[50],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: val ? c.withOpacity(0.25) : Colors.grey[200]!),
        ),
        child: Row(children: [
          Icon(icon, color: val ? c : Colors.grey[400], size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
          Switch(value: val, onChanged: cb, activeColor: c),
        ]),
      );
}