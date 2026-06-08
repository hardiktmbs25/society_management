import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';

class AddVendorScreen extends StatefulWidget {
  const AddVendorScreen({Key? key}) : super(key: key);
  @override
  State<AddVendorScreen> createState() => _AddVendorState();
}

class _AddVendorState extends State<AddVendorScreen> {
  final _k = GlobalKey<FormState>();

  final _name    = TextEditingController();
  final _company = TextEditingController();
  final _phone   = TextEditingController();
  final _altPhone= TextEditingController();
  final _email   = TextEditingController();
  final _address = TextEditingController();
  final _gst     = TextEditingController();
  final _desc    = TextEditingController();
  final _charge  = TextEditingController();
  final _joined  = TextEditingController();

  String? _category, _status;
  double _rating = 4.0;

  static const _c = Color(0xFF9B59B6);

  @override
  void dispose() {
    for (final x in [_name,_company,_phone,_altPhone,_email,
      _address,_gst,_desc,_charge,_joined]) x.dispose();
    super.dispose();
  }

  void _save() {
    if (_k.currentState!.validate()) {
      ok(context, 'Vendor added successfully!', _c);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: appBar('Add Vendor',
        colors: const [Color(0xFF9B59B6), Color(0xFF6C3483)]),
    body: Form(
      key: _k,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          banner('New Vendor', 'Register a service provider',
              Icons.store_rounded,
              const [Color(0xFF9B59B6), Color(0xFF6C3483)]),

          // ── Company ──────────────────────────
          card(title: 'Vendor Information', icon: Icons.store_rounded, accent: _c, children: [
            tf(_name, label: 'Contact Person Name', hint: 'e.g. Ramesh Gupta', icon: Icons.person_rounded, accent: _c, req: true),
            tf(_company, label: 'Company / Business Name', hint: 'e.g. Gupta Electricals', icon: Icons.business_rounded, accent: _c, req: true),
            dd(label: 'Service Category', hint: 'Select Category', icon: Icons.category_rounded,
                accent: _c, value: _category, req: true,
                items: ['Plumbing','Electrical','Cleaning & Housekeeping',
                  'Security Services','Painting','Carpentry',
                  'Pest Control','Gardening & Landscaping',
                  'Lift Maintenance','CCTV & Security Systems',
                  'Intercom Services','Others'],
                onChanged: (v) => setState(() => _category = v)),
            row2(
              dd(label: 'Status', hint: 'Select', icon: Icons.verified_rounded,
                  accent: _c, value: _status, req: true,
                  items: ['Active','Pending Approval','Inactive'],
                  onChanged: (v) => setState(() => _status = v)),
              dateFld(_joined, context, label: 'Empanelled Date', accent: _c),
            ),
          ]),

          // ── Contact ───────────────────────────
          card(title: 'Contact Details', icon: Icons.contact_phone_rounded, accent: const Color(0xFF3498DB), children: [
            row2(
              tf(_phone, label: 'Primary Phone', hint: '98765 43210', icon: Icons.phone_rounded,
                  accent: const Color(0xFF3498DB), req: true, kb: TextInputType.phone,
                  fmt: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
                  validator: (v) => (v==null||v.length!=10) ? 'Enter valid 10-digit number' : null),
              tf(_altPhone, label: 'Alt. Phone', hint: '98765 43211', icon: Icons.phone_outlined,
                  accent: const Color(0xFF3498DB), kb: TextInputType.phone,
                  fmt: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)]),
            ),
            tf(_email, label: 'Email Address', hint: 'vendor@email.com',
                icon: Icons.email_rounded, accent: const Color(0xFF3498DB),
                kb: TextInputType.emailAddress,
                validator: (v) => (v!=null && v.isNotEmpty && !v.contains('@')) ? 'Enter valid email' : null),
            tf(_address, label: 'Business Address', hint: 'Full address',
                icon: Icons.location_on_rounded, accent: const Color(0xFF3498DB), lines: 2),
          ]),

          // ── Professional ──────────────────────
          card(title: 'Professional Details', icon: Icons.workspace_premium_rounded, accent: const Color(0xFF27AE60), children: [
            tf(_gst, label: 'GST Number', hint: 'e.g. 27ABCDE1234F1ZX (optional)',
                icon: Icons.receipt_long_rounded, accent: const Color(0xFF27AE60)),
            tf(_charge, label: 'Service Charge / Rate',
                hint: 'e.g. ₹500/visit or ₹15000/month',
                icon: Icons.currency_rupee_rounded, accent: const Color(0xFF27AE60)),

            // ── Rating Slider ──────────────────
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(Icons.star_rounded, color: const Color(0xFFF39C12), size: 18),
                  const SizedBox(width: 6),
                  Text('Initial Rating  ${_rating.toStringAsFixed(1)}',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF2C3E50))),
                ]),
                Slider(
                  value: _rating,
                  min: 1.0, max: 5.0, divisions: 8,
                  activeColor: const Color(0xFFF39C12),
                  onChanged: (v) => setState(() => _rating = v),
                ),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('1.0 Poor', style: TextStyle(fontSize: 10, color: Colors.grey[500])),
                  Text('5.0 Excellent', style: TextStyle(fontSize: 10, color: Colors.grey[500])),
                ]),
              ]),
            ),

            tf(_desc, label: 'Description / Scope of Work',
                hint: 'Describe services provided...',
                icon: Icons.notes_rounded, accent: const Color(0xFF27AE60), lines: 3),

            attachTile(
              label: 'Upload Documents',
              sub: 'License, PAN, GST certificate, Insurance',
              icon: Icons.upload_file_rounded,
              accent: const Color(0xFF27AE60),
              onTap: () {},
            ),
          ]),

          actions(context, label: 'Add Vendor', color: _c,
              icon: Icons.store_rounded, onSave: _save),
        ]),
      ),
    ),
  );
}