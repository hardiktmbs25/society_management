import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';

class AddFlatScreen extends StatefulWidget {
  const AddFlatScreen({Key? key}) : super(key: key);
  @override
  State<AddFlatScreen> createState() => _AddFlatScreenState();
}

class _AddFlatScreenState extends State<AddFlatScreen> {
  final _key = GlobalKey<FormState>();

  // controllers
  final _flatNo     = TextEditingController();
  final _floor      = TextEditingController();
  final _area       = TextEditingController();
  final _ownerName  = TextEditingController();
  final _ownerPhone = TextEditingController();
  final _ownerEmail = TextEditingController();
  final _tenantName = TextEditingController();
  final _tenantPhone = TextEditingController();
  final _tenantEmail = TextEditingController();
  final _parking    = TextEditingController();
  final _remarks    = TextEditingController();

  String? _tower, _bhk, _status, _occupancy;

  static const _accent = Color(0xFF27AE60);

  @override
  void dispose() {
    for (final c in [_flatNo, _floor, _area, _ownerName, _ownerPhone,
      _ownerEmail, _tenantName, _tenantPhone, _tenantEmail,
      _parking, _remarks]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_key.currentState!.validate()) {
      showSuccess(context, 'Flat added successfully!', _accent);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: GradientAppBar('Add Flat / Unit',
        gradient: const [Color(0xFF27AE60), Color(0xFF1ABC9C)]),
    body: Form(
      key: _key,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            bannerCard(
              'New Flat / Unit',
              'Fill in the details to register a new flat',
              Icons.home_work_rounded,
              const [Color(0xFF27AE60), Color(0xFF1ABC9C)],
            ),

            // ── Flat Info ──────────────────────
            SectionCard(
              title: 'Flat Information',
              accent: _accent,
              icon: Icons.apartment_rounded,
              children: [
                row(
                  textField(_flatNo,
                      label: 'Flat Number',
                      hint: 'e.g. 101',
                      icon: Icons.door_front_door_rounded,
                      accent: _accent,
                      required: true),
                  textField(_floor,
                      label: 'Floor',
                      hint: 'e.g. 3',
                      icon: Icons.stairs_rounded,
                      accent: _accent,
                      required: true,
                      keyboard: TextInputType.number,
                      formatters: [FilteringTextInputFormatter.digitsOnly]),
                ),
                row(
                  dropdownField(
                    label: 'Tower',
                    hint: 'Select Tower',
                    icon: Icons.business_rounded,
                    accent: _accent,
                    value: _tower,
                    required: true,
                    items: ['Tower A', 'Tower B', 'Tower C', 'Tower D'],
                    onChanged: (v) => setState(() => _tower = v),
                  ),
                  dropdownField(
                    label: 'BHK Type',
                    hint: 'Select BHK',
                    icon: Icons.bed_rounded,
                    accent: _accent,
                    value: _bhk,
                    required: true,
                    items: ['1 BHK', '2 BHK', '3 BHK', '4 BHK', '5 BHK'],
                    onChanged: (v) => setState(() => _bhk = v),
                  ),
                ),
                textField(_area,
                    label: 'Carpet Area (sq.ft)',
                    hint: 'e.g. 1200',
                    icon: Icons.square_foot_rounded,
                    accent: _accent,
                    keyboard: TextInputType.number,
                    formatters: [FilteringTextInputFormatter.digitsOnly]),
                row(
                  dropdownField(
                    label: 'Current Status',
                    hint: 'Select Status',
                    icon: Icons.info_rounded,
                    accent: _accent,
                    value: _status,
                    required: true,
                    items: ['Occupied', 'Vacant', 'Rented', 'For Sale'],
                    onChanged: (v) => setState(() => _status = v),
                  ),
                  dropdownField(
                    label: 'Occupancy Type',
                    hint: 'Select',
                    icon: Icons.person_rounded,
                    accent: _accent,
                    value: _occupancy,
                    required: true,
                    items: [
                      'Owner Occupied',
                      'Tenant',
                      'Vacant',
                      'For Sale'
                    ],
                    onChanged: (v) => setState(() => _occupancy = v),
                  ),
                ),
              ],
            ),

            // ── Owner ──────────────────────────
            SectionCard(
              title: 'Owner Details',
              accent: const Color(0xFF3498DB),
              icon: Icons.person_rounded,
              children: [
                textField(_ownerName,
                    label: 'Owner Full Name',
                    hint: 'e.g. Ramesh Sharma',
                    icon: Icons.person_outline_rounded,
                    accent: const Color(0xFF3498DB),
                    required: true),
                row(
                  textField(_ownerPhone,
                      label: 'Phone',
                      hint: '98765 43210',
                      icon: Icons.phone_rounded,
                      accent: const Color(0xFF3498DB),
                      required: true,
                      keyboard: TextInputType.phone,
                      formatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10)
                      ]),
                  textField(_ownerEmail,
                      label: 'Email',
                      hint: 'owner@email.com',
                      icon: Icons.email_rounded,
                      accent: const Color(0xFF3498DB),
                      keyboard: TextInputType.emailAddress),
                ),
              ],
            ),

            // ── Tenant (conditional) ───────────
            if (_occupancy == 'Tenant')
              SectionCard(
                title: 'Tenant Details',
                accent: const Color(0xFF9B59B6),
                icon: Icons.key_rounded,
                children: [
                  textField(_tenantName,
                      label: 'Tenant Full Name',
                      hint: 'e.g. Suresh Patel',
                      icon: Icons.person_outline_rounded,
                      accent: const Color(0xFF9B59B6),
                      required: true),
                  row(
                    textField(_tenantPhone,
                        label: 'Phone',
                        hint: '98765 43210',
                        icon: Icons.phone_rounded,
                        accent: const Color(0xFF9B59B6),
                        required: true,
                        keyboard: TextInputType.phone,
                        formatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10)
                        ]),
                    textField(_tenantEmail,
                        label: 'Email',
                        hint: 'tenant@email.com',
                        icon: Icons.email_rounded,
                        accent: const Color(0xFF9B59B6),
                        keyboard: TextInputType.emailAddress),
                  ),
                ],
              ),

            // ── Extra ──────────────────────────
            SectionCard(
              title: 'Additional Details',
              accent: const Color(0xFFF39C12),
              icon: Icons.more_horiz_rounded,
              children: [
                textField(_parking,
                    label: 'Parking Slot No.',
                    hint: 'e.g. P-001',
                    icon: Icons.local_parking_rounded,
                    accent: const Color(0xFFF39C12)),
                textField(_remarks,
                    label: 'Remarks',
                    hint: 'Any additional notes...',
                    icon: Icons.notes_rounded,
                    accent: const Color(0xFFF39C12),
                    maxLines: 3),
              ],
            ),

            submitRow(context,
                label: 'Add Flat',
                color: _accent,
                icon: Icons.home_work_rounded,
                onSubmit: _save),
          ],
        ),
      ),
    ),
  );
}
