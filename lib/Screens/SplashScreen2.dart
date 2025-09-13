import 'package:flutter/material.dart';
import 'package:flutter_application_2/Screens/HomeScreen.dart';
import 'package:flutter_application_2/Screens/RegisterScreen.dart';
import 'package:flutter_application_2/Screens/loginScreen.dart';
import 'splashscreen1.dart'; // For "Back" navigation

class SplashScreen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Image with fixed height for better layout control
                Image.asset("assets/images/splash3.png", height: 200),

                SizedBox(height: 30),

                // Title
                Text(
                  "Free Delivery",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 20),

                // Description text
                Text(
                  "It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),

                SizedBox(height: 40),

                // Button full width
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                    ),
                    child: Text(
                      "Let's Shop",
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomAppBar(
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Back button
              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => SplashScreen1()),
                  );
                },
                child: Text(
                  "Back",
                  style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                ),
              ),

              // Page indicators with proper order for active indicator last
              Row(
                children: [
                  Container(
                    height: 12,
                    width: 12,
                    decoration: BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
                  ),
                  SizedBox(width: 12),
                  Container(
                    height: 12,
                    width: 12,
                    decoration: BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
                  ),
                  SizedBox(width: 12),
                  Container(
                    height: 10,
                    width: 20,
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
