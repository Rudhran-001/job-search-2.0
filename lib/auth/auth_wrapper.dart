import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'admin_login_page.dart';
import '../admin/admin_dashboard.dart';
import 'core/constants.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Waiting for Firebase
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;

        // Not logged in
        if (user == null) {
          return const AdminLoginPage();
        }

        // Logged in but not admin
        if (user.email != ADMIN_EMAIL) {
          FirebaseAuth.instance.signOut();
          return const AdminLoginPage();
        }

        // Logged in & admin
        return const AdminDashboard();
      },
    );
  }
}
