import 'package:flutter/material.dart';
import 'cv_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 192, 207, 210),
              Color.fromARGB(255, 42, 98, 105),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            /// MAIN CARD (background layer)
            Container(
              margin: const EdgeInsets.fromLTRB(45, 180, 45, 24),
              padding: const EdgeInsets.fromLTRB(20, 90, 20, 30),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'YOEM DANET',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 42, 98, 105),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Telecommunication & Network Engineering Student',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),
                  //const SizedBox(height: 16),
                  // const Text(
                  //   'WELCOME',
                  //   style: TextStyle(
                  //     letterSpacing: 2,
                  //     fontWeight: FontWeight.w600,
                  //   ),
                  // ),
                  const SizedBox(height: 20),

                  Column(
                    children: [
                      // Gradient text
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [
                            Color.fromARGB(255, 42, 98, 105),
                            Color.fromARGB(255, 120, 170, 180),
                          ],
                        ).createShader(bounds),
                        child: const Text(
                          'WELCOME',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: Colors.white, // required for ShaderMask
                            letterSpacing: 4,
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Underline / divider
                      const SizedBox(
                        width: 80,
                        child: Divider(
                          thickness: 2,
                          color: Color.fromARGB(255, 42, 98, 105),
                        ),
                      ),
                    ],
                  ),


                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color.fromARGB(255, 42, 98, 105),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CVScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Get to Know Me',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// PROFILE IMAGE (top layer)
            const Positioned(
              top: 90,
              child: CircleAvatar(
                radius: 68,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 64,
                  backgroundImage: AssetImage('assets/profile.1.jpg'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
