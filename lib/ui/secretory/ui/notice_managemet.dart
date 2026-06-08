import 'package:flutter/material.dart';
import '../../form/form_final.dart';

class NoticeManagementScreen extends StatefulWidget {
  const NoticeManagementScreen({Key? key}) : super(key: key);
  @override
  State<NoticeManagementScreen> createState() =>
      _NoticeManagementScreenState();
}

class _NoticeManagementScreenState extends State<NoticeManagementScreen> {
  static const _notices = [
    {
      'title':    'Water Supply Shutdown',
      'date':     '20 Jan 2026',
      'audience': 'All Residents',
      'priority': 'High',
      'status':   'Published',
      'icon':     Icons.water_drop_rounded,
      'color':    kBlue,
      'preview':  'Water supply will be suspended on 20th Jan from 10 AM to 4 PM for maintenance.',
    },
    {
      'title':    'Annual General Meeting',
      'date':     '25 Jan 2026',
      'audience': 'Owners Only',
      'priority': 'Medium',
      'status':   'Scheduled',
      'icon':     Icons.event_rounded,
      'color':    kPurple,
      'preview':  'AGM scheduled at the clubhouse at 6 PM. All owners are requested to attend.',
    },
    {
      'title':    'Holi Celebration 2026',
      'date':     '14 Mar 2026',
      'audience': 'All Residents',
      'priority': 'Low',
      'status':   'Draft',
      'icon':     Icons.celebration_rounded,
      'color':    kOrange,
      'preview':  'Society Holi event at garden area. Music, food, and colours — all residents welcome!',
    },
    {
      'title':    'Parking Rule Update',
      'date':     '10 Jan 2026',
      'audience': 'All Residents',
      'priority': 'High',
      'status':   'Published',
      'icon':     Icons.local_parking_rounded,
      'color':    kRed,
      'preview':  'No parking beyond yellow line. Violating vehicles will be towed at owner cost.',
    },
    {
      'title':    'Gym Timings Revised',
      'date':     '5 Jan 2026',
      'audience': 'Members Only',
      'priority': 'Low',
      'status':   'Published',
      'icon':     Icons.fitness_center_rounded,
      'color':    kGreen,
      'preview':  'Gymnasium hours changed to 5 AM–10 PM. Members must carry their ID cards.',
    },
  ];

  Color _statusColor(String s) {
    switch (s) {
      case 'Published': return kGreen;
      case 'Scheduled': return kBlue;
      default:          return kTextLight;
    }
  }

  Color _priorityColor(String p) {
    switch (p) {
      case 'High':   return kRed;
      case 'Medium': return kOrange;
      default:       return kGreen;
    }
  }

  void _showCreateNotice(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => const _CreateNoticeSheet(),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: kBg,
    appBar: AppBar(
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kBlue, Color(0xFF3D566E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      title: const Text('Notice Board',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold)),
      iconTheme: const IconThemeData(color: Colors.white),
      elevation: 0,
      actions: [
        IconButton(
            icon: const Icon(Icons.filter_alt_rounded,
                color: Colors.white),
            onPressed: () {}),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => _showCreateNotice(context),
      backgroundColor: kBlue,
      icon: const Icon(Icons.add_rounded, color: Colors.white),
      label: const Text('Create Notice',
          style: TextStyle(color: Colors.white,
              fontWeight: FontWeight.bold)),
    ),
    body: ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: _notices.length,
      itemBuilder: (_, i) {
        final n = _notices[i];
        final c = n['color'] as Color;
        final sc = _statusColor(n['status'] as String);
        final pc = _priorityColor(n['priority'] as String);
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: kCardDec(border: c.withOpacity(0.25)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header strip
              Container(
                height: 5,
                decoration: BoxDecoration(
                  color: c,
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(15)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: c.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(10)),
                        child: Icon(n['icon'] as IconData,
                            color: c, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(n['title'] as String,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: kTextDark)),
                      ),
                      kBadge(n['status'] as String,
                          sc.withOpacity(0.12), sc),
                    ]),
                    const SizedBox(height: 10),
                    Text(n['preview'] as String,
                        style: const TextStyle(
                            fontSize: 12, color: kTextLight, height: 1.5),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 12),
                    Row(children: [
                      const Icon(Icons.calendar_today_rounded,
                          size: 13, color: kTextLight),
                      const SizedBox(width: 4),
                      Text(n['date'] as String,
                          style: const TextStyle(
                              fontSize: 11, color: kTextLight)),
                      const SizedBox(width: 14),
                      const Icon(Icons.people_rounded,
                          size: 13, color: kTextLight),
                      const SizedBox(width: 4),
                      Text(n['audience'] as String,
                          style: const TextStyle(
                              fontSize: 11, color: kTextLight)),
                      const Spacer(),
                      kBadge(n['priority'] as String,
                          pc.withOpacity(0.12), pc),
                    ]),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.edit_rounded, size: 15),
                          label: const Text('Edit'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: c,
                            side: BorderSide(color: c.withOpacity(0.50)),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            padding:
                            const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.send_rounded, size: 15),
                          label: const Text('Send Again'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: c,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            padding:
                            const EdgeInsets.symmetric(vertical: 8),
                          ),
                        ),
                      ),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

