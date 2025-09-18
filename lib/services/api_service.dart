import 'dart:async';

import 'package:credo/models/certificate.dart';
import 'package:credo/models/user.dart';

class ApiService {
  ApiService._();
  static final ApiService instance = ApiService._();

  // In-memory mock DB
  final List<Certificate> _certificates = [
    Certificate(
      id: 'CERT-1001',
      learnerDid: 'did:example:learner123',
      learnerName: 'Alice Sharma',
      issuerName: 'Acme Institute',
      courseName: 'Blockchain Basics',
      issuedOn: DateTime(2024, 11, 10),
      transactionId: '0xabc123',
      fileHash: 'hash-xyz',
      isClaimed: true,
    ),
    Certificate(
      id: 'CERT-1002',
      learnerDid: 'did:example:learner123',
      learnerName: 'Alice Sharma',
      issuerName: 'Acme Institute',
      courseName: 'Advanced Solidity',
      issuedOn: DateTime(2025, 1, 15),
      transactionId: '0xdef456',
      fileHash: 'hash-uvw',
      isClaimed: false,
    ),
  ];

  // Mock logged-in users
  User? _currentUser;
  // Offline verification cache: id/tx -> (result, cert)
  final Map<String, (bool, Certificate?)> _verificationCache = {};
  // Mock templates storage
  final List<Map<String, String>> _mockTemplates = [];

