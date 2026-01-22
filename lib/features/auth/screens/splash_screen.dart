import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffffce3),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 100,right: 26),
                  child: Image.asset(
                    "assets/images/splash.png",
                    fit: BoxFit.cover,
                    height: double.infinity,
                    width: double.infinity,
                  ),
                ),

                Positioned(
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.center,
                     mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Text(
                     "Plan your Day in \n        Details",style: TextStyle(
                         fontSize: 26,color: Colors.black,fontWeight: FontWeight.w700
                       ),
                       )
                     ],
                   ),
                  bottom: 0,right: 0,left: 0,top: 280,)

              ],
            ),
          ),
        ],
      ),
    );
  }
}
