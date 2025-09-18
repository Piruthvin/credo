import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:credo/services/api_service.dart';
import 'package:pdfx/pdfx.dart';
import 'package:share_plus/share_plus.dart';
import 'package:http/http.dart' as http;

class CertificateViewer extends StatefulWidget {
  final String certificateId;
  const CertificateViewer({super.key, required this.certificateId});

  @override
  State<CertificateViewer> createState() => _CertificateViewerState();
}

class _CertificateViewerState extends State<CertificateViewer> {
  late Future<String> _futureUrl;
  PdfController? _pdfController;
  bool _isPdf = true;

  @override
  void initState() {
    super.initState();
    _futureUrl = ApiService.instance.getCertificateFileUrl(widget.certificateId);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _futureUrl,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
        }
        final String url = snapshot.data!;
        _isPdf = url.toLowerCase().endsWith('.pdf');
        if (_isPdf && _pdfController == null) {
          _pdfController = PdfController(
            document: PdfDocument.openData(_loadPdfBytes(url)),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 220,
              child: _isPdf && _pdfController != null
                  ? PdfView(
                      controller: _pdfController!,
                      builders: PdfViewBuilders<DefaultBuilderOptions>(
                        options: const DefaultBuilderOptions(),
                        documentLoaderBuilder: (_) => const Center(child: CircularProgressIndicator()),
                        pageLoaderBuilder: (_) => const Center(child: CircularProgressIndicator()),
                        errorBuilder: (_, __) => const Center(child: Text('Failed to load PDF (mock).')),
                      ),
                    )
                  : Container(
                      width: double.infinity,
                      color: Colors.grey.shade200,
                      child: const Center(child: Text('Image Preview Placeholder')),
                    ),
            ),
            const SizedBox(height: 8),
            Text('File URL: $url', style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Downloading (mock)...')));
                  },
                  icon: const Icon(Icons.download),
                  label: const Text('Download'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () async {
                    await Share.share(url, subject: 'Share Certificate');
                  },
                  icon: const Icon(Icons.share),
                  label: const Text('Share Link'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () async {
                    final ok = await ApiService.instance.pushToDigilocker(widget.certificateId);
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ok ? 'Pushed to Digilocker (mock)' : 'Failed (mock)')));
                  },
                  icon: const Icon(Icons.cloud_upload),
                  label: const Text('Push to Digilocker'),
                ),
              ],
            )
          ],
        );
      },
    );
  }

  Future<Uint8List> _loadPdfBytes(String url) async {
    try {
      final res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) return res.bodyBytes;
    } catch (_) {}
    return Uint8List(0); // mock failure safe
  }
}


