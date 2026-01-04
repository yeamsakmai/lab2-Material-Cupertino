import 'package:flutter/material.dart';
import 'package:rupp_project1/home/view/home_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: double.infinity,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20), // adjust radius as needed
                  bottomRight: Radius.circular(20),
                ),
                child: Image.asset(
                  'assets/images/Screenshot 2025-10-02 204353.png',
                  fit: BoxFit
                      .fitWidth, // keeps full width and maintains aspect ratio
                ),
              ),
            ),
            const SizedBox(height: 50),
            const Text(
              '''Watch movie and read 
        original books''',
              style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.all(Radius.circular(50))),
                ),
                const SizedBox(width: 30),
                Container(
                  width: 10,
                  height: 10,
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.all(Radius.circular(50))),
                ),
                const SizedBox(width: 30),
                Container(
                  width: 10,
                  height: 10,
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                      color: Colors.yellow,
                      borderRadius: BorderRadius.all(Radius.circular(50))),
                )
              ],
            ),
            const SizedBox(height: 50),
            SizedBox(
              width: double.infinity, // makes the button full width
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  padding: const EdgeInsets.symmetric(
                      vertical: 15), // only vertical padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Start",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            RichText(
              text: const TextSpan(
                text: "Already have an account? ",
                style: TextStyle(color: Colors.white, fontSize: 14),
                children: [
                  TextSpan(
                    text: "Sign In",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
