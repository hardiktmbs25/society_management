import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';

class AddIncomeScreen extends StatefulWidget {
  const AddIncomeScreen({Key? key}) : super(key: key);
  @override
  State<AddIncomeScreen> createState() => _AddIncomeScreenState();
}

class _AddIncomeScreenState extends State<AddIncomeScreen> {
  final _key = GlobalKey<FormState>();

  final _amount      = TextEditingController();
  final _flatNo      = TextEditingController();
  final _transId     = TextEditingController();
  final _description = TextEditingController();
  final _date        = TextEditingController();

  String? _category, _paymentMode, _status, _month;

  static const _accent = Color(0xFF27AE60);

  @override
  void dispose() {
    for (final c in [_amount, _flatNo, _transId, _description, _date]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_key.currentState!.validate()) {
      showSuccess(context, 'Income entry saved!', _accent);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: GradientAppBar('Add Income Entry',
        gradient: const [Color(0xFF27AE60), Color(0xFF1E8449)]),
    body: Form(
      key: _key,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            bannerCard(
              'Record Income',
              'Log maintenance fees, payments & other income',
              Icons.trending_up_rounded,
              const [Color(0xFF27AE60), Color(0xFF1E8449)],
            ),

            // ── Income Details ─────────────────
            SectionCard(
              title: 'Income Details',
              accent: _accent,
              icon: Icons.attach_money_rounded,
              children: [
                row(
                  dropdownField(
                    label: 'Category',
                    hint: 'Select Category',
                    icon: Icons.category_rounded,
                    accent: _accent,
                    value: _category,
                    required: true,
                    items: [
                      'Maintenance Fee',
                      'Parking Charges',
                      'Amenity Booking',
                      'Water Charges',
                      'Electricity Charges',
                      'Late Fee / Penalty',
                      'Event Charges',
                      'Clubhouse Booking',
                      'Other Income',
                    ],
                    onChanged: (v) => setState(() => _category = v),
                  ),
                  dropdownField(
                    label: 'Month',
                    hint: 'Select Month',
                    icon: Icons.calendar_month_rounded,
                    accent: _accent,
                    value: _month,
                    required: true,
                    items: [
                      'January 2026',
                      'February 2026',
                      'March 2026',
                      'April 2026',
                      'May 2026',
                      'June 2026',
                      'July 2026',
                      'August 2026',
                      'September 2026',
                      'October 2026',
                      'November 2026',
                      'December 2026',
                    ],
                    onChanged: (v) => setState(() => _month = v),
                  ),
                ), textField(_amount,
                    label: 'Amount (₹)',
                    hint: 'e.g. 5000',
                    icon: Icons.currency_rupee_rounded,
                    accent: _accent,
                    required: true,
                    keyboard: TextInputType.number,
                    formatters: [
                      FilteringTextInputFormatter.digitsOnly
                    ],
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Amount required';
                      if (int.tryParse(v) == 0) return 'Amount must be > 0';
                      return null;
                    }),
                textField(_flatNo,
                    label: 'Flat Number',
                    hint: 'e.g. A-101',
                    icon: Icons.door_front_door_rounded,
                    accent: _accent,
                    required: true),
                dateField(_date, context,
                    label: 'Received Date',
                    accent: _accent,
                    required: true),
              ],
            ),

            // ── Payment Info ───────────────────
            SectionCard(
              title: 'Payment Information',
              accent: const Color(0xFF3498DB),
              icon: Icons.payment_rounded,
              children: [
                row(
                  dropdownField(
                    label: 'Payment Mode',
                    hint: 'Select Mode',
                    icon: Icons.account_balance_wallet_rounded,
                    accent: const Color(0xFF3498DB),
                    value: _paymentMode,
                    required: true,
                    items: [
                      'Cash',
                      'Online Transfer',
                      'Cheque',
                      'UPI / QR',
                      'NEFT / RTGS',
                      'Credit / Debit Card',
                    ],
                    onChanged: (v) => setState(() => _paymentMode = v),
                  ),
                  dropdownField(
                    label: 'Status',
                    hint: 'Select',
                    icon: Icons.check_circle_rounded,
                    accent: const Color(0xFF3498DB),
                    value: _status,
                    required: true,
                    items: ['Received', 'Pending', 'Overdue'],
                    onChanged: (v) => setState(() => _status = v),
                  ),
                ),
                textField(_transId,
                    label: 'Transaction / Reference ID',
                    hint: 'UPI Ref / Cheque No. (optional)',
                    icon: Icons.receipt_long_rounded,
                    accent: const Color(0xFF3498DB)),
                textField(_description,
                    label: 'Notes / Description',
                    hint: 'Any extra information...',
                    icon: Icons.notes_rounded,
                    accent: const Color(0xFF3498DB),
                    maxLines: 3),
              ],
            ),

            submitRow(context,
                label: 'Save Income',
                color: _accent,
                icon: Icons.save_rounded,
                onSubmit: _save),
          ],
        ),
      ),
    ),
  );
}
