import 'dart:convert';
import 'dart:ffi';
import 'package:cosmic_learning/features/data/models/profileModel/UserIdentification.dart';
import 'package:flutter/material.dart';
import '../Presentation/Screens/DashBoard/MainWindow.dart';

import 'package:http/http.dart' as http;
class CosmicLearning extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SignUpPage(),
    );
  }
}

class SignUpPage extends StatefulWidget {
  @override
  SignUpState createState() => SignUpState();
}

class SignUpState extends State<SignUpPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
 late bool successfulAdd = false;
  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool isLoading = false;
  int? userId;

  Future<void> createUserWithEmailAndPassword() async {

    setState(() => isLoading = true);
     final response = await http.post(
        Uri.parse("http://10.0.2.2:8080/addUser"),
        headers: <String, String>{

          'Content-Type' : 'application/json; charset=UTF-8',

        },
        body: jsonEncode(<String, dynamic>{

          "userName" : fullnameController.text,
          "email" : emailController.text,
          "password" : passwordController.text

        })
    );
     if(response.statusCode==201 || response.statusCode==200){

       successfulAdd = true;
       userId = int.parse(response.body);
       Identification.uId = userId;
     }

    setState(() => isLoading = false);

  }
  InputDecoration textFieldDecoration(String label) {
    return InputDecoration(
      labelText: "Enter $label",
      labelStyle: TextStyle(color: Colors.black54),
      contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.blueAccent, width: 2),
      ),
      filled: false,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    fullnameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.withOpacity(0.6), Colors.purple.withOpacity(0.4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
          child: Column(
            children: [
              Text(
                "Sign Up",
                style: TextStyle(
                  fontSize: screenHeight * 0.05,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: screenHeight * 0.04),


              Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                child: TextFormField(
                  controller: fullnameController,
                  decoration: textFieldDecoration("Full Name"),
                ),
              ),


              Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                child: TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: textFieldDecoration("Email"),
                ),
              ),


              Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                child: TextFormField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: textFieldDecoration("Password").copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(hidePassword ? Icons.visibility_off : Icons.visibility),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    ),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                child: TextFormField(
                  controller: confirmPasswordController,
                  obscureText: hideConfirmPassword,
                  decoration: textFieldDecoration("Confirm Password").copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(hideConfirmPassword ? Icons.visibility_off : Icons.visibility),
                      onPressed: () {
                        setState(() {
                          hideConfirmPassword = !hideConfirmPassword;
                        });
                      },
                    ),
                  ),
                ),
              ),

              SizedBox(height: screenHeight * 0.04),


              GestureDetector(
                onTap: () async {

                  if (passwordController.text != confirmPasswordController.text) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Passwords do not match")),
                    );
                  }else{
                      await createUserWithEmailAndPassword();
                  }

                  print(successfulAdd);
                  if(successfulAdd){

                    Navigator.push(context,
                    MaterialPageRoute(builder: (context)=> Dashboard()));

                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text("error creating account")

                      )
                    );

                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Colors.deepPurple, Colors.blueAccent]),
                    borderRadius: BorderRadius.circular(35),
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4))],
                  ),
                  child: Center(
                    child: isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                      "Sign Up",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account? ", style: TextStyle(color: Colors.white, fontSize: 16)),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Sign In",
                      style: TextStyle(
                        color: Colors.blueAccent,
                        fontSize: 16,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}