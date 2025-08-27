import 'package:flutter/material.dart';
import 'package:questify/routes.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool _isLoginHovered = false;
  bool _isSignUpHovered = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://i.pinimg.com/736x/7a/63/b2/7a63b27c4a22e518125e0e9adb743faf.jpg',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Login Diamond Button
              MouseRegion(
                onEnter: (_) => setState(() => _isLoginHovered = true),
                onExit: (_) => setState(() => _isLoginHovered = false),
                child: Transform.rotate(
                  angle: 0.785398, // 45 degrees in radians
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 120.0,
                    height: 120.0,
                    margin: const EdgeInsets.symmetric(vertical: 20.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.0),
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.withOpacity(_isLoginHovered ? 0.5 : 0.3),
                          Colors.lightBlue.withOpacity(
                            _isLoginHovered ? 0.4 : 0.2,
                          ),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: Colors.white.withOpacity(
                          _isLoginHovered ? 0.7 : 0.4,
                        ),
                        width: 2.0,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(
                            255,
                            63,
                            70,
                            75,
                          ).withOpacity(0.5),
                          blurRadius: _isLoginHovered ? 20.0 : 12.0,
                          offset: const Offset(0, 8.0),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.login);
                        },
                        borderRadius: BorderRadius.circular(16.0),
                        child: Container(
                          alignment: Alignment.center,
                          child: Transform.rotate(
                            angle: -0.785398, // Counter-rotate text
                            child: const Text(
                              'LOGIN',
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16.0),

              // Sign Up Diamond Button
              MouseRegion(
                onEnter: (_) => setState(() => _isSignUpHovered = true),
                onExit: (_) => setState(() => _isSignUpHovered = false),
                child: Transform.rotate(
                  angle: 0.785398, // 45 degrees in radians
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 120.0,
                    height: 120.0,
                    margin: const EdgeInsets.symmetric(vertical: 20.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.0),
                      gradient: LinearGradient(
                        colors: [
                          Colors.blue.withOpacity(_isSignUpHovered ? 0.5 : 0.3),
                          Colors.indigo.withOpacity(
                            _isSignUpHovered ? 0.4 : 0.2,
                          ),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: Colors.white.withOpacity(
                          _isSignUpHovered ? 0.7 : 0.4,
                        ),
                        width: 2.0,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(
                            255,
                            87,
                            88,
                            95,
                          ).withOpacity(0.5),
                          blurRadius: _isSignUpHovered ? 20.0 : 12.0,
                          offset: const Offset(0, 8.0),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          // Navigate to sign up page (you can create this route later)
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Sign Up functionality to be implemented',
                              ),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(16.0),
                        child: Container(
                          alignment: Alignment.center,
                          child: Transform.rotate(
                            angle: -0.785398, // Counter-rotate text
                            child: const Text(
                              'SIGN UP',
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
