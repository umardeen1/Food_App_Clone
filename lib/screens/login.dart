import 'package:flutter/material.dart';
import 'package:food_app/screens/bottomnavbar.dart';
import 'package:food_app/screens/forgotpass.dart';
//import 'package:food_app/screens/home.dart';
import 'package:food_app/screens/signup.dart';
import 'package:food_app/uihelper/uihelper.dart';

class MyLogin extends StatefulWidget {
  const MyLogin({super.key});

  @override
  State<MyLogin> createState() => _MyLoginState();
}

class _MyLoginState extends State<MyLogin> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _rememberMe = false;
  bool obscureText = true;

  onPressed() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => BottomNavBar()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                UiHelper.CustomImage(img: "signin1.png"),
                SizedBox(height: 10),
                UiHelper.CustomText(
                  text: "Login ",
                  fontsize: 20,
                  color: Colors.black,
                  fontweight: FontWeight.bold,
                  fontfamily: "bold",
                ),
                SizedBox(height: 10),
                UiHelper.CustomText(
                  text: "Please Sign in To Your Existing Account ",
                  fontsize: 15,
                  color: Colors.black,
                  fontweight: FontWeight.normal,
                  fontfamily: "regular",
                ),

                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Enter your email",
                          labelText: "EMAIL",
                          fillColor: Color(0xffF0F5FA),
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),

                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Email cannot be empty";
                          } else
                            return null;
                        },
                      ),
                      SizedBox(height: 20),

                      TextFormField(
                        obscureText: obscureText,
                        decoration: InputDecoration(
                          hintText: "Enter Your Password ",
                          labelText: "PASSWORD",
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                          filled: true,
                          fillColor: Color(0xffF0F5FA),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                obscureText = !obscureText;
                              });
                            },

                            icon: Icon(
                              obscureText
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "password cannot be empty";
                          } else if (value.length < 6) {
                            return "Passeord Length cannot be less then 6 ";
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),

                Row(
                  children: [
                    SizedBox(width: 10),
                    Checkbox(
                      value: _rememberMe,
                      onChanged: (bool? value) {
                        setState(() {
                          _rememberMe = value ?? false;
                        });
                      },
                    ),
                    UiHelper.CustomText(
                      text: "Remeber Me",
                      fontsize: 15,
                      color: Colors.black,
                      fontweight: FontWeight.normal,
                      fontfamily: "",
                    ),
                    SizedBox(width: 130),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ForgotPassword(),
                          ),
                        );
                      },
                      child: Container(
                        child: UiHelper.CustomText(
                          text: "Forgot Password",
                          fontsize: 15,
                          color: Colors.deepOrange,
                          fontweight: FontWeight.normal,
                          fontfamily: "",
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    fixedSize: Size(350, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    onPressed();
                  },
                  child: UiHelper.CustomText(
                    text: "LOG IN ",
                    fontsize: 15,
                    color: Colors.white,
                    fontweight: FontWeight.bold,
                    fontfamily: "",
                  ),
                ),
                // InkWell(
                //   onTap: () {},
                //   child: Container(
                //     height: 60,
                //     width: 350,

                //     decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(10),
                //       color: Colors.deepOrange,
                //     ),
                //     child: Center(
                //       child: UiHelper.CustomText(
                //         text: "LOG IN ",
                //         fontsize: 15,
                //         color: Colors.white,
                //         fontweight: FontWeight.bold,
                //       ),
                //     ),
                //   ),
                // ),
                SizedBox(height: 40),
                Row(
                  children: [
                    SizedBox(width: 60),
                    UiHelper.CustomText(
                      text: "Don’t have an account?",
                      fontsize: 16,
                      color: Color(0xff646982),
                      fontweight: FontWeight.normal,
                    ),
                    SizedBox(width: 15),

                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => MySignup()),
                        );
                      },
                      child: Container(
                        child: UiHelper.CustomText(
                          text: "SIGN UP",
                          fontsize: 14,
                          color: Color(0xffFF7622),
                          fontweight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  height: 120,
                  width: 250,
                  child: Column(
                    children: [
                      UiHelper.CustomText(
                        text: "Or",
                        fontsize: 15,
                        color: Color(0xff000000),
                        fontweight: FontWeight.normal,
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/fb.webp",
                            height: 80,
                            width: 80,
                          ),
                          SizedBox(width: 10),
                          Image.asset(
                            "assets/images/twitter.png",
                            height: 40,
                            width: 40,
                          ),
                          SizedBox(width: 10),
                          Image.asset(
                            "assets/images/apple.jpeg",
                            height: 80,
                            width: 80,
                          ),
                        ],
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
