import 'package:flutter/material.dart';
import 'package:credo/screens/learner/login_screen.dart';
import 'package:credo/screens/learner/signup_screen.dart';
import 'package:credo/screens/learner/dashboard_screen.dart';
import 'package:credo/screens/learner/certificate_detail_screen.dart';
import 'package:credo/screens/learner/claim_certificate_screen.dart';
import 'package:credo/screens/learner/profile_screen.dart';
import 'package:credo/screens/learner/learner_home_screen.dart' as learner_home;
import 'package:credo/screens/issuer/login_screen.dart' as issuer;
import 'package:credo/screens/issuer/signup_screen.dart' as issuer_signup;
import 'package:credo/screens/issuer/issuer_home_screen.dart' as issuer_home;
import 'package:credo/screens/issuer/dashboard_screen.dart' as issuer_dash;
import 'package:credo/screens/issuer/issue_certificate_screen.dart'
    as issuer_issue;
import 'package:credo/screens/issuer/bulk_issue_screen.dart' as issuer_bulk;
import 'package:credo/screens/issuer/template_upload_screen.dart'
    as issuer_template;
import 'package:credo/screens/issuer/template_management_screen.dart'
    as issuer_templates;
import 'package:credo/screens/issuer/profile_screen.dart' as issuer_profile;
import 'package:credo/screens/verifier/qr_scanner_screen.dart';
import 'package:credo/screens/verifier/login_screen.dart' as verifier_login;
import 'package:credo/screens/verifier/signup_screen.dart' as verifier_signup;
import 'package:credo/screens/verifier/verifier_home_screen.dart'
    as verifier_home;
import 'package:credo/screens/ncvet/insights_screen.dart' as insights;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Credo - Certificate Wallet',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1F7A8C),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFF1F7A8C),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF1F7A8C), width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F7A8C),
          ),
          headlineMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
          bodyLarge: TextStyle(fontSize: 16, color: Color(0xFF34495E)),
          bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF7F8C8D)),
        ),
      ),
      routes: {
        '/': (context) => const RoleSelectorScreen(),
        // Learner
        '/learner/signup': (context) => const LearnerSignupScreen(),
        '/learner/login': (context) => const LearnerLoginScreen(),
        '/learner/dashboard': (context) => const LearnerDashboardScreen(),
        '/learner/home': (context) => const learner_home.LearnerHomeScreen(),
        '/learner/certificate': (context) => const CertificateDetailScreen(),
        '/learner/claim': (context) => const ClaimCertificateScreen(),
        '/learner/profile': (context) => const LearnerProfileScreen(),
        // Issuer
        '/issuer/signup': (context) => const issuer_signup.IssuerSignupScreen(),
        '/issuer/login': (context) => const issuer.IssuerLoginScreen(),
        '/issuer/home': (context) => const issuer_home.IssuerHomeScreen(),
        '/issuer/dashboard': (context) =>
            const issuer_dash.IssuerDashboardScreen(),
        '/issuer/issue': (context) =>
            const issuer_issue.IssueCertificateScreen(),
        '/issuer/bulk-issue': (context) => const issuer_bulk.BulkIssueScreen(),
        '/issuer/template': (context) =>
            const issuer_template.TemplateUploadScreen(),
        '/issuer/templates': (context) =>
            const issuer_templates.TemplateManagementScreen(),
        '/issuer/profile': (context) =>
            const issuer_profile.IssuerProfileScreen(),
        // Verifier
        '/verifier/signup': (context) =>
            const verifier_signup.VerifierSignupScreen(),
        '/verifier/login': (context) =>
            const verifier_login.VerifierLoginScreen(),
        '/verifier/scan': (context) => const QRScannerScreen(),
        '/verifier/home': (context) => const verifier_home.VerifierHomeScreen(),
        // NCVET Insights
        '/insights': (context) => const insights.InsightsScreen(),
      },
    );
  }
}

class RoleSelectorScreen extends StatelessWidget {
  const RoleSelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1F7A8C), Color(0xFFBFDBF7)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.verified_user_outlined,
                  size: 80,
                  color: Colors.white,
                ),
                const SizedBox(height: 24),
                Text(
                  'Credo',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.white,
                    fontSize: 48,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Blockchain Certificate Wallet',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 48),
                _buildRoleCard(
                  context,
                  'Learner',
                  'View and manage your certificates',
                  Icons.school_outlined,
                  () => Navigator.of(context).pushNamed('/learner/login'),
                ),
                const SizedBox(height: 16),
                _buildRoleCard(
                  context,
                  'Issuer',
                  'Issue and manage certificates',
                  Icons.business_outlined,
                  () => Navigator.of(context).pushNamed('/issuer/login'),
                ),
                const SizedBox(height: 16),
                _buildRoleCard(
                  context,
                  'Verifier',
                  'Verify certificate authenticity',
                  Icons.verified_outlined,
                  () => Navigator.of(context).pushNamed('/verifier/login'),
                ),
                const SizedBox(height: 16),
                _buildRoleCard(
                  context,
                  'NCVET Insights',
                  'Analytics and fraud detection',
                  Icons.analytics_outlined,
                  () => Navigator.of(context).pushNamed('/insights'),
                  isOutlined: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap, {
    bool isOutlined = false,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isOutlined
                      ? const Color(0xFF1F7A8C).withOpacity(0.1)
                      : const Color(0xFF1F7A8C),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: isOutlined ? const Color(0xFF1F7A8C) : Colors.white,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Theme.of(context).colorScheme.primary,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
