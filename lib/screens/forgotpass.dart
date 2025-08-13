import 'package:flutter/material.dart';
import 'package:food_app/screens/bottomnavbar.dart';
//import 'package:food_app/screens/home.dart';
import 'package:food_app/uihelper/uihelper.dart';

class ForgotPassword extends StatelessWidget {
  ForgotPassword({super.key});

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  validate(BuildContext context) {
    if (_formkey.currentState!.validate()) {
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
            key: _formkey,
            child: Column(
              children: [
                UiHelper.CustomImage(img: "signin1.png"),
                SizedBox(height: 10),
                UiHelper.CustomText(
                  text: "Forgot Password",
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
                SizedBox(height: 40),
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
                    ],
                  ),
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    fixedSize: Size(350, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    validate(context);
                  },
                  child: UiHelper.CustomText(
                    text: "SEND CODE",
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
