import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({Key? key}) : super(key: key);
  @override
  State<AddEventScreen> createState() => _AddEventState();
}

class _AddEventState extends State<AddEventScreen> {
  final _k = GlobalKey<FormState>();

  final _title     = TextEditingController();
  final _desc      = TextEditingController();
  final _venue     = TextEditingController();
  final _organiser = TextEditingController();
  final _capacity  = TextEditingController();
  final _fee       = TextEditingController();
  final _date      = TextEditingController();
  final _fromTime  = TextEditingController();
  final _toTime    = TextEditingController();
  final _rsvpDate  = TextEditingController();

  String? _type, _status, _audience;
  bool _rsvpRequired = true, _feeRequired = false, _notify = true;

  static const _c = Color(0xFF1ABC9C);

  @override
  void dispose() {
    for (final x in [_title,_desc,_venue,_organiser,_capacity,
      _fee,_date,_fromTime,_toTime,_rsvpDate]) x.dispose();
    super.dispose();
  }

  void _save() {
    if (_k.currentState!.validate()) {
      ok(context, 'Event created successfully!', _c);
      Navigator.pop(context);
    }
  }

  // color by type
  Color get _typeColor {
    switch (_type) {
      case 'Festival / Celebration': return const Color(0xFF9B59B6);
      case 'Sports / Games':         return const Color(0xFF3498DB);
      case 'Cultural Program':       return const Color(0xFFF39C12);
      case 'Workshop / Training':    return const Color(0xFF27AE60);
      default:                       return _c;
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: appBar('Add Event',
        colors: const [Color(0xFF1ABC9C), Color(0xFF148F77)]),
    body: Form(
      key: _k,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          banner('Create Event', 'Schedule society events & activities',
              Icons.event_rounded,
              const [Color(0xFF1ABC9C), Color(0xFF148F77)]),

          // ── Event Info ────────────────────────
          card(title: 'Event Information', icon: Icons.celebration_rounded, accent: _c, children: [
            tf(_title, label: 'Event Title', hint: 'e.g. Holi Celebration 2026',
                icon: Icons.title_rounded, accent: _c, req: true),
            row2(
              dd(label: 'Event Type', hint: 'Select Type', icon: Icons.category_rounded,
                  accent: _c, value: _type, req: true,
                  items: ['Festival / Celebration','Sports / Games','Cultural Program',
                    'Workshop / Training','Society Meeting','Health Camp',
                    'Children Activity','Senior Citizen Event','Others'],
                  onChanged: (v) => setState(() => _type = v)),
              dd(label: 'Status', hint: 'Select', icon: Icons.info_rounded,
                  accent: _c, value: _status, req: true,
                  items: ['Upcoming','Ongoing','Completed','Cancelled'],
                  onChanged: (v) => setState(() => _status = v)),
            ),
            tf(_desc, label: 'Event Description',
                hint: 'Describe the event, activities, highlights...',
                icon: Icons.description_rounded, accent: _c, req: true, lines: 4),
          ]),

          // ── Date & Time ───────────────────────
          card(title: 'Date & Time', icon: Icons.event_available_rounded, accent: const Color(0xFF3498DB), children: [
            dateFld(_date, context, label: 'Event Date', accent: const Color(0xFF3498DB), req: true),
            row2(
              timeFld(_fromTime, context, label: 'Start Time', accent: const Color(0xFF3498DB), req: true),
              timeFld(_toTime, context, label: 'End Time', accent: const Color(0xFF3498DB), req: true),
            ),
          ]),

          // ── Venue & Organiser ─────────────────
          card(title: 'Venue & Organiser', icon: Icons.location_on_rounded, accent: const Color(0xFF9B59B6), children: [
            tf(_venue, label: 'Venue', hint: 'e.g. Society Clubhouse / Garden Area',
                icon: Icons.place_rounded, accent: const Color(0xFF9B59B6), req: true),
            tf(_organiser, label: 'Organised By',
                hint: 'e.g. Society Committee / Cultural Team',
                icon: Icons.group_rounded, accent: const Color(0xFF9B59B6)),
            tf(_capacity, label: 'Max Capacity', hint: 'e.g. 150',
                icon: Icons.people_rounded, accent: const Color(0xFF9B59B6),
                kb: TextInputType.number,
                fmt: [FilteringTextInputFormatter.digitsOnly]),
            dd(label: 'Target Audience', hint: 'Who can attend',
                icon: Icons.person_search_rounded, accent: const Color(0xFF9B59B6),
                value: _audience,
                items: ['All Residents','Owners Only','Children Only',
                  'Senior Citizens','Members Only','Open to All'],
                onChanged: (v) => setState(() => _audience = v)),
          ]),

          // ── RSVP & Fee ────────────────────────
          card(title: 'Registration & Fee', icon: Icons.how_to_reg_rounded, accent: const Color(0xFFF39C12), children: [
            _boolRow('RSVP / Registration Required', Icons.how_to_reg_rounded,
                const Color(0xFFF39C12), _rsvpRequired, (v) => setState(() => _rsvpRequired = v)),
            if (_rsvpRequired) ...[
              const SizedBox(height: 10),
              dateFld(_rsvpDate, context,
                  label: 'Registration Deadline', accent: const Color(0xFFF39C12)),
            ],
            const SizedBox(height: 6),
            _boolRow('Entry Fee / Paid Event', Icons.currency_rupee_rounded,
                const Color(0xFF27AE60), _feeRequired, (v) => setState(() => _feeRequired = v)),
            if (_feeRequired) ...[
              const SizedBox(height: 10),
              tf(_fee, label: 'Entry Fee (₹)', hint: 'e.g. 200',
                  icon: Icons.currency_rupee_rounded, accent: const Color(0xFF27AE60),
                  kb: TextInputType.number,
                  fmt: [FilteringTextInputFormatter.digitsOnly]),
            ],
          ]),

          // ── Media ─────────────────────────────
          card(title: 'Event Banner / Media', icon: Icons.image_rounded, accent: _c, children: [
            attachTile(
              label: 'Upload Event Banner',
              sub: 'JPG, PNG — recommended 1200×600 px',
              icon: Icons.add_photo_alternate_rounded,
              accent: _c,
              onTap: () {},
            ),
            _boolRow('Send Notification to All Residents',
                Icons.notifications_active_rounded, _c, _notify,
                    (v) => setState(() => _notify = v)),
          ]),

          actions(context, label: 'Create Event', color: _c,
              icon: Icons.event_available_rounded, onSave: _save),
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
