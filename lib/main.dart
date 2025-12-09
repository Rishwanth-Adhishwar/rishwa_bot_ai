import 'package:flutter/material.dart';
import 'package:rishwa_bot_ai/sscreen.dart';
import 'package:sizer/sizer.dart';
void main()
{
  runApp(RishwaBot());
}

class RishwaBot extends StatelessWidget {
  const RishwaBot({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation,deviceType) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: SplashScreen(),
        );
      }
    );
  }
}




