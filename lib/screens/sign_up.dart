import 'package:final_ieee/data/database.dart';
import 'package:flutter/material.dart';
import 'package:final_ieee/widgets/form_fields.dart';
import 'package:final_ieee/theme/app_theme.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  GlobalKey<FormState> key = GlobalKey();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(top: 20, left: 15, right: 15),
        child: Form(
          key: key,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const Text('Sign Up', style: TextStyle(fontSize: 30, fontWeight: .bold)),
                const SizedBox(height: 6),
                const Text('Create account and choose favorite menu',
                    style: TextStyle(fontSize: 16, color: Colors.grey)),
                const SizedBox(height: 40),
                fieldLabel('Name'),
                TextFormField(
                  validator: (value) => value!.length < 3 ? "Not valid" : null,
                  controller: name,
                  decoration: boxDecoration("Your name"),
                ),
                const SizedBox(height: 20),
                fieldLabel('Email'),
                TextFormField(
                  validator: (value) => value!.isValidEmail() ? null : "Not valid",
                  controller: email,
                  decoration: boxDecoration("Your email"),
                ),
                const SizedBox(height: 20),
                fieldLabel('Password'),
                TextFormField(
                  obscureText: true,
                  validator: (value) => value!.length < 8 ? "Not valid" : null,
                  controller: password,
                  decoration: boxDecoration("Your password"),
                ),
                const SizedBox(height: 30),
                MaterialButton(
                  onPressed: () async {
                    if (!key.currentState!.validate()) return;
                    final ok = await registerUser(name.text, email.text, password.text);
                    if (!context.mounted) return;
                    if (ok) {
                      Navigator.pop(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Email already registered")),
                      );
                    }
                  },
                  minWidth: double.infinity,
                  height: 50,
                  color: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  child: const Text('Register',
                      style: TextStyle(fontSize: 18, fontWeight: .bold, color: Colors.white)),
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    const Text('Have an account?', style: TextStyle(fontSize: 18)),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Sign In',
                          style: TextStyle(fontWeight: .bold, fontSize: 18, color: AppColors.primary)),
                    ),
                  ],
                ),
                const SizedBox(height: 120),
                const Center(
                  child: Column(
                    children: [
                      Text('By clicking Register, you agree to our',
                          style: TextStyle(color: Colors.grey, fontWeight: .bold)),
                      Text('Terms and Data Policy.',
                          style: TextStyle(color: AppColors.primary, fontWeight: .bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

