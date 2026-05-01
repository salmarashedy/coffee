import 'package:flutter/material.dart';

import 'details_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          //layer1
          Image.asset("assets/images/login_screen.png",width: double.infinity,fit: BoxFit.cover,),
          //layer2
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 46.0 , vertical: 100) ,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("Coffee so good, your taste buds will love it.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text("The best grain, the finest roast, the powerful flavor.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                InkWell(
                  onTap: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
                  },
                  child: Container(
                    width: 312,
                    height: 54,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/logos/google_logo.png"),
                        SizedBox(
                          width: 10,
                        ),
                        Text("Continue with Google",
                          style: TextStyle(
                              color: Color.fromRGBO(0, 0, 0, 0.54),
                              fontWeight: FontWeight.w500,
                              fontSize: 20
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}