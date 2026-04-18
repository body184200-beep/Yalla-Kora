import 'package:exampel/guest.dart';
import 'package:exampel/signup.dart';
import 'package:flutter/material.dart';
import 'login.dart';

class AuthHome extends StatefulWidget {
  const AuthHome({super.key});

  @override
  State<AuthHome> createState() => _AuthHomeState();
}

class _AuthHomeState extends State<AuthHome>
    with SingleTickerProviderStateMixin {
  bool isDarkMode = true;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _scaleAnimation = Tween<double>(
      begin: 0.9,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildButton({
    required Color color,
    required IconData icon,
    required String text,
    required VoidCallback onPressed,
  }) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            minimumSize: const Size(double.infinity, 55),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            elevation: 8,
          ),
          onPressed: onPressed,
          icon: Icon(icon, color: Colors.white),
          label: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 17),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = isDarkMode ? Colors.black : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black87;
    final accentColor = isDarkMode ? Colors.greenAccent : Colors.green;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Yalla Kora",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: accentColor,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: accentColor,
            ),
            onPressed: () {
              setState(() {
                isDarkMode = !isDarkMode;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 80),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: accentColor.withOpacity(0.6),
                    blurRadius: 25,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 70,
                backgroundColor: accentColor,
                child: CircleAvatar(
                  radius: 65,
                  backgroundImage: NetworkImage(
                    "data:image/jpeg;base64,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"
                    "U/gkcJFjXx8kPvv7f8Ah+DTZ+R8v4xwmfVrHYu3w3L13zaEJVJwhCWS/9k=",
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            Text(
              "Welcome to Yalla Kora ⚽",
              style: TextStyle(
                fontSize: 24,
                color: textColor,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(isDarkMode ? 0.05 : 0.2),
                      Colors.white.withOpacity(isDarkMode ? 0.12 : 0.25),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.white.withOpacity(isDarkMode ? 0.1 : 0.2),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: const Offset(0, 15),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      "Get Started",
                      style: TextStyle(
                        fontSize: 22,
                        color: textColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 35),
                    buildButton(
                      color: Colors.greenAccent,
                      icon: Icons.login,
                      text: "Login",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Login(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    buildButton(
                      color: Colors.blueAccent,
                      icon: Icons.person_add,
                      text: "Sign Up",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Signup(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    buildButton(
                      color: Colors.orangeAccent,
                      icon: Icons.person_outline,
                      text: "Start as Guest",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Guest(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: textColor.withOpacity(
                              isDarkMode ? 0.4 : 0.6,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            "OR",
                            style: TextStyle(
                              color: textColor.withOpacity(
                                isDarkMode ? 0.7 : 0.5,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: textColor.withOpacity(
                              isDarkMode ? 0.4 : 0.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 55),
                        side: BorderSide(color: textColor.withOpacity(0.5)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        backgroundColor: Colors.white.withOpacity(
                          isDarkMode ? 0.05 : 0.1,
                        ),
                      ),
                      onPressed: () {},
                      icon: Icon(Icons.g_mobiledata, color: textColor),
                      label: Text(
                        "Continue with Google",
                        style: TextStyle(color: textColor),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
