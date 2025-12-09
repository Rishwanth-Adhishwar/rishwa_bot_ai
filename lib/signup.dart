import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import 'chat.dart';
class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool _obscureText=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 10.h,),
            Center(
              child: Container(
                height: 10.h,
                width: 70.w,
                child: Center(
                  child: Text("SIGN UP",
                    style: TextStyle(color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.sp),),
                ),
              ),
            ),
            SizedBox(height: 10.h,),
            Container(width: 85.w,
              height: 5.h,
              decoration: BoxDecoration(color: Colors.white,),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Enter Your Email",
                  ),
                ),
              ),
            ),
            SizedBox(height: 5.h,),
            Container(width: 85.w,
              height: 5.h,
              decoration: BoxDecoration(color: Colors.white,),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: passwordController,
                  obscureText: _obscureText,
                  decoration: InputDecoration(suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      _obscureText=!_obscureText;
                    });
                  },
                      icon: Icon(Icons.remove_red_eye,color: Colors.black,)),
                    border: InputBorder.none,
                    hintText: "Enter New Password",
                  ),
                ),
              ),
            ),
            SizedBox(height: 5.h,),
            Container(width: 85.w,
              height: 5.h,
              decoration: BoxDecoration(color: Colors.white,),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: confirmPasswordController,
                  obscureText: _obscureText,
                  decoration: InputDecoration(suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      _obscureText=!_obscureText;
                    });
                  },
                      icon: Icon(Icons.remove_red_eye,color: Colors.black,)),
                    border: InputBorder.none,
                    hintText: "Confirm Your Password",
                  ),
                ),
              ),
            ),

            SizedBox(height: 15.h,),
            Container(
              width: 60.w,
              height: 5.h,
              child:
              ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage()));
                  },
                  child:
                  Text("SIGN UP",
                    style: TextStyle(color: Colors.blue,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold),)),
            ),

          ],
        ),
      ),
    );
  }
}
