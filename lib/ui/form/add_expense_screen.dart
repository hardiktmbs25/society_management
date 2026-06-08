import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'form_final.dart';
class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({Key? key}) : super(key: key);
  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _key = GlobalKey<FormState>();

  final _amount      = TextEditingController();
  final _vendor      = TextEditingController();
  final _invoiceNo   = TextEditingController();
  final _description = TextEditingController();
  final _date        = TextEditingController();
  final _paidTo      = TextEditingController();

  String? _category, _paymentMode, _status, _month;

  static const _accent = Color(0xFFE74C3C);

  @override
  void dispose() {
    for (final c in [_amount, _vendor, _invoiceNo, _description,
      _date, _paidTo]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (_key.currentState!.validate()) {
      showSuccess(context, 'Expense recorded successfully!', _accent);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFF4F6F9),
    appBar: GradientAppBar('Add Expense Entry',
        gradient: const [Color(0xFFE74C3C), Color(0xFFC0392B)]),
    body: Form(
      key: _key,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            bannerCard(
              'Record Expense',
              'Log bills, salaries & maintenance costs',
              Icons.trending_down_rounded,
              const [Color(0xFFE74C3C), Color(0xFFC0392B)],
            ),

            // ── Expense Details ────────────────
            SectionCard(
              title: 'Expense Details',
              accent: _accent,
              icon: Icons.money_off_rounded,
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
                      'Staff Salary',
                      'Electricity Bill',
                      'Water Bill',
                      'Gas / Fuel',
                      'Cleaning Supplies',
                      'Maintenance & Repair',
                      'Security Services',
                      'Pest Control',
                      'Gardening & Landscaping',
                      'Lift Maintenance',
                      'Insurance Premium',
                      'Admin & Stationary',
                      'Event Expenses',
                      'Others',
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
                ),
                textField(_amount,
                    label: 'Amount (₹)',
                    hint: 'e.g. 15000',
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
                dateField(_date, context,
                    label: 'Expense Date',
                    accent: _accent,
                    required: true),
              ],
            ),

            // ── Vendor Details ─────────────────
            SectionCard(
              title: 'Vendor / Payee Details',
              accent: const Color(0xFF9B59B6),
              icon: Icons.store_rounded,
              children: [
                textField(_vendor,
                    label: 'Vendor / Company Name',
                    hint: 'e.g. Ravi Electricals Pvt. Ltd.',
                    icon: Icons.business_rounded,
                    accent: const Color(0xFF9B59B6),
                    required: true),
                textField(_paidTo,
                    label: 'Paid To (Person)',
                    hint: 'e.g. Ravi Kumar',
                    icon: Icons.person_rounded,
                    accent: const Color(0xFF9B59B6)),
              ],
            ),

            // ── Payment Info ───────────────────
            SectionCard(
              title: 'Payment Information',
              accent: const Color(0xFF3498DB),
              icon: Icons.receipt_long_rounded,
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
                    items: ['Paid', 'Pending', 'Approved'],
                    onChanged: (v) => setState(() => _status = v),
                  ),
                ),
                textField(_invoiceNo,
                    label: 'Invoice / Bill Number',
                    hint: 'e.g. INV-2026-001 (optional)',
                    icon: Icons.receipt_rounded,
                    accent: const Color(0xFF3498DB)),
                textField(_description,
                    label: 'Description / Notes',
                    hint: 'Details about this expense...',
                    icon: Icons.notes_rounded,
                    accent: const Color(0xFF3498DB),
                    maxLines: 3),
              ],
            ),

            submitRow(context,
                label: 'Record Expense',
                color: _accent,
                icon: Icons.save_rounded,
                onSubmit: _save),
          ],
        ),
      ),
    ),
  );
}



