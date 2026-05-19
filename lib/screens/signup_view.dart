import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_screen.dart';
import 'signup_screen.dart';
import 'colors.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: AppColors.primaryDeep),
          Opacity(
            opacity: 0.12,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
               image: AssetImage("assets/bg.png"),
                  repeat: ImageRepeat.repeat,
                ),
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 60), 

                  // ------- logo with animation and shadow -------
                  ScaleTransition(
                    scale: _animation,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.gold.withAlpha(76), 
                            blurRadius: 40,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        "assets/logo.png", 
                        height: 160, 
                      ),
                    ),
                  ),
                  Transform.translate(
                    offset: const Offset(0, 15), 
                    child: Column(
                      children: [
                         Text(
                          "CRAVING BITES",
                          style: GoogleFonts.cinzel(
                            fontSize: 27,
                            fontWeight: FontWeight.w600,
                            color: AppColors.gold,
                            letterSpacing: 2.5,
                            height: 1.2,
                          ),
                        ),

                        const SizedBox(height: 12),
                        const GoldDivider(),
                        const SizedBox(height: 12),

                        Text(
                          "Satisfy your cravings now",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.white.withAlpha(204),
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // ----- buttons section with padding from the bottom -----
                  Padding(
                    padding: const EdgeInsets.only(bottom: 60),
                    child: Column(
                      children: [
                        _buildMainButton(
                          context: context,
                          text: "Sign Up",
                          isGradient: true,
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const SignupScreen()),
                          ),
                        ),
                        const SizedBox(height: 15),
                        _buildMainButton(
                          context: context,
                          text: "Log in",
                          isGradient: false,
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainButton({
    required BuildContext context,
    required String text,
    required bool isGradient,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 280,
      height: 55,
      decoration: BoxDecoration(
        gradient: isGradient
            ? const LinearGradient(
                colors: [AppColors.goldLight, AppColors.gold, AppColors.goldDark],
              )
            : null,
        color: isGradient ? null : Colors.white.withAlpha(13),
        borderRadius: BorderRadius.circular(30),
        border: isGradient ? null : Border.all(color: AppColors.gold.withAlpha(153), width: 1.2),
        boxShadow: isGradient
            ? [
                BoxShadow(
                  color: AppColors.gold.withAlpha(76),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                )
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onPressed,
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: 'Poppins',
                color: isGradient ? AppColors.primaryDeep : Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GoldDivider extends StatelessWidget {
  const GoldDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 75,
          height: 1.2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [AppColors.gold.withAlpha(0), AppColors.gold],
            ),
          ),
        ),
        const SizedBox(width: 15),
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gold.withAlpha(102),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
            Transform.rotate(
              angle: 0.785,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 15),
        Container(
          width: 75,
          height: 1.2,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [AppColors.gold, AppColors.gold.withAlpha(0)],
            ),
          ),
        ),
      ],
    );
  }
}