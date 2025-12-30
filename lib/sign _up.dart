import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Sign_up(),
    );
  }
}

class Sign_up extends StatelessWidget {
  var emailText = TextEditingController();
  var passText = TextEditingController();
  var nameText=TextEditingController();
  final FirebaseAuth _auth=FirebaseAuth.instance;
  Future<void> signUpUser(BuildContext context,  confirmPassTController, dynamic emailController)  async {
    if (passText.text != confirmPassTController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    try {
      await _auth.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passText.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Account Created Successfully")),
      );

      Navigator.pop(context); // go back to login page

    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Signup Failed")),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign up")),
      body: Padding(padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              decoration: InputDecoration(
                hintText: 'Email',
                border: OutlineInputBorder(),
              ), keyboardType: TextInputType.text,
            ),
            SizedBox(height: 15),
            TextField(
              decoration: InputDecoration(
                hintText: 'Pasword',
                border: OutlineInputBorder(),

              ),
              obscureText: true,
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: () {}, child: Text('Sign up',)),
            SizedBox(height: 10,),
            TextButton(
                onPressed: () {}, child: Text('Already have an account')),
            SizedBox(height: 10,),
            OutlinedButton(onPressed: () {},

                child: Text('Sign up with google')),
          ],
        ),

      ),

    );
  }
}