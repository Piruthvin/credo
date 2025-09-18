class AppConstants {
  // Environment placeholders
  static const String apiBaseUrl = String.fromEnvironment('API_BASE_URL', defaultValue: 'https://api.example.com');

  // Mock endpoints
  static const String loginEndpoint = '/auth/login';
  static const String signupEndpoint = '/auth/signup';
  static const String learnerCertificatesEndpoint = '/learner/certificates';
  static const String issuerCertificatesEndpoint = '/issuer/certificates';
  static const String issueCertificateEndpoint = '/issuer/issue';
  static const String verifyCertificateEndpoint = '/verify';

  // Colors (basic palette)
  static const int primaryColorHex = 0xFF1F7A8C;
  static const int accentColorHex = 0xFFBFDBF7;
  static const int successColorHex = 0xFF2E7D32;
  static const int dangerColorHex = 0xFFC62828;
}


