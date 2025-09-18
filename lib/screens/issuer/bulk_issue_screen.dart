import 'package:flutter/material.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/models/certificate.dart';

class BulkIssueScreen extends StatefulWidget {
  const BulkIssueScreen({super.key});

  @override
  State<BulkIssueScreen> createState() => _BulkIssueScreenState();
}

class _BulkIssueScreenState extends State<BulkIssueScreen> {
  final List<_RowModel> _rows = [
    _RowModel(),
  ];
  bool _loading = false;
  List<Certificate>? _result;
  Map<String, String>? _selectedTemplate;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map<String, String>) {
      _selectedTemplate = args;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bulk Issue Certificates'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_selectedTemplate != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Icon(
                        _selectedTemplate!['type'] == 'PDF' ? Icons.picture_as_pdf : Icons.image,
                        color: _selectedTemplate!['type'] == 'PDF' ? Colors.red : Colors.blue,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Template: ${_selectedTemplate!['name']}'),
                            Text('Type: ${_selectedTemplate!['type']}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            _buildHeaderRow(),
            const Divider(),
            ..._rows.asMap().entries.map((e) => _buildRow(e.key, e.value)),
            const SizedBox(height: 8),
            Row(
              children: [
                TextButton.icon(
                  onPressed: () => setState(() => _rows.add(_RowModel())),
                  icon: const Icon(Icons.add),
                  label: const Text('Add learner'),
                ),
                const SizedBox(width: 8),
                if (_rows.length > 1)
                  TextButton.icon(
                    onPressed: () => setState(() => _rows.removeLast()),
                    icon: const Icon(Icons.remove),
                    label: const Text('Remove last'),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _submit,
                child: _loading ? const CircularProgressIndicator() : const Text('Submit Bulk Issue'),
              ),
            ),
            if (_result != null) ...[
              const SizedBox(height: 16),
              Text('Issued: ${_result!.length} certificates'),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      children: const [
        _HeaderCell('Learner DID'),
        _HeaderCell('Name'),
        _HeaderCell('Course'),
        _HeaderCell('Cert ID'),
        _HeaderCell('Issue Date'),
        _HeaderCell('Validity Date'),
      ],
    );
  }

  Widget _buildRow(int index, _RowModel row) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          _Cell(TextField(controller: row.did, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'did:example:...'))),
          _Cell(TextField(controller: row.name, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Full Name'))),
          _Cell(TextField(controller: row.course, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Course Name'))),
          _Cell(TextField(controller: row.certificateId, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'CERT-123'))),
          _Cell(TextField(controller: row.issueDate, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'YYYY-MM-DD'))),
          _Cell(TextField(controller: row.validityDate, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'YYYY-MM-DD'))),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    setState(() {
      _loading = true;
      _result = null;
    });
    final issued = await ApiService.instance.bulkIssueCertificates(
      issuerName: 'Acme Institute',
      learnerEntries: _rows.map((r) => {
        'did': r.did.text, 
        'name': r.name.text, 
        'course': r.course.text, 
        'fileHash': 'template_${_selectedTemplate?['id'] ?? 'default'}_${DateTime.now().millisecondsSinceEpoch}'
      }).toList(),
      issuedOn: DateTime.now(),
    );
    setState(() {
      _loading = false;
      _result = issued;
    });
  }
}

class _RowModel {
  final TextEditingController did = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController course = TextEditingController();
  final TextEditingController certificateId = TextEditingController(text: 'CERT-${DateTime.now().millisecondsSinceEpoch}');
  final TextEditingController issueDate = TextEditingController(text: DateTime.now().toIso8601String().split('T').first);
  final TextEditingController validityDate = TextEditingController(text: DateTime.now().add(const Duration(days: 365)).toIso8601String().split('T').first);
}

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);
  @override
  Widget build(BuildContext context) {
    return Expanded(child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)));
  }
}

class _Cell extends StatelessWidget {
  final Widget child;
  const _Cell(this.child);
  @override
  Widget build(BuildContext context) {
    return Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4.0), child: child));
  }
}


