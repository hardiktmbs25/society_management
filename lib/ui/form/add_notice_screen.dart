import 'package:flutter/material.dart';

import 'form_final.dart';

class AddNoticeScreen extends StatefulWidget {
  const AddNoticeScreen({Key? key}) : super(key: key);
  @override
  State<AddNoticeScreen> createState() => _AddNoticeState();
}

class _AddNoticeState extends State<AddNoticeScreen> {
  final _k = GlobalKey<FormState>();

  final _title   = TextEditingController();
  final _body    = TextEditingController();
  final _date    = TextEditingController();
  final _expiry  = TextEditingController();

  String? _category, _audience, _priority;
  bool _pinned = false, _notify = true, _attach = false;

  static const _c = Color(0xFF3498DB);

  @override
  void dispose() {
    for (final x in [_title,_body,_date,_expiry]) x.dispose();
    super.dispose();
  }

  void _save() {
    if (_k.currentState!.validate()) {
      ok(context, 'Notice published successfully!', _c);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: appBar('Add Notice',
        colors: const [Color(0xFF3498DB), Color(0xFF1A5276)]),
    body: Form(
      key: _k,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          banner('Post Notice', 'Broadcast announcements to residents',
              Icons.campaign_rounded,
              const [Color(0xFF3498DB), Color(0xFF1A5276)]),

          // ── Notice Content ────────────────────
          card(title: 'Notice Content', icon: Icons.article_rounded, accent: _c, children: [
            tf(_title, label: 'Notice Title', hint: 'e.g. Annual General Body Meeting',
                icon: Icons.title_rounded, accent: _c, req: true),
            tf(_body, label: 'Notice Body', hint: 'Enter the full notice content here...',
                icon: Icons.description_rounded, accent: _c, req: true, lines: 6),
            row2(
              dd(label: 'Category', hint: 'Select Type', icon: Icons.label_rounded,
                  accent: _c, value: _category, req: true,
                  items: ['Important / Urgent','General Announcement',
                    'Event / Celebration','Maintenance Work',
                    'Rule / Bylaw Update','Water / Electricity Shutdown',
                    'Meeting Notice','Festive Greetings','Others'],
                  onChanged: (v) => setState(() => _category = v)),
              dd(label: 'Priority', hint: 'Select', icon: Icons.priority_high_rounded,
                  accent: _c, value: _priority, req: true,
                  items: ['High','Medium','Low'],
                  onChanged: (v) => setState(() => _priority = v)),
            ),
          ]),

          // ── Audience & Schedule ───────────────
          card(title: 'Audience & Schedule', icon: Icons.schedule_send_rounded, accent: const Color(0xFF27AE60), children: [
            dd(label: 'Target Audience', hint: 'Who should see this?',
                icon: Icons.people_rounded, accent: const Color(0xFF27AE60),
                value: _audience, req: true,
                items: ['All Residents','Owners Only','Tenants Only',
                  'Committee Members','All Members','Specific Tower'],
                onChanged: (v) => setState(() => _audience = v)),
            row2(
              dateFld(_date, context, label: 'Post Date', accent: const Color(0xFF27AE60), req: true),
              dateFld(_expiry, context, label: 'Expiry Date (opt)', accent: const Color(0xFF27AE60)),
            ),
          ]),

          // ── Options ───────────────────────────
          card(title: 'Display Options', icon: Icons.tune_rounded, accent: const Color(0xFFF39C12), children: [
            _switchTile('Pin to Top', 'Always show this notice first',
                Icons.push_pin_rounded, const Color(0xFFF39C12), _pinned,
                    (v) => setState(() => _pinned = v)),
            const SizedBox(height: 4),
            _switchTile('Send Push Notification', 'Notify residents on app',
                Icons.notifications_active_rounded, _c, _notify,
                    (v) => setState(() => _notify = v)),
            const SizedBox(height: 4),
            _switchTile('Attach Document', 'Add PDF / image attachment',
                Icons.attach_file_rounded, const Color(0xFF9B59B6), _attach,
                    (v) => setState(() => _attach = v)),
            if (_attach) ...[
              const SizedBox(height: 10),
              attachTile(
                label: 'Upload Attachment',
                sub: 'PDF, DOCX, JPG — max 5 MB',
                icon: Icons.upload_file_rounded,
                accent: const Color(0xFF9B59B6),
                onTap: () {},
              ),
            ],
          ]),

          actions(context, label: 'Publish Notice', color: _c,
              icon: Icons.send_rounded, onSave: _save),
        ]),
      ),
    ),
  );

  Widget _switchTile(String label, String sub, IconData icon, Color c,
      bool val, ValueChanged<bool> onChange) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
            color: val ? c.withOpacity(0.07) : Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: val ? c.withOpacity(0.25) : Colors.grey[200]!)),
        child: Row(
          children: [
            Icon(icon, color: val ? c : Colors.grey[400], size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                Text(sub, style: TextStyle(fontSize: 11, color: Colors.grey[500])),
              ]),
            ),
            Switch(value: val, onChanged: onChange, activeColor: c),
          ],
        ),
      );
}
