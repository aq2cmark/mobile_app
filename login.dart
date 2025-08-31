import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:personal/forgot.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const LoginScreen());
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: <Color>[Color(0xff4776e6), Color(0xff8e54e9)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(50),
              width: 450,
              height: 481,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  Column(
                    children: [
                      Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontFamily: 'WorkSans',
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          color: Color(0xff5271ff),
                          height: 1.0, // This reduces the line height
                        ),
                      ),
                      SizedBox(
                        height: 4,
                      ), // Adjust this to your preferred spacing
                      Text(
                        'to your personal app',
                        style: TextStyle(
                          fontFamily: 'WorkSans',
                          color: Color(0xff5271ff),
                          fontSize: 18,
                          height: 1.0,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Username',
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w200,
                            ),
                          ),
                          SizedBox(height: 5),
                          TextField(
                            decoration: InputDecoration(
                              hintText: 'Enter your username',
                              hintStyle: TextStyle(
                                fontFamily: 'WorkSans',
                                letterSpacing: -1,
                                color: Color(0xffb4b4b4),
                              ),
                              prefixIcon: Icon(
                                Icons.account_circle_outlined,
                                color: Color(0xffb4b4b4),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: Color(0xffb4b4b4),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: Color(0xffb4b4b4),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Password',
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w200,
                            ),
                          ),
                          SizedBox(height: 5),
                          TextField(
                            obscureText: true,
                            decoration: InputDecoration(
                              hintText: 'Enter your password',
                              hintStyle: TextStyle(
                                fontFamily: 'WorkSans',
                                letterSpacing: -1,
                                color: Color(0xffb4b4b4),
                              ),
                              prefixIcon: Icon(
                                Icons.lock,
                                color: Color(0xffb4b4b4),
                              ),
                              suffixIcon: Icon(
                                Icons.visibility,
                                color: Color(0xffb4b4b4),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: Color(0xffb4b4b4),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: Color(0xffb4b4b4),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Align(
                            alignment: Alignment.centerRight,
                            child: RichText(
                              text: TextSpan(
                                text: 'Forgot Password',
                                style: TextStyle(
                                  color: Color(0xffb4b4b4),
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w200,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ForgotScreen(),
                                      ),
                                    );
                                  },
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          Container(
                            width: double.infinity,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: const LinearGradient(
                                colors: <Color>[
                                  Color(0xff4776e6),
                                  Color(0xff8e54e9),
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/navbar');
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w200,
                        color: Color(0xffb4b4b4),
                        fontSize: 14,
                      ),
                      children: <TextSpan>[
                        TextSpan(text: "Don't have an account? "),
                        TextSpan(
                          text: 'Sign Up',
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontWeight: FontWeight.w200,
                            color: Color(0xff4776e6),
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushNamed(context, '/register');
                            },
                        ),
                      ],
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
