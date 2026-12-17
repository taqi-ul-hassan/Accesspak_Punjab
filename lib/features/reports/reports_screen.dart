part of '../../main.dart';

class Report extends StatefulWidget {
  const Report(this.placeId, {super.key});
  final String placeId;
  @override
  State<Report> createState() => _Report();
}

class _Report extends State<Report> {
  final form = GlobalKey<FormState>();
  final notes = TextEditingController(), source = TextEditingController();
  late final List<String> applicableFacilities;
  late String facility;
  String status = 'Needs verification';
  DateTime observedAt = DateTime.now();
  XFile? photo;
  @override
  void initState() {
    super.initState();
    final place = Db.places.firstWhere((p) => p['id'] == widget.placeId);
    applicableFacilities = checklistFor(place);
    facility = applicableFacilities.first;
  }

  @override
  Widget build(BuildContext c) => Scaffold(
    appBar: AppBar(title: Text(text(c, 'Submit evidence', 'ثبوت جمع کریں'))),
    body: Form(
      key: form,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          DropdownButtonFormField(
            initialValue: facility,
            items: applicableFacilities
                .map((x) => DropdownMenuItem(value: x, child: Text(x)))
                .toList(),
            onChanged: (x) => setState(() => facility = x!),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField(
            initialValue: status,
            items: statuses
                .map(
                  (x) =>
                      DropdownMenuItem(value: x, child: Text(statusLabel(x))),
                )
                .toList(),
            onChanged: (x) => setState(() => status = x!),
          ),
          const SizedBox(height: 10),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_outlined),
            title: const Text('Observation date'),
            subtitle: Text(observedAt.toIso8601String().split('T').first),
            trailing: const Icon(Icons.edit_calendar_outlined),
            onTap: () async {
              final date = await showDatePicker(
                context: c,
                initialDate: observedAt,
                firstDate: DateTime(2000),
                lastDate: DateTime.now(),
              );
              if (date != null && mounted) setState(() => observedAt = date);
            },
          ),
          TextFormField(
            controller: notes,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: text(c, 'Observation notes', 'مشاہدے کے نوٹس'),
            ),
            validator: (v) => (v?.trim().length ?? 0) < 10
                ? 'Enter at least 10 characters.'
                : null,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: source,
            decoration: InputDecoration(
              labelText: text(
                c,
                'Evidence source or contact',
                'ثبوت کا ماخذ یا رابطہ',
              ),
            ),
            validator: (v) =>
                (v?.trim().isEmpty ?? true) ? 'A source is required.' : null,
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () async {
              final x = await ImagePicker().pickImage(
                source: ImageSource.gallery,
                imageQuality: 80,
              );
              if (x != null && mounted) setState(() => photo = x);
            },
            icon: const Icon(Icons.add_a_photo),
            label: Text(
              photo == null
                  ? text(c, 'Attach a photo', 'تصویر منسلک کریں')
                  : text(c, 'Photo attached', 'تصویر منسلک ہے'),
            ),
          ),
          FilledButton(
            onPressed: submitting ? null : submit,
            child: Text(text(c, 'Submit report', 'رپورٹ جمع کریں')),
          ),
          if (photo != null) ...[
            const SizedBox(height: 16),
            FutureBuilder<Uint8List>(
              future: photo!.readAsBytes(),
              builder: (context, result) => result.hasData
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.memory(
                        result.data!,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            const Text('Preview unavailable.'),
                      ),
                    )
                  : const SizedBox(height: 40),
            ),
            TextButton(
              onPressed: () => setState(() => photo = null),
              child: const Text('Remove photo'),
            ),
          ],
        ],
      ),
    ),
  );
  bool submitting = false;
  @override
  void dispose() {
    notes.dispose();
    source.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!form.currentState!.validate()) return;
    setState(() => submitting = true);
    try {
      final bytes = await photo?.readAsBytes();
      if (bytes != null && bytes.length > 5 * 1024 * 1024) {
        throw const FormatException('Choose a photo smaller than 5 MB.');
      }
      final rs = Db.reports;
      rs.add({
        'id': 'r${DateTime.now().microsecondsSinceEpoch}',
        'placeId': widget.placeId,
        'facility': facility,
        'status': status,
        'notes': notes.text,
        'source': source.text,
        'date': observedAt.toIso8601String().split('T').first,
        'photoData': bytes == null ? null : base64Encode(bytes),
        'state': 'pending',
      });
      await Db.save('reports', rs);
      if (mounted) {
        await showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(
              text(context, 'Submitted for review', 'جائزے کے لیے جمع'),
            ),
            content: Text(
              text(
                context,
                'An administrator must approve this evidence before public details change.',
                'منتظم کی منظوری کے بعد ہی عوامی معلومات تبدیل ہوں گی۔',
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        if (mounted) Navigator.pop(context);
      }
    } catch (error) {
      if (mounted) message(context, 'Could not save report. $error');
    } finally {
      if (mounted) setState(() => submitting = false);
    }
  }
}

class Admin extends StatelessWidget {
  const Admin({super.key});
  @override
  Widget build(BuildContext context) => const ReportsScreen(review: true);
}