// ── Create Notice Bottom Sheet ────────────────────────────────────
class _CreateNoticeSheet extends StatefulWidget {
  const _CreateNoticeSheet();
  @override
  State<_CreateNoticeSheet> createState() => _CreateNoticeSheetState();
}

class _CreateNoticeSheetState extends State<_CreateNoticeSheet> {
  bool _sendNotif = true;
  String? _visibility = 'All Residents';
  final _titleCtrl = TextEditingController();
  final _descCtrl  = TextEditingController();
  final _dateCtrl  = TextEditingController();

  InputDecoration _dec(String label, IconData icon) => InputDecoration(
    labelText: label,
    labelStyle: const TextStyle(color: kTextLight, fontSize: 13),
    prefixIcon: Icon(icon, color: kBlue, size: 20),
    filled: true,
    fillColor: const Color(0xFFF8FAFB),
    contentPadding:
    const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kBorder)),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kBorder)),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: kBlue, width: 1.8)),
    floatingLabelBehavior: FloatingLabelBehavior.always,
  );

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(
        left: 20, right: 20, top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24),
    child: SingleChildScrollView(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 40, height: 4,
            decoration: BoxDecoration(color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 16),
        Row(children: [
          const Text('Create Notice',
              style: TextStyle(fontSize: 17,
                  fontWeight: FontWeight.bold, color: kTextDark)),
          const Spacer(),
          IconButton(icon: const Icon(Icons.close_rounded),
              onPressed: () => Navigator.pop(context)),
        ]),
        const SizedBox(height: 14),
        TextFormField(controller: _titleCtrl,
            decoration: _dec('Notice Title *', Icons.title_rounded)),
        const SizedBox(height: 12),
        TextFormField(
            controller: _descCtrl, maxLines: 4,
            decoration: _dec('Description *', Icons.description_rounded)),
        const SizedBox(height: 12),
        // Visibility dropdown
        DropdownButtonFormField<String>(
          value: _visibility,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          decoration: _dec('Visibility', Icons.people_rounded),
          items: const ['All Residents', 'Owners Only',
            'Tenants Only', 'Committee']
              .map((e) => DropdownMenuItem(
              value: e, child: Text(e)))
              .toList(),
          onChanged: (v) => setState(() => _visibility = v),
        ),
        const SizedBox(height: 12),
        // Date picker
        GestureDetector(
          onTap: () async {
            final d = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2100),
                builder: (c, child) => Theme(
                    data: Theme.of(c).copyWith(
                        colorScheme: const ColorScheme.light(
                            primary: kBlue)),
                    child: child!));
            if (d != null) {
              _dateCtrl.text =
              '${d.day.toString().padLeft(2,'0')}/${d.month.toString().padLeft(2,'0')}/${d.year}';
              setState(() {});
            }
          },
          child: AbsorbPointer(
            child: TextFormField(
              controller: _dateCtrl,
              decoration: _dec('Schedule Date', Icons.calendar_today_rounded)
                  .copyWith(
                  suffixIcon: const Icon(Icons.edit_calendar_rounded,
                      color: kBlue, size: 18)),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Attachment button
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kBlue.withOpacity(0.06),
              border: Border.all(color: kBlue.withOpacity(0.30),
                  style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(children: [
              const Icon(Icons.attach_file_rounded,
                  color: kBlue, size: 22),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Attach Document',
                        style: TextStyle(color: kBlue,
                            fontWeight: FontWeight.w600, fontSize: 13)),
                    Text('PDF, DOCX, JPG — max 5 MB',
                        style: TextStyle(color: kTextLight, fontSize: 11)),
                  ],
                ),
              ),
              const Icon(Icons.add_circle_outline_rounded, color: kBlue),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        // Notification switch
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: _sendNotif
                ? kBlue.withOpacity(0.06)
                : Colors.grey[50],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: _sendNotif
                    ? kBlue.withOpacity(0.25)
                    : kBorder),
          ),
          child: Row(children: [
            Icon(Icons.notifications_active_rounded,
                color: _sendNotif ? kBlue : kTextLight, size: 20),
            const SizedBox(width: 10),
            const Expanded(
              child: Text('Send Push Notification',
                  style: TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 13)),
            ),
            Switch(
                value: _sendNotif,
                activeColor: kBlue,
                onChanged: (v) => setState(() => _sendNotif = v)),
          ]),
        ),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey[300]!),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Cancel',
                  style: TextStyle(color: kTextLight)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.send_rounded,
                  size: 18, color: Colors.white),
              label: const Text('Publish Notice',
                  style: TextStyle(color: Colors.white,
                      fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: kBlue,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ]),
      ]),
    ),
  );
}