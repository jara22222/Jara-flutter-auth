import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_flutter/auth/login.dart';
import 'package:firebase_flutter/page1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Authenticator extends StatefulWidget {
  const Authenticator({super.key});

  @override
  State<Authenticator> createState() => _AuthenticatorState();
}

class _AuthenticatorState extends State<Authenticator> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: SpinKitWave(color: Colors.blue, size: 20),
            );
          } else if (snapshot.hasError) {
            return const Center(child: Text("Something wrong"));
          } else if (snapshot.hasData) {
            return const Page1();
          } else {
            return Login();
          }
        },
      ),
    );
  }
}
