import 'package:final_ieee/data/database.dart';
import 'package:flutter/material.dart';
import 'package:final_ieee/widgets/form_fields.dart';
import 'package:final_ieee/theme/app_theme.dart';
import 'package:final_ieee/screens/sign_up.dart';
import 'package:final_ieee/screens/home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  GlobalKey<FormState> key = GlobalKey();
  bool hidden = true;
  final email = TextEditingController();
  final password = TextEditingController();

  Widget socialButton(Widget icon, String text) {
    return MaterialButton(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
        side: BorderSide(color: Colors.grey.shade400),
      ),
      minWidth: double.infinity,
      height: 50,
      elevation: 0,
      onPressed: () {},
      child: Row(
        mainAxisAlignment: .center,
        children: [
          icon,
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 18)),
        ],
      ),
    );
  }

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
                const Text('Welcome Back 👋', style: TextStyle(fontSize: 28, fontWeight: .bold)),
                const SizedBox(height: 6),
                const Text('Sign to your account',
                    style: TextStyle(fontSize: 16, color: Colors.grey)),
                const SizedBox(height: 30),
                fieldLabel('Email'),
                TextFormField(
                  validator: (value) => value!.isValidEmail() ? null : "Not valid",
                  controller: email,
                  decoration: boxDecoration("Your email"),
                ),
                const SizedBox(height: 20),
                fieldLabel('Password'),
                TextFormField(
                  controller: password,
                  obscureText: hidden,
                  validator: (value) => value!.length < 8 ? "Not valid" : null,
                  decoration: boxDecoration(
                    "Password",
                    suffix: IconButton(
                      onPressed: () => setState(() => hidden = !hidden),
                      icon: Icon(hidden ? Icons.visibility_off_outlined : Icons.visibility),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('Forget Password?',
                      style: TextStyle(fontWeight: .bold, fontSize: 16, color: AppColors.primary)),
                ),
                const SizedBox(height: 15),
                MaterialButton(
                  color: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  minWidth: double.infinity,
                  height: 50,
                  onPressed: () async {
                    if (key.currentState!.validate()) {
                      final ok = await loginUser(email.text, password.text);
                      if (!context.mounted) return;
                      if (!ok) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Wrong email or password")),
                        );
                        return;
                      }
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const Home()),
                      );
                    }
                  },
                  child: const Text("Login",
                      style: TextStyle(color: Colors.white, fontWeight: .bold, fontSize: 18)),
                ),
                const SizedBox(height: 10),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text('Don’t have an account?',
                        style: TextStyle(fontSize: 18, color: Colors.grey)),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUp()),
                      ),
                      child: const Text('Sign up',
                          style: TextStyle(fontWeight: .bold, fontSize: 18, color: AppColors.primary)),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                socialButton(
                  Image.asset('assets/images/Google.png', height: 24, width: 24),
                  "Sign in with Google",
                ),
                const SizedBox(height: 10),
                socialButton(const Icon(Icons.apple_rounded), "Sign in with Apple"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
