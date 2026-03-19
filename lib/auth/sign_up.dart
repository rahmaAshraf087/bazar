import 'package:bazar/auth/login.dart';
import 'package:flutter/material.dart';

import '../helpers/widgets.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final GlobalKey<FormState> key2 = GlobalKey();

  final TextEditingController conroller3 = TextEditingController();

  final TextEditingController conroller4 = TextEditingController();

  final TextEditingController conroller5 = TextEditingController();

  bool obsecure1 = true;

  Widget icon1 = Icon(Icons.visibility_off);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back, size: 30),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: key2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  onboardingtitle('Sign Up'),
                  onboardingdesc('Create account and choose favorite menu'),
                  SizedBox(height: 25),
                  Text(
                    'Name',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF121212),
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: SizedBox(
                      width: 327,
                      height: 65,
                      child: customtextformfield(
                        hint: 'Your name',
                        isobseure: false,
                        controller: conroller3,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Required";
                          } else if (value.length < 3) {
                            return "Must be more than 3 characters";
                          } else {
                            return null;
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF121212),
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: SizedBox(
                      width: 327,
                      height: 65,
                      child: customtextformfield(
                        hint: 'Your email',
                        isobseure: false,
                        controller: conroller4,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "required";
                          }
                          if (!(value.contains('@'))) {
                            return "Must contain @";
                          } else {
                            return null;
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF121212),
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: SizedBox(
                      width: 327,
                      height: 65,
                      child: customtextformfield(
                        hint: 'Your password',
                        suffix: IconButton(
                          onPressed: () {
                            setState(() {
                              if (obsecure1 == true) {
                                obsecure1 = false;
                                icon1 = Icon(Icons.visibility);
                              } else {
                                obsecure1 = true;
                                icon1 = Icon(Icons.visibility_off);
                              }
                            });
                          },
                          icon: icon1,
                        ),
                        isobseure: obsecure1,
                        controller: conroller5,
                        validator: (value2) {
                          if (value2!.isEmpty) {
                            return 'Required';
                          } else if (value2.length < 8) {
                            return 'Must be more than 8';
                          } else {
                            return null;
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  SizedBox(
                    width: 327,
                    height: 56,
                    child: coustomelevatedbutton(() {
                      if (key2.currentState!.validate()) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) {
                              return Login();
                            },
                          ),
                        );
                      }
                    }, 'Register'),
                  ),
                  SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Have an account?',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFA6A6A6),
                        ),
                      ),
                      SizedBox(width: 0),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) {
                                return Login();
                              },
                            ),
                          );
                        },
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF54408C),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 80),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'By clicking Register, you agree to our',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: Color(0xFFA6A6A6),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Terms and Data Policy.',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: Color(0xFF54408C),
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
