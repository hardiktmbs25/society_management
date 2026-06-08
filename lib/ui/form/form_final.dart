import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GradientAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Color> gradient;

  const GradientAppBar(this.title, {required this.gradient});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    title: Text(title,
        style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18)),
    elevation: 0,
    iconTheme: const IconThemeData(color: Colors.white),
    flexibleSpace: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
      ),
    ),
  );
}

class SectionCard extends StatelessWidget {
  final String title;
  final Color accent;
  final IconData icon;
  final List<Widget> children;

  const SectionCard({
    required this.title,
    required this.accent,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4)),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Container(
          padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: accent.withOpacity(0.08),
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: accent.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: accent, size: 18),
              ),
              const SizedBox(width: 10),
              Text(title,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: accent)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children),
        ),
      ],
    ),
  );
}

InputDecoration inputDecoration(
    String label, String hint, IconData icon, Color accent,
    {bool required = false, Widget? suffix}) {
  return InputDecoration(
    labelText: required ? '$label *' : label,
    labelStyle: TextStyle(
        color: Colors.grey[600], fontSize: 13, fontWeight: FontWeight.w500),
    hintText: hint,
    hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
    prefixIcon: Icon(icon, color: accent, size: 20),
    suffixIcon: suffix,
    filled: true,
    fillColor: const Color(0xFFF8F9FA),
    contentPadding:
    const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
    border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFDDE3EC))),
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFDDE3EC))),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: accent, width: 1.8)),
    errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide:
        const BorderSide(color: Color(0xFFE74C3C), width: 1.5)),
    focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide:
        const BorderSide(color: Color(0xFFE74C3C), width: 1.8)),
    errorStyle: const TextStyle(fontSize: 11),
    floatingLabelBehavior: FloatingLabelBehavior.always,
  );
}

Widget row(Widget a, Widget b) => Row(
  children: [
    Expanded(child: a),
    const SizedBox(width: 12),
    Expanded(child: b),
  ],
);

Widget textField(
    TextEditingController ctrl, {
      required String label,
      required String hint,
      required IconData icon,
      required Color accent,
      bool required = false,
      TextInputType keyboard = TextInputType.text,
      int maxLines = 1,
      List<TextInputFormatter>? formatters,
      String? Function(String?)? validator,
    }) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: ctrl,
        keyboardType: keyboard,
        maxLines: maxLines,
        inputFormatters: formatters,
        decoration: inputDecoration(label, hint, icon, accent,
            required: required),
        validator: validator ??
            (required
                ? (v) =>
            (v == null || v.trim().isEmpty)
                ? '$label is required'
                : null
                : null),
      ),
    );

Widget dropdownField({
  required String label,
  required String hint,
  required IconData icon,
  required Color accent,
  required List<String> items,
  required String? value,
  required ValueChanged<String?> onChanged,
  bool required = false,
}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: value,
        isExpanded: true,
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        decoration: inputDecoration(label, hint, icon, accent,
            required: required),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 14))))
            .toList(),
        onChanged: onChanged,
        validator: required
            ? (v) => v == null ? '$label is required' : null
            : null,
      ),
    );

Widget dateField(
    TextEditingController ctrl,
    BuildContext context, {
      required String label,
      required Color accent,
      bool required = false,
      DateTime? firstDate,
      DateTime? lastDate,
    }) {
  Future<void> pick() async {
    final d = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: firstDate ?? DateTime(2000),
      lastDate: lastDate ?? DateTime(2100),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: ColorScheme.light(primary: accent),
        ),
        child: child!,
      ),
    );
    if (d != null) {
      ctrl.text =
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
    }
  }

  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextFormField(
      controller: ctrl,
      readOnly: true,
      onTap: pick,
      decoration: inputDecoration(label, 'DD / MM / YYYY',
          Icons.calendar_today_rounded, accent,
          required: required)
          .copyWith(
        suffixIcon: Icon(Icons.edit_calendar_rounded,
            color: accent.withOpacity(0.6), size: 18),
      ),
      validator: required
          ? (v) =>
      (v == null || v.isEmpty) ? '$label is required' : null
          : null,
    ),
  );
}

