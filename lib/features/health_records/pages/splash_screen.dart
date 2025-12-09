import 'package:flutter/material.dart';
import 'login_page.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(
        255,
        250,
        245,
        255,
      ), // Light purple background
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            Image.asset('assets/logo.png', width: 180, height: 80),
            SizedBox(height: 20),
            Center(child: Image.asset('assets/health_image.png', height: 180)),
            SizedBox(height: 5),
            Text(
              'Welcome to HealthMate',
              style: TextStyle(
                fontFamily: 'TheSeason', // Custom font
                fontWeight: FontWeight.bold, // Bold for title
                fontSize: 24,
                color: Colors.deepPurple,
              ),
            ), // Title color
            Text(
              'Your companion for a healthier lifestyle.',
              style: TextStyle(fontSize: 10),
            ),
            SizedBox(height: 25),
            SizedBox(
              width: 150,
              child: Ink(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF004AAD),
                      Color(0xFFCB6CE6),
                    ], // gradient colors
                    begin: Alignment.centerLeft, // start from left
                    end: Alignment.centerRight, // end at right → 90° horizontal
                  ),
                  borderRadius: BorderRadius.circular(
                    10,
                  ), // rounded corners radius 10
                ),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.transparent, // make button itself transparent
                    shadowColor: Colors.transparent, // remove button shadow
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // same radius
                    ),
                  ),
                  child: Text(
                    'Get Started',
                    style: TextStyle(
                      fontFamily: 'Poppins', // same as description
                      fontSize: 16,
                      color: Colors.white, // white text
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
