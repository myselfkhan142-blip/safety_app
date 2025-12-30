import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
/*import 'dart:async';*/
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  var emailText = TextEditingController();
  var passText = TextEditingController();

  final FirebaseAuth _auth=FirebaseAuth.instance;
  Future<void> loginUser(BuildContext context) async{
    try {
      await _auth.signInWithEmailAndPassword(
        email: emailText.text.trim(),
        password: passText.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Successful")),
      );

      // TODO: Navigate to Dashboard here

    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Login Failed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    throw UnimplementedError();
  }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Login")),
        body: Container(
            decoration: BoxDecoration(
              color: Colors.grey,

            ),
            child: Center(
                child: Container(
                  width: 320,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.person, size: 50, color: Colors.grey,),
                      SizedBox(height: 20,),
                      Text('User login',
                          style: TextStyle(fontSize: 24, color: Colors.white)),
                      TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          hintText: 'Email id',

                        ),


                      ),
                      SizedBox(height: 20,),
                      TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock),
                          hintText: 'Pasword',

                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text('Remember me'),
                            ],
                          ),
                          TextButton(
                              onPressed: () {}, child: Text('Forgot Pasword')),
                        ],
                      ),
                      SizedBox(height: 20,),
                      ElevatedButton(onPressed: () {}, child: Text('Login'))


                    ],
                  ),

                )
            )
        )
    );
  }
