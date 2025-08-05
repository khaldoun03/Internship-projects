import 'package:flutter/material.dart';
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

final _formKey = GlobalKey<FormState>();
final TextEditingController _emailController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();

class _LoginState extends State<Login> {
  String? _checkEmail(value) {
    if (value!.isEmpty) {
      return "Email can't be empty";
    }
    if (!value.contains('@')) {
      return "The email missing @";
    }
    if (value.contains(" ")) {
      return "The email can't contain space";
    }
    return null;
  }

  String? _checkPassword(value) {
    if (value!.isEmpty) {
      return "Password can't be empty";
    }
    if (value.contains(" ")) {
      return "The password can't contain space";
    }
    if (value.length < 6) {
      return "The password must be at least 6 characters long";
    }
    return null;
  }

  void _handleSignin () async {
    if(_formKey.currentState!.validate()){
      Navigator.pushNamed(context, '/HomePage');  // Add the '/' prefix
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            "To Do list",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          ),
          centerTitle: true,
        ),
        body: Form(
            key: _formKey,
            child: Column(
              children: [
                Text(
                  "welcome",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: _emailController,
                  validator: _checkEmail,
                  decoration: InputDecoration(
                    labelText: "Email",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(
                      Icons.email,
                      color: Colors.red,
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.blue)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.blue)),
                  ),
                  style: TextStyle(color: Colors.black),
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: _passwordController,
                  validator: _checkPassword,
                  decoration: InputDecoration(
                    labelText: "Password",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(
                      Icons.lock,
                      color: Colors.grey,
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.red)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(color: Colors.red)),
                  ),
                  style: TextStyle(color: Colors.black),
                  obscureText: true,
                ),
                SizedBox(
                  height: 10,
                ),
                Align(
                  alignment: Alignment.center,
                  child: ElevatedButton(
                    onPressed: _handleSignin,
                    style: TextButton.styleFrom(
                        foregroundColor: Colors.blue,
                        padding: EdgeInsets.all(20),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(color: Colors.blue, width: 2))),
                    child: Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                )
              ],
            )));
  }
}