  Future<User> login({required String email, required String password, required UserRole role}) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    _currentUser = User(
      id: 'user-${role.name}-001',
      name: role == UserRole.learner
          ? 'Alice Sharma'
          : role == UserRole.issuer
              ? 'Acme Institute Admin'
              : 'Verifier User',
      role: role,
      did: role == UserRole.learner
          ? 'did:example:learner123'
          : role == UserRole.issuer
              ? 'did:example:issuer789'
              : 'did:example:verifier555',
      walletAddress: '0x1234abcd5678ef90',
    );
    return _currentUser!;
  }

  Future<User> signup({
    required String name,
    String? email,
    required String password,
    required UserRole role,
    Map<String, String>? metadata,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    _currentUser = User(
      id: 'user-${role.name}-${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      role: role,
      did: 'did:example:${role.name}-${DateTime.now().millisecondsSinceEpoch}',
      walletAddress: '0x${DateTime.now().millisecondsSinceEpoch.toRadixString(16)}',
    );
    return _currentUser!;
  }

  Future<User?> currentUser() async {
    return _currentUser;
  }

  // Learner APIs
  Future<List<Certificate>> getLearnerCertificates(String learnerDid) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return _certificates.where((c) => c.learnerDid == learnerDid).toList();
  }

  Future<Certificate?> claimCertificate(String certificateId) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final int index = _certificates.indexWhere((c) => c.id == certificateId);
    if (index == -1) return null;
    final Certificate updated = _certificates[index].copyWith(isClaimed: true);
    _certificates[index] = updated;
    return updated;
  }

  // Issuer APIs
  Future<List<Certificate>> getIssuerCertificates(String issuerName) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return _certificates.where((c) => c.issuerName == issuerName).toList();
  }

  Future<Certificate> issueCertificate({
    required String learnerDid,
    required String learnerName,
    required String issuerName,
    required String courseName,
    required DateTime issuedOn,
    required String fileHash,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final Certificate cert = Certificate(
      id: 'CERT-${1000 + _certificates.length + 1}',
      learnerDid: learnerDid,
      learnerName: learnerName,
      issuerName: issuerName,
      courseName: courseName,
      issuedOn: issuedOn,
      transactionId: '0xtx${DateTime.now().millisecondsSinceEpoch}',
      fileHash: fileHash,
      isClaimed: false,
    );
    _certificates.add(cert);
    return cert;
  }

  Future<List<Certificate>> bulkIssueCertificates({
    required String issuerName,
    required List<Map<String, String>> learnerEntries, // [{did, name, course, fileHash}]
    required DateTime issuedOn,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    final List<Certificate> issued = learnerEntries.map((e) {
      final Certificate cert = Certificate(
        id: 'CERT-${1000 + _certificates.length + 1}',
        learnerDid: e['did'] ?? 'did:example:unknown',
        learnerName: e['name'] ?? 'Unknown',
        issuerName: issuerName,
        courseName: e['course'] ?? 'Course',
        issuedOn: issuedOn,
        transactionId: '0xtx${DateTime.now().millisecondsSinceEpoch}${_certificates.length}',
        fileHash: e['fileHash'] ?? 'hash',
        isClaimed: false,
      );
      _certificates.add(cert);
      return cert;
    }).toList();
    return issued;
  }

  // Verifier APIs
  Future<(bool, Certificate?)> verifyCertificateById(String idOrTx) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    try {
      final Certificate cert = _certificates.firstWhere(
        (c) => c.id == idOrTx || c.transactionId == idOrTx,
      );
      final result = (true, cert);
      _verificationCache[idOrTx] = result;
      return result;
    } catch (_) {
      final cached = _verificationCache[idOrTx];
      if (cached != null) return cached;
      return (false, null);
    }
  }

  // Verifier specific helpers
  Future<(bool, Certificate?)> verifyById(String certId) => verifyCertificateById(certId);

  Future<(bool, Certificate?)> verifyByHash(String hash) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    try {
      final Certificate cert = _certificates.firstWhere((c) => c.fileHash == hash);
      final result = (true, cert);
      _verificationCache[hash] = result;
      return result;
    } catch (_) {
      final cached = _verificationCache[hash];
      if (cached != null) return cached;
      return (false, null);
    }
  }

  Future<(bool, Certificate?)> verifyByQr(String value) => verifyCertificateById(value);

  // Integrations (mock)
  Future<bool> pushToDigilocker(String certificateId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return _certificates.any((c) => c.id == certificateId);
  }

  Future<bool> linkAadhaar(String aadhaarNumber) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return aadhaarNumber.length == 12;
  }

  Future<bool> linkSkillIndia() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return true;
  }

  Future<bool> linkNCVET() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return true;
  }

  Future<bool> pushToSkillIndia(String certificateId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return _certificates.any((c) => c.id == certificateId);
  }

  Future<bool> pushToABC(String certificateId) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return _certificates.any((c) => c.id == certificateId);
  }

  // Viewer/Download mocks
  Future<String> getCertificateFileUrl(String certificateId) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return 'https://example.com/certificates/$certificateId.pdf';
  }

  Future<String> generateShareableLink(String certificateId) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return 'https://credo.example/share/$certificateId';
  }

  // Certificate Template APIs
  Future<String> uploadTemplate(String filePath) async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    // In a real app, this would upload the file and return a template ID
    final templateId = 'template_${DateTime.now().millisecondsSinceEpoch}';
    _mockTemplates.add({
      'id': templateId,
      'name': filePath.split('/').last,
      'type': filePath.endsWith('.pdf') ? 'PDF' : 'Image',
      'url': 'https://example.com/templates/$templateId.pdf', // Mock URL
    });
    return templateId;
  }

  Future<String> generateCertificateHash({
    required String learnerDid,
    required String learnerName,
    required String courseName,
    required String certificateId,
    required DateTime issueDate,
    required DateTime validityDate,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    // Mock hash generation
    final data = '$learnerDid$learnerName$courseName$certificateId${issueDate.millisecondsSinceEpoch}${validityDate.millisecondsSinceEpoch}';
    return '0x${data.hashCode.toRadixString(16)}';
  }

  Future<String> issueCertificateWithTemplate({
    required String learnerDid,
    required String learnerName,
    required String courseName,
    required String certificateId,
    required DateTime issueDate,
    required DateTime validityDate,
    required String templateId,
    required String hash,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    final Certificate cert = Certificate(
      id: certificateId,
      learnerDid: learnerDid,
      learnerName: learnerName,
      issuerName: 'Acme Institute',
      courseName: courseName,
      issuedOn: issueDate,
      transactionId: hash,
      fileHash: 'template_${templateId}_${hash}',
      isClaimed: false,
    );
    _certificates.add(cert);
    return 'https://credo.example/download/$certificateId.pdf';
  }

  // Get uploaded templates
  Future<List<Map<String, String>>> getTemplates() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return List.from(_mockTemplates);
  }
}