Widget submitRow(
    BuildContext context, {
      required String label,
      required Color color,
      required IconData icon,
      required VoidCallback onSubmit,
    }) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close_rounded, size: 18),
              label: const Text('Cancel'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.grey[600],
                side: BorderSide(color: Colors.grey[300]!),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            flex: 2,
            child: ElevatedButton.icon(
              onPressed: onSubmit,
              icon: Icon(icon, size: 20, color: Colors.white),
              label: Text(label,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15)),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                elevation: 4,
                shadowColor: color.withOpacity(0.4),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
    );

Widget bannerCard(
    String title, String subtitle, IconData icon, List<Color> gradient) =>
    Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: gradient.first.withOpacity(0.35),
              blurRadius: 14,
              offset: const Offset(0, 6)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.82),
                        fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );

void showSuccess(BuildContext context, String message, Color color) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(children: [
        const Icon(Icons.check_circle_rounded, color: Colors.white),
        const SizedBox(width: 10),
        Expanded(child: Text(message,
            style: const TextStyle(fontWeight: FontWeight.w600))),
      ]),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(12),
    ),
  );
}


// ═══════════════════════════════════════════════════════════════════
//  SHARED DESIGN SYSTEM  (paste once — used by all 6 forms)
// ═══════════════════════════════════════════════════════════════════

class appBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Color> colors;
  const appBar(this.title, {required this.colors});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    title: Text(title,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
    centerTitle: false,
    elevation: 0,
    iconTheme: const IconThemeData(color: Colors.white),
    flexibleSpace: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
      ),
    ),
  );
}

// ── Banner at top of each form ─────────────────────────────────────
Widget banner(
    String title, String sub, IconData icon, List<Color> grad) =>
    Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: grad,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: grad.first.withOpacity(0.30),
              blurRadius: 14,
              offset: const Offset(0, 6))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 3),
                Text(sub,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.82), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );

// ── Section card with accent header ───────────────────────────────
class card extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color accent;
  final List<Widget> children;
  const card(
      {required this.title,
        required this.icon,
        required this.accent,
        required this.children});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
            color: Colors.black.withOpacity(0.055),
            blurRadius: 12,
            offset: const Offset(0, 4))
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
              color: accent.withOpacity(0.08),
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(16))),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                    color: accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: accent, size: 16),
              ),
              const SizedBox(width: 10),
              Text(title,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: accent)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children),
        ),
      ],
    ),
  );
}

// ── Input decoration ───────────────────────────────────────────────
InputDecoration dec(
    String label, String hint, IconData icon, Color accent,
    {bool req = false, Widget? suffix}) =>
    InputDecoration(
      labelText: req ? '$label *' : label,
      labelStyle: TextStyle(
          color: Colors.grey[600], fontSize: 13, fontWeight: FontWeight.w500),
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
      prefixIcon: Icon(icon, color: accent, size: 20),
      suffixIcon: suffix,
      filled: true,
      fillColor: const Color(0xFFF8FAFB),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFDDE3EC))),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFDDE3EC))),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: accent, width: 1.8)),
      errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
          const BorderSide(color: Color(0xFFE74C3C), width: 1.5)),
      focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
          const BorderSide(color: Color(0xFFE74C3C), width: 1.8)),
      errorStyle: const TextStyle(fontSize: 11),
      floatingLabelBehavior: FloatingLabelBehavior.always,
    );

// ── Text field helper ──────────────────────────────────────────────
Widget tf(TextEditingController c,
    {required String label,
      required String hint,
      required IconData icon,
      required Color accent,
      bool req = false,
      TextInputType kb = TextInputType.text,
      int lines = 1,
      List<TextInputFormatter>? fmt,
      String? Function(String?)? validator}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: c,
        keyboardType: kb,
        maxLines: lines,
        inputFormatters: fmt,
        decoration: dec(label, hint, icon, accent, req: req),
        validator: validator ??
            (req
                ? (v) => (v == null || v.trim().isEmpty)
                ? '$label is required'
                : null
                : null),
      ),
    );

