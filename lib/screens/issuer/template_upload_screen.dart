import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:credo/services/api_service.dart';
import 'package:credo/widgets/qr_code_display.dart';

class TemplateUploadScreen extends StatefulWidget {
  const TemplateUploadScreen({super.key});

  @override
  State<TemplateUploadScreen> createState() => _TemplateUploadScreenState();
}

class _TemplateUploadScreenState extends State<TemplateUploadScreen> {
  String? _templatePath;
  String? _templateId;
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Certificate Template'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Template Upload Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('1. Upload Template', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _pickTemplate,
                      icon: const Icon(Icons.upload_file),
                      label: Text(_templatePath == null ? 'Select Template (PDF/PNG/JPG)' : 'Template Selected'),
                    ),
                    if (_templatePath != null) ...[
                      const SizedBox(height: 8),
                      Text('File: ${_templatePath!.split('/').last}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Upload Template Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _templatePath == null ? null : _uploadTemplate,
                child: _loading ? const CircularProgressIndicator() : const Text('Upload Template'),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Future<void> _pickTemplate() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg'],
    );
    if (result != null) {
      setState(() {
        _templatePath = result.files.first.path;
        _templateId = null;
      });
    }
  }

  Future<void> _uploadTemplate() async {
    if (_templatePath == null) return;
    
    setState(() => _loading = true);
    
    try {
      _templateId = await ApiService.instance.uploadTemplate(_templatePath!);
      
      setState(() => _loading = false);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Template uploaded successfully!')),
        );
        Navigator.of(context).pop(); // Go back to templates list
      }
    } catch (e) {
      setState(() => _loading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }
}
