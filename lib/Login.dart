import 'package:final_ieee/signUp.dart';
import 'package:flutter/material.dart';
import 'package:final_ieee/Home.dart';
class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController controller = TextEditingController();

  TextEditingController controller1 = TextEditingController();

  GlobalKey<FormState> key = GlobalKey();

  bool m = true;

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
                Text(
                  'Welcome Back 👋',
                  style: TextStyle(fontSize: 28, fontWeight: .bold),
                ),
                SizedBox(height: 6),
                Text(
                  'Sign to your account',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text('Email',style: TextStyle(fontSize: 18,fontWeight: .bold),),
                ),
                TextFormField(
                  validator: (value) => EmailValidator(value!).isValidEmail()
                      ? null
                      : "Not valid",
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: "Your email",
                    hintStyle: TextStyle(
                      color: Colors.grey,
                    ),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.green, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text('Password',style: TextStyle(fontSize: 18,fontWeight: .bold),),
                ),
                TextFormField(
                  validator: (value) => value!.length < 8 ? "Not valid" : null,
                  controller: controller1,
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          m = !m;
                        });
                      },
                      icon: m
                          ? Icon(Icons.visibility)
                          : Icon(Icons.visibility_off_outlined),
                    ),
                    hintText: "Password",
                    hintStyle: TextStyle(
                      color: Colors.grey,
                    ),
                    fillColor: Colors.grey.shade300,
                    filled: true,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.green, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.red, width: 2),
                    ),
                  ),
                  obscureText: m ? false : true,
                ),
                TextButton(
                  onPressed: () {},
                  child: Padding(
                    padding: const EdgeInsets.only(left: 0),
                    child: Text(
                      'Forget Password?',
                      style: TextStyle(
                        fontWeight: .bold,
                        fontSize: 16,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                MaterialButton(
                  color: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minWidth: double.infinity,
                  height: 50,
                  elevation: 10,
                  onPressed: () {
                    if (key.currentState!.validate()) {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    }
                  },
                  child: const Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: .center,
                  children: [
                    Text(
                      'Don`t have an accout?',
                      style: TextStyle(fontSize: 18,color: Colors.grey,),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(builder: (context) => signUp()),
                        );
                      },
                      child: Text(
                        'Sign up',
                        style: TextStyle(
                          fontWeight: .bold,
                          fontSize: 18,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 2,
                        endIndent: 4,
                        color: Colors.grey.shade400,
                      ),
                    ),
                    Text(
                      "Or with",
                      style: TextStyle(color: Colors.grey.shade400),
                    ),
                    Expanded(
                      child: Divider(
                        thickness: 2,
                        indent: 4,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                MaterialButton(
                  color: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(color: Colors.grey.shade400),
                  ),
                  minWidth: double.infinity,
                  height: 50,
                  elevation: 0,
                  onPressed: () {},
                  child:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/Google.png',
                        height: 24,
                        width: 24,
                      ),
                      SizedBox(
                        width: 12,
                      ),
                      Text(
                        "Sign in with Google",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),

                ),
                SizedBox(height: 10),
                MaterialButton(
                  color: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: BorderSide(color: Colors.grey.shade400),
                  ),
                  minWidth: double.infinity,
                  height: 50,
                  elevation: 0,
                  onPressed: () {},
                  child:
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.apple_rounded),
                      SizedBox(
                        width: 15,
                      ),
                      Text(
                        "Sign in with ِApple",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                        ),
                      ),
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


extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}
