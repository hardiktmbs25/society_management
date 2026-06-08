import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'form_final.dart';

class AddParkingScreen extends StatefulWidget {
  const AddParkingScreen({Key? key}) : super(key: key);

  @override
  State<AddParkingScreen> createState() => _AddParkingScreenState();
}

class _AddParkingScreenState extends State<AddParkingScreen> {
  final _formKey = GlobalKey<FormState>();

  // ── Controllers ─────────────────────────────────────────────
  final _slotNumber    = TextEditingController();
  final _flatNumber    = TextEditingController();
  final _ownerName     = TextEditingController();
  final _ownerPhone    = TextEditingController();
  final _vehicleNumber = TextEditingController();
  final _vehicleMake   = TextEditingController();
  final _vehicleModel  = TextEditingController();
  final _vehicleColour = TextEditingController();
  final _remarks       = TextEditingController();
  final _assignedDate  = TextEditingController();

  // ── Dropdown state ───────────────────────────────────────────────
  String? _tower;
  String? _slotType;
  String? _status;
  String  _vehicleType = 'Car';

  static const _accent = Color(0xFF3498DB);

  // ── Vehicle type options ─────────────────────────────────────────
  static const List<Map<String, dynamic>> _vehicleTypes = [
    {'label': 'Car',     'icon': Icons.directions_car_rounded,        'color': Color(0xFF3498DB)},
    {'label': 'Bike',    'icon': Icons.two_wheeler_rounded,           'color': Color(0xFF27AE60)},
    {'label': 'SUV',     'icon': Icons.directions_car_filled_rounded, 'color': Color(0xFF9B59B6)},
    {'label': 'Visitor', 'icon': Icons.local_taxi_rounded,            'color': Color(0xFFF39C12)},
    {'label': 'EV',      'icon': Icons.electric_car_rounded,          'color': Color(0xFF1ABC9C)},
    {'label': 'Others',  'icon': Icons.commute_rounded,               'color': Color(0xFF95A5A6)},
  ];

  Color get _vColor => _vehicleTypes
      .firstWhere((v) => v['label'] == _vehicleType,
      orElse: () => _vehicleTypes.first)['color'] as Color;

  IconData get _vIcon => _vehicleTypes
      .firstWhere((v) => v['label'] == _vehicleType,
      orElse: () => _vehicleTypes.first)['icon'] as IconData;

