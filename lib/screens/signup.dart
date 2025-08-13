import 'package:flutter/material.dart';
import 'package:food_app/screens/bottomnavbar.dart';
//import 'package:food_app/screens/home.dart';
import 'package:food_app/uihelper/uihelper.dart';

class MySignup extends StatefulWidget {
  const MySignup({super.key});

  @override
  State<MySignup> createState() => _MySignupState();
}

class _MySignupState extends State<MySignup> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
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
                UiHelper.CustomImage(img: "signup2.png"),

                SizedBox(height: 20),
                UiHelper.CustomText(
                  text: "Sign Up ",
                  fontsize: 20,
                  color: Colors.black,
                  fontweight: FontWeight.bold,
                  fontfamily: "bold",
                ),
                SizedBox(height: 10),
                UiHelper.CustomText(
                  text: "Please sign up to get started ",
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
                          hintText: "Enter your Name",
                          labelText: "NAME",
                          fillColor: Color(0xffF0F5FA),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Name cannot be empty";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Enter your email",
                          labelText: "EMAIL",
                          fillColor: Color(0xffF0F5FA),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        ),
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Email cannot be empty";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        obscureText: obscureText,
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Enter your Password",
                          labelText: "PASSWORD",
                          fillColor: Color(0xffF0F5FA),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),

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
                            return "Password cannot be empty";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      TextFormField(
                        obscureText: obscureText,
                        decoration: InputDecoration(
                          filled: true,
                          hintText: "Enter your Re-Type Password",
                          labelText: "RE-TYPE PASSWORD",
                          fillColor: Color(0xffF0F5FA),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 20),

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
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
