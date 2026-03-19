import 'package:bazar/auth/sign_up.dart';
import 'package:bazar/basic_app/home.dart';
import 'package:flutter/material.dart';

import '../helpers/widgets.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController conroller1=TextEditingController();

  TextEditingController conroller2=TextEditingController();

  GlobalKey<FormState> key1= GlobalKey();

  bool obsecure0 = true;

  Widget icon0 = Icon(Icons.visibility_off);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Form(
              key: key1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40),
                  onboardingtitle('Welcome Back👋'),
                  onboardingdesc('Sign to your account'),
                  SizedBox(height: 32),
                  Text(
                    'Email',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF121212),
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: SizedBox(
                      width: 327,
                      height: 80,
                      child: customtextformfield(
                          hint: 'Your email',
                        controller: conroller1 ,
                        isobseure: false,
                        validator: (value){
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
                  SizedBox(height: 18),
                  Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF121212),
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: SizedBox(
                      width: 327,
                      height: 80,
                      child: customtextformfield(
                        hint: 'Your password',
                        suffix: IconButton(
                          onPressed: () {
                            setState(() {
                              if (obsecure0 == true) {
                                obsecure0 = false;
                                icon0 = Icon(Icons.visibility);
                              } else {
                                obsecure0 = true;
                                icon0 = Icon(Icons.visibility_off);
                              }
                            });
                          }, icon: icon0,
                        ),
                        controller: conroller2,
                        isobseure: obsecure0,
                        validator: (value1) {
                    if (value1!.isEmpty) {
                    return "Password is required";
                    } else if (value1.length < 8) {
                    return 'Must be larger than 8';
                    } else {
                    return null;
                    }
                    }
          
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forget Pasword?',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF54408C),
                      ),
                    ),
                  ),
                  SizedBox(height: 18),
                  SizedBox(
                    width: 327,
                    height: 56,
                    child: coustomelevatedbutton(
                        (){
                          if (key1.currentState!.validate()) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (con) {
                                  return Home();
                                },
                              ),
                            );
                          }
                        },
                        'Login'
                    ),
          
                  ),
                  SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don\'t have an account?',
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
                                  builder: (_){
                                    return SignUp();
                                  }
                              )
                          );
                        },
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF54408C),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  Row(
                    children: [
                      SizedBox(
                        width: 150,
                        child: Divider(
                          thickness: 1,
                          color: Color(0xFFE8E8E8),
                          endIndent: 8,
                        ),
                      ),
                      Text(
                        'Or with',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFA6A6A6),
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: Divider(
                          thickness: 1,
                          color: Color(0xFFE8E8E8),
                          indent: 8,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: 327,
                    height: 56,
                    child: signwithbutton(
                      'Sign in with Google',
                      'assets/Icons/Google.png',
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: 327,
                    height: 56,
                    child: signwithbutton(
                      'Sign in with Apple',
                      'assets/Icons/Apple.png',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
