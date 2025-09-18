import 'package:flutter/material.dart';
import 'package:credo/services/api_service.dart';

class IssueCertificateScreen extends StatefulWidget {
  const IssueCertificateScreen({super.key});

  @override
  State<IssueCertificateScreen> createState() => _IssueCertificateScreenState();
}

class _IssueCertificateScreenState extends State<IssueCertificateScreen> {
  final TextEditingController _learnerDid = TextEditingController(text: 'did:example:learner123');
  final TextEditingController _learnerName = TextEditingController(text: 'Alice Sharma');
  final TextEditingController _course = TextEditingController(text: 'Smart Contracts 101');
  final TextEditingController _certificateId = TextEditingController(text: 'CERT-${DateTime.now().millisecondsSinceEpoch}');
  final TextEditingController _date = TextEditingController(text: DateTime.now().toIso8601String().split('T').first);
  final TextEditingController _validityDate = TextEditingController(text: DateTime.now().add(const Duration(days: 365)).toIso8601String().split('T').first);
  bool _loading = false;
  String? _message;
  Map<String, String>? _selectedTemplate;
  String? _selectedCertificateId;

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
        title: const Text('Issue Certificate'),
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
            _buildField('Learner DID', _learnerDid),
            _buildField('Learner Name', _learnerName),
            _buildField('Course Name', _course),
            _buildCertificateIdDropdown(),
            _buildDateField('Issue Date', _date),
            _buildDateField('Validity Date', _validityDate),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _submit,
                child: _loading ? const CircularProgressIndicator() : const Text('Issue Certificate'),
              ),
            ),
            if (_message != null) ...[
              const SizedBox(height: 16),
              Text(_message!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      ),
    );
  }

  Widget _buildCertificateIdDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Certificate ID', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        FutureBuilder<List<Map<String, String>>>(
          future: ApiService.instance.getTemplates(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            
            final templates = snapshot.data ?? [];
            final certificateIds = templates.map((t) => t['id'] ?? '').toList();
            certificateIds.insert(0, 'Custom'); // Add custom option
            
            return DropdownButtonFormField<String>(
              value: _selectedCertificateId,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Select Certificate ID',
              ),
              items: certificateIds.map((id) {
                return DropdownMenuItem<String>(
                  value: id,
                  child: Text(id == 'Custom' ? 'Custom (Enter manually)' : id),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCertificateId = value;
                  if (value != 'Custom') {
                    _certificateId.text = value ?? '';
                  }
                });
              },
            );
          },
        ),
        if (_selectedCertificateId == 'Custom') ...[
          const SizedBox(height: 8),
          TextFormField(
            controller: _certificateId,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Enter custom Certificate ID',
            ),
          ),
        ],
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildDateField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        readOnly: true,
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
          );
          if (date != null) {
            controller.text = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
          }
        },
      ),
    );
  }

  Future<void> _submit() async {
    setState(() {
      _loading = true;
      _message = null;
    });
    
    final certificateId = _selectedCertificateId ?? _certificateId.text;
    final hash = await ApiService.instance.generateCertificateHash(
      learnerDid: _learnerDid.text,
      learnerName: _learnerName.text,
      courseName: _course.text,
      certificateId: certificateId,
      issueDate: DateTime.tryParse(_date.text) ?? DateTime.now(),
      validityDate: DateTime.tryParse(_validityDate.text) ?? DateTime.now().add(const Duration(days: 365)),
    );
    
    final downloadUrl = await ApiService.instance.issueCertificateWithTemplate(
      learnerDid: _learnerDid.text,
      learnerName: _learnerName.text,
      courseName: _course.text,
      certificateId: certificateId,
      issueDate: DateTime.tryParse(_date.text) ?? DateTime.now(),
      validityDate: DateTime.tryParse(_validityDate.text) ?? DateTime.now().add(const Duration(days: 365)),
      templateId: _selectedTemplate?['id'] ?? 'default',
      hash: hash,
    );
    
    setState(() {
      _loading = false;
      _message = 'Issued certificate $certificateId with hash: $hash';
    });
  }
}