// ── Dropdown helper ────────────────────────────────────────────────
Widget dd({
  required String label,
  required String hint,
  required IconData icon,
  required Color accent,
  required List<String> items,
  required String? value,
  required ValueChanged<String?> onChanged,
  bool req = false,
}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: value,
        isExpanded: true,
        icon: const Icon(Icons.keyboard_arrow_down_rounded),
        decoration: dec(label, hint, icon, accent, req: req),
        items: items
            .map((e) => DropdownMenuItem(
            value: e,
            child: Text(e, style: const TextStyle(fontSize: 14))))
            .toList(),
        onChanged: onChanged,
        validator:
        req ? (v) => v == null ? '$label is required' : null : null,
      ),
    );

// ── Date field helper ──────────────────────────────────────────────
Widget dateFld(TextEditingController c, BuildContext ctx,
    {required String label,
      required Color accent,
      bool req = false,
      DateTime? first,
      DateTime? last}) {
  Future<void> pick() async {
    final d = await showDatePicker(
      context: ctx,
      initialDate: DateTime.now(),
      firstDate: first ?? DateTime(2000),
      lastDate: last ?? DateTime(2100),
      builder: (c2, child) => Theme(
        data: Theme.of(c2)
            .copyWith(colorScheme: ColorScheme.light(primary: accent)),
        child: child!,
      ),
    );
    if (d != null) {
      c.text =
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
    }
  }

  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextFormField(
      controller: c,
      readOnly: true,
      onTap: pick,
      decoration: dec(label, 'DD / MM / YYYY', Icons.calendar_today_rounded,
          accent,
          req: req)
          .copyWith(
          suffixIcon: Icon(Icons.edit_calendar_rounded,
              color: accent.withOpacity(0.55), size: 18)),
      validator: req
          ? (v) => (v == null || v.isEmpty) ? '$label is required' : null
          : null,
    ),
  );
}

// ── Time field helper ──────────────────────────────────────────────
Widget timeFld(TextEditingController c, BuildContext ctx,
    {required String label, required Color accent, bool req = false}) {
  Future<void> pick() async {
    final t = await showTimePicker(
      context: ctx,
      initialTime: TimeOfDay.now(),
      builder: (c2, child) => Theme(
        data: Theme.of(c2)
            .copyWith(colorScheme: ColorScheme.light(primary: accent)),
        child: child!,
      ),
    );
    if (t != null) {
      c.text = t.format(ctx);
    }
  }

  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextFormField(
      controller: c,
      readOnly: true,
      onTap: pick,
      decoration:
      dec(label, 'HH:MM AM/PM', Icons.access_time_rounded, accent,
          req: req)
          .copyWith(
          suffixIcon: Icon(Icons.watch_later_outlined,
              color: accent.withOpacity(0.55), size: 18)),
      validator: req
          ? (v) => (v == null || v.isEmpty) ? '$label is required' : null
          : null,
    ),
  );
}

// ── Side-by-side row ───────────────────────────────────────────────
Widget row2(Widget a, Widget b) => Row(children: [
  Expanded(child: a),
  const SizedBox(width: 12),
  Expanded(child: b),
]);

// ── Action row ─────────────────────────────────────────────────────
Widget actions(BuildContext ctx,
    {required String label,
      required Color color,
      required IconData icon,
      required VoidCallback onSave}) =>
    Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pop(ctx),
              icon: const Icon(Icons.close_rounded, size: 18),
              label: const Text('Cancel'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.grey[600],
                side: BorderSide(color: Colors.grey[300]!),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            flex: 2,
            child: ElevatedButton.icon(
              onPressed: onSave,
              icon: Icon(icon, size: 20, color: Colors.white),
              label: Text(label,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15)),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                elevation: 4,
                shadowColor: color.withOpacity(0.38),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
    );

// ── Snackbar ───────────────────────────────────────────────────────
void ok(BuildContext ctx, String msg, Color c) =>
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
      content: Row(children: [
        const Icon(Icons.check_circle_rounded, color: Colors.white),
        const SizedBox(width: 10),
        Expanded(
            child: Text(msg,
                style: const TextStyle(fontWeight: FontWeight.w600))),
      ]),
      backgroundColor: c,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.all(12),
    ));

// ── Fake image/file picker tile ────────────────────────────────────
Widget attachTile(
    {required String label,
      required String sub,
      required IconData icon,
      required Color accent,
      required VoidCallback onTap}) =>
    GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: accent.withOpacity(0.06),
          border: Border.all(
              color: accent.withOpacity(0.30),
              width: 1.5,
              style: BorderStyle.solid),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: accent, size: 26),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          color: accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 13)),
                  const SizedBox(height: 2),
                  Text(sub,
                      style: TextStyle(
                          color: Colors.grey[500], fontSize: 11)),
                ],
              ),
            ),
            Icon(Icons.add_circle_outline_rounded, color: accent),
          ],
        ),
      ),
    );

