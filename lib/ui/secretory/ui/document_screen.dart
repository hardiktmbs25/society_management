import 'package:flutter/material.dart';
import '../../form/form_final.dart';

class DocumentsScreenSecretory extends StatefulWidget {
  const DocumentsScreenSecretory({Key? key}) : super(key: key);
  @override
  State<DocumentsScreenSecretory> createState() => _DocumentsScreenSecretoryState();
}

class _DocumentsScreenSecretoryState extends State<DocumentsScreenSecretory> {
  String _category = 'All';

  static const _categories = [
    'All', 'Legal', 'Financial', 'Maintenance', 'Minutes', 'Others'
  ];

  static const _documents = [
    {'name': 'Society Registration Certificate.pdf', 'cat': 'Legal',       'date': '15 Jan 2026', 'size': '2.3 MB', 'icon': Icons.gavel_rounded,             'color': kPurple},
    {'name': 'Annual Budget 2025-26.xlsx',           'cat': 'Financial',   'date': '1 Jan 2026',  'size': '1.1 MB', 'icon': Icons.table_chart_rounded,       'color': kGreen},
    {'name': 'Lift Maintenance Report.pdf',          'cat': 'Maintenance', 'date': '10 Dec 2025', 'size': '0.8 MB', 'icon': Icons.engineering_rounded,       'color': kOrange},
    {'name': 'AGM Minutes Nov 2025.docx',            'cat': 'Minutes',     'date': '30 Nov 2025', 'size': '0.5 MB', 'icon': Icons.description_rounded,       'color': kBlue},
    {'name': 'Water Tank Cleaning Contract.pdf',     'cat': 'Maintenance', 'date': '15 Nov 2025', 'size': '1.5 MB', 'icon': Icons.water_drop_rounded,        'color': kTeal},
    {'name': 'Insurance Policy 2025.pdf',            'cat': 'Legal',       'date': '1 Oct 2025',  'size': '3.2 MB', 'icon': Icons.shield_rounded,            'color': kRed},
    {'name': 'Income Tax Return 2024.pdf',           'cat': 'Financial',   'date': '31 Jul 2025', 'size': '0.9 MB', 'icon': Icons.receipt_long_rounded,      'color': kGreen},
    {'name': 'CCTV Upgrade Proposal.docx',           'cat': 'Others',      'date': '20 Jun 2025', 'size': '0.4 MB', 'icon': Icons.videocam_rounded,          'color': kPrimary},
  ];

  List<Map<String, dynamic>> get _filtered {
    if (_category == 'All') return _documents;
    return _documents.where((d) => d['cat'] == _category).toList();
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
      title: const Text('Documents',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold)),
      iconTheme: const IconThemeData(color: Colors.white),
      elevation: 0,
      actions: [
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.upload_file_rounded,
              size: 16, color: Colors.white),
          label: const Text('Upload',
              style: TextStyle(color: Colors.white,
                  fontSize: 13, fontWeight: FontWeight.bold)),
          style: ElevatedButton.styleFrom(
            backgroundColor: kBlue,
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 8),
          ),
        ),
        const SizedBox(width: 12),
      ],
    ),
    body: Column(children: [
      // ── Category filter chips ────────────────────────────
      Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [kBlue, Color(0xFF3D566E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.only(
            left: 16, right: 16, bottom: 16),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _categories.map((c) {
              final sel = _category == c;
              return GestureDetector(
                onTap: () => setState(() => _category = c),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: sel ? kBlue : Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: sel
                            ? kBlue
                            : Colors.white.withOpacity(0.25)),
                  ),
                  child: Text(c,
                      style: TextStyle(
                          color: sel ? Colors.white : Colors.white70,
                          fontWeight: sel
                              ? FontWeight.bold
                              : FontWeight.normal,
                          fontSize: 12)),
                ),
              );
            }).toList(),
          ),
        ),
      ),

      // ── Stats row ─────────────────────────────────────────
      Container(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          _statChip('Total', '${_documents.length}',
              Icons.folder_rounded, kBlue),
          const SizedBox(width: 10),
          _statChip('This Month', '3',
              Icons.calendar_month_rounded, kGreen),
          const SizedBox(width: 10),
          _statChip('Storage', '11.7 MB',
              Icons.storage_rounded, kOrange),
        ]),
      ),

      // ── Document list ──────────────────────────────────────
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _filtered.length,
          itemBuilder: (_, i) {
            final d = _filtered[i];
            final c = d['color'] as Color;
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: kCardDec(),
              child: ListTile(
                contentPadding: const EdgeInsets.all(15),
                leading: Container(
                  width: 36,
                  height: 46,
                  decoration: BoxDecoration(
                      color: c.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(d['icon'] as IconData,
                      color: c, size: 24),
                ),
                title: Text(d['name'] as String,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: kTextDark),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        kBadge(d['cat'] as String,
                            c.withOpacity(0.10), c),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today_rounded,
                                size: 11, color: kTextLight),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                "${d['date']} • ${d['size']}",
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: kTextLight),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(
                    icon: const Icon(Icons.share_rounded,
                        color: kTextLight, size: 20),
                    onPressed: () {},
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: kBlue.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.download_rounded,
                          color: kBlue, size: 20),
                      onPressed: () {},
                    ),
                  ),
                ]),
              ),
            );
          },
        ),
      ),
    ]),
  );

  Widget _statChip(String label, String value, IconData icon, Color c) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8, offset: const Offset(0, 2))
            ],
          ),
          child: Row(children: [
            Icon(icon, color: c, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: c)),
                  Text(label,
                      style: const TextStyle(
                          fontSize: 10, color: kTextLight)),
                ],
              ),
            ),
          ]),
        ),
      );
}