  @override
  void dispose() {
    for (final c in [
      _slotNumber, _flatNumber, _ownerName, _ownerPhone,
      _vehicleNumber, _vehicleMake, _vehicleModel,
      _vehicleColour, _remarks, _assignedDate,
    ]) c.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      ok(context, 'Slot ${_slotNumber.text} assigned successfully!',
          const Color(0xFF27AE60));
      Navigator.pop(context);
    }
  }

  // ── Status colour ────────────────────────────────────────────────
  Color _statusColor(String s) {
    switch (s) {
      case 'Available': return const Color(0xFF27AE60);
      case 'Reserved':  return const Color(0xFFF39C12);
      case 'Blocked':   return const Color(0xFFE74C3C);
      default:          return _accent;
    }
  }

  // ── Live preview card ────────────────────────────────────────────
  // Pure layout only — no InputDecoration, no dec()
  Widget _previewCard() {
    final sc = _statusColor(_status ?? 'Occupied');
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _vColor.withOpacity(0.40), width: 2),
        boxShadow: [
          BoxShadow(
              color: _vColor.withOpacity(0.10),
              blurRadius: 12,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Row(children: [
        // Slot badge
        Container(
          width: 66,
          height: 66,
          decoration: BoxDecoration(
            color: _vColor.withOpacity(0.10),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _vColor, width: 2),
          ),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.local_parking_rounded, color: _vColor, size: 22),
            const SizedBox(height: 2),
            Text(
              _slotNumber.text.isEmpty ? '---' : _slotNumber.text,
              style: TextStyle(
                  color: _vColor, fontWeight: FontWeight.bold, fontSize: 11),
            ),
          ]),
        ),
        const SizedBox(width: 14),

        // Details column
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Vehicle type + status pill
            Row(children: [
              Icon(_vIcon, color: _vColor, size: 18),
              const SizedBox(width: 6),
              Text(_vehicleType,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: _vColor)),
              const Spacer(),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: sc.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: sc.withOpacity(0.30)),
                ),
                child: Text(_status ?? 'Occupied',
                    style: TextStyle(
                        color: sc, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ]),
            const SizedBox(height: 6),

            // Flat + owner
            Row(children: [
              Icon(Icons.home_rounded, size: 13, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(
                _flatNumber.text.isEmpty ? 'Flat ---' : 'Flat ${_flatNumber.text}',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              const SizedBox(width: 12),
              Icon(Icons.person_rounded, size: 13, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  _ownerName.text.isEmpty ? 'Owner Name' : _ownerName.text,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ]),

            // Number plate chip
            if (_vehicleNumber.text.isNotEmpty) ...[
              const SizedBox(height: 6),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(6)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.directions_car_rounded,
                      size: 13, color: Colors.grey[700]),
                  const SizedBox(width: 5),
                  Text(_vehicleNumber.text,
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5)),
                ]),
              ),
            ],
          ]),
        ),
      ]),
    );
  }

  // ── 3×2 animated vehicle type grid ──────────────────────────────
  Widget _vehicleGrid() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text('Select Vehicle Type *',
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700])),
      ),
      GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1.31,
        children: _vehicleTypes.map((vt) {
          final isSelected = _vehicleType == vt['label'];
          final c = vt['color'] as Color;
          return GestureDetector(
            onTap: () => setState(() => _vehicleType = vt['label']),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: isSelected ? c.withOpacity(0.12) : Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? c : Colors.grey[200]!,
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: isSelected
                    ? [
                  BoxShadow(
                      color: c.withOpacity(0.15),
                      blurRadius: 8,
                      offset: const Offset(0, 3))
                ]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(vt['icon'] as IconData,
                      color: isSelected ? c : Colors.grey[400], size: 26),
                  const SizedBox(height: 6),
                  Text(vt['label'] as String,
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isSelected ? c : Colors.grey[600])),
                  if (isSelected) ...[
                    const SizedBox(height: 4),
                    Icon(Icons.check_circle_rounded, color: c, size: 14),
                  ],
                ],
              ),
            ),
          );
        }).toList(),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),

      // ── appBar from form_widgets.dart ────────────────────────────
      appBar: appBar(
        'Add Parking Slot',
        colors: const [Color(0xFF3498DB), Color(0xFF1A5276)],
      ),

      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [

            // ── banner from form_widgets.dart ────────────────────
            banner(
              'Assign Parking Slot',
              'Allocate a slot to a flat & vehicle',
              Icons.local_parking_rounded,
              const [Color(0xFF3498DB), Color(0xFF1A5276)],
            ),

            // ── Live preview (pure layout — no dec()) ────────────
            _previewCard(),

            // ── SECTION 1 — Slot Details — uses card ─────────────
            card(
              title: 'Parking Slot Details',
              icon: Icons.local_parking_rounded,
              accent: _accent,
              children: [
                row2(
                  tf(_slotNumber,
                      label: 'Slot Number',
                      hint: 'e.g. P-001',
                      icon: Icons.local_parking_rounded,
                      accent: _accent,
                      req: true,
                      fmt: [UpperCaseTextFormatter()]),
                  dd(
                    label: 'Tower / Zone',
                    hint: 'Select',
                    icon: Icons.business_rounded,
                    accent: _accent,
                    value: _tower,
                    req: true,
                    items: const [
                      'Tower A', 'Tower B', 'Tower C', 'Tower D',
                      'Basement 1', 'Basement 2', 'Open Parking',
                    ],
                    onChanged: (v) => setState(() => _tower = v),
                  ),
                ),
                row2(
                  dd(
                    label: 'Slot Type',
                    hint: 'Select Type',
                    icon: Icons.category_rounded,
                    accent: _accent,
                    value: _slotType,
                    req: true,
                    items: const [
                      'Covered (Basement)',
                      'Open Parking',
                      'Stilt Parking',
                      'Mechanical Stack',
                      'Visitor Slot',
                    ],
                    onChanged: (v) => setState(() => _slotType = v),
                  ),
                  dd(
                    label: 'Status',
                    hint: 'Select',
                    icon: Icons.info_rounded,
                    accent: _accent,
                    value: _status,
                    req: true,
                    items: const [
                      'Occupied', 'Available', 'Reserved', 'Blocked',
                    ],
                    onChanged: (v) => setState(() => _status = v),
                  ),
                ),
              ],
            ),

            // ── SECTION 2 — Vehicle Type grid — uses card ─────────
            card(
              title: 'Vehicle Type',
              icon: Icons.directions_car_rounded,
              accent: _vColor,
              children: [_vehicleGrid()],
            ),

            // ── SECTION 3 — Vehicle Details — uses card ───────────
            card(
              title: 'Vehicle Details',
              icon: Icons.directions_car_filled_rounded,
              accent: _vColor,
              children: [
                tf(_vehicleNumber,
                    label: 'Vehicle Registration Number',
                    hint: 'e.g. MH 01 AB 1234',
                    icon: Icons.pin_rounded,
                    accent: _vColor,
                    req: true,
                    fmt: [UpperCaseTextFormatter()]),
                row2(
                  tf(_vehicleMake,
                      label: 'Make / Brand',
                      hint: 'e.g. Maruti, Honda',
                      icon: Icons.branding_watermark_rounded,
                      accent: _vColor),
                  tf(_vehicleModel,
                      label: 'Model',
                      hint: 'e.g. Swift, Activa',
                      icon: Icons.directions_car_outlined,
                      accent: _vColor),
                ),
                tf(_vehicleColour,
                    label: 'Vehicle Colour',
                    hint: 'e.g. White, Silver',
                    icon: Icons.color_lens_rounded,
                    accent: _vColor),
              ],
            ),

            // ── SECTION 4 — Owner / Flat — uses card ─────────────
            card(
              title: 'Owner / Flat Assignment',
              icon: Icons.person_pin_rounded,
              accent: const Color(0xFF27AE60),
              children: [
                row2(
                  tf(_flatNumber,
                      label: 'Flat Number',
                      hint: 'e.g. A-101',
                      icon: Icons.door_front_door_rounded,
                      accent: const Color(0xFF27AE60),
                      req: true),
                  tf(_ownerName,
                      label: 'Owner / Resident Name',
                      hint: 'Full name',
                      icon: Icons.person_rounded,
                      accent: const Color(0xFF27AE60),
                      req: true),
                ),
                row2(
                  tf(_ownerPhone,
                      label: 'Contact Number',
                      hint: '98765 43210',
                      icon: Icons.phone_rounded,
                      accent: const Color(0xFF27AE60),
                      req: true,
                      kb: TextInputType.phone,
                      fmt: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (v) => (v == null || v.length != 10)
                          ? 'Enter valid 10-digit number'
                          : null),
                  dateFld(_assignedDate, context,
                      label: 'Assigned Date',
                      accent: const Color(0xFF27AE60)),
                ),
              ],
            ),

            // ── SECTION 5 — Remarks — uses card ──────────────────
            card(
              title: 'Additional Information',
              icon: Icons.notes_rounded,
              accent: const Color(0xFFF39C12),
              children: [
                tf(_remarks,
                    label: 'Remarks / Notes',
                    hint: 'Any special instructions or notes...',
                    icon: Icons.notes_rounded,
                    accent: const Color(0xFFF39C12),
                    lines: 3),
              ],
            ),

            // ── actions from form_widgets.dart ───────────────────
            actions(
              context,
              label: 'Assign Slot',
              color: _accent,
              icon: Icons.local_parking_rounded,
              onSave: _save,
            ),
          ]),
        ),
      ),
    );
  }
}

// ── Auto-uppercase formatter (slot numbers & vehicle plates) ─────
class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue old, TextEditingValue next) =>
      next.copyWith(text: next.text.toUpperCase());
}