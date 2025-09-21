// ignore_for_file: deprecated_member_use, strict_top_level_inference, use_build_context_synchronously, avoid_print

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_flutter/auth/userhandler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  Userhandler userhandler = Userhandler();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future checkLogIn(email, password) async {
    showDialog(
      context: context,
      useRootNavigator: false,
      barrierDismissible: false,
      builder: (context) =>
          const Center(child: SpinKitWave(color: Colors.blue, size: 20)),
    );

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      Navigator.pop(context); //close CircularProgressIndicator
    } on FirebaseAuthException catch (e) {
      Navigator.pop(context); //Not force to Page1
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message ?? "Log in failed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: EdgeInsets.all(15),
          width: 450,
          height: 500,

          decoration: BoxDecoration(
            color: Colors.blueAccent.withOpacity(0.5),

            borderRadius: BorderRadius.circular(15),
          ),

          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  "Log In Form",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    icon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                    hint: Text("Enter your email"),
                    label: Text("Email"),
                  ),
                  validator: (String? value) {
                    return userhandler.validate(value);
                  },
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: passwordController,
                  obscureText: true,

                  decoration: InputDecoration(
                    icon: Icon(Icons.password),
                    suffixIcon: Icon(Icons.visibility_off),
                    border: OutlineInputBorder(),
                    hint: Text("Enter your password"),
                    label: Text("Password"),
                  ),
                  validator: (String? value) {
                    return userhandler.validate(value);
                  },
                ),
                SizedBox(height: 15),
                ElevatedButton.icon(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      checkLogIn(
                        emailController.text.trim(),
                        passwordController.text.trim(),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(fixedSize: Size(500, 50)),
                  label: const Text("Log in"),

                  icon: Icon(Icons.login),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