// ── Working hours row helper ───────────────────────────────────────
Widget timeRange(TextEditingController from, TextEditingController to,
    BuildContext ctx, Color accent) =>
    row2(
      timeFld(from, ctx, label: 'Opening Time', accent: accent, req: true),
      timeFld(to, ctx, label: 'Closing Time', accent: accent, req: true),
    );
Widget authHeader({
  required IconData icon,
  required String title,
  required String subtitle,
  required List<Color> gradient,
}) =>
    Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 50, 18, 15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.20),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: Colors.white, size: 32),
        ),
        const SizedBox(height: 15),
        Text(title,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.5)),
        Text(subtitle,
            style: TextStyle(
                color: Colors.white.withOpacity(0.80), fontSize: 14)),
      ]),
    );

// ── Shared white body card that slides over the header ────────────
Widget bodyCard(List<Widget> children) => Container(
  margin: const EdgeInsets.only(top: 0),
  decoration: const BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
  ),
  child: Padding(
    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
    child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
  ),
);

// ── Gradient primary button ───────────────────────────────────────
Widget gradBtn(String label, VoidCallback onTap, List<Color> gradient,
    {IconData? icon}) =>
    GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
                color: gradient.first.withOpacity(0.38),
                blurRadius: 14,
                offset: const Offset(0, 6))
          ],
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
          ],
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
        ]),
      ),
    );

// ── Divider with text ─────────────────────────────────────────────
Widget orDivider() => Padding(
  padding: const EdgeInsets.symmetric(vertical: 20),
  child: Row(children: [
    Expanded(child: Divider(color: Colors.grey[300])),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Text('OR',
          style: TextStyle(
              color: Colors.grey[400],
              fontSize: 12,
              fontWeight: FontWeight.w600)),
    ),
    Expanded(child: Divider(color: Colors.grey[300])),
  ]),
);

// ── Link text button ──────────────────────────────────────────────
Widget link(String label, VoidCallback onTap, {Color? color}) =>
    GestureDetector(
      onTap: onTap,
      child: Text(label,
          style: TextStyle(
              color: color ?? const Color(0xFF3498DB),
              fontWeight: FontWeight.w600,
              fontSize: 14)),
    );
const kPrimary   = Color(0xFF2C3E50);
const kBlue      = Color(0xFF3498DB);
const kGreen     = Color(0xFF27AE60);
const kOrange    = Color(0xFFF39C12);
const kRed       = Color(0xFFE74C3C);
const kPurple    = Color(0xFF9B59B6);
const kTeal      = Color(0xFF1ABC9C);
const kBg        = Color(0xFFF4F6F9);
const kCard      = Colors.white;
const kTextDark  = Color(0xFF2C3E50);
const kTextLight = Color(0xFF7F8C8D);
const kBorder    = Color(0xFFE1E8ED);

// ── Shared card decoration ─────────────────────────────────────────
BoxDecoration kCardDec({Color? border}) => BoxDecoration(
  color: kCard,
  borderRadius: BorderRadius.circular(16),
  border: Border.all(color: border ?? kBorder.withOpacity(0.6)),
  boxShadow: [
    BoxShadow(
        color: Colors.black.withOpacity(0.055),
        blurRadius: 12,
        offset: const Offset(0, 4)),
  ],
);

// ── Status / Priority badge ────────────────────────────────────────
Widget kBadge(String label, Color bg, Color fg) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  decoration: BoxDecoration(
      color: bg, borderRadius: BorderRadius.circular(20)),
  child: Text(label,
      style: TextStyle(
          color: fg, fontSize: 10, fontWeight: FontWeight.bold)),
);

// ── Section header ─────────────────────────────────────────────────
Widget kSection(String title, {Widget? action}) => Padding(
  padding: const EdgeInsets.only(bottom: 12),
  child: Row(
    children: [
      Text(title,
          style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: kTextDark)),
      const Spacer(),
      if (action != null) action,
    ],
  ),
);
