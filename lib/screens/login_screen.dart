import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'signup_screen.dart';
import 'colors.dart';
import 'home.dart';
import 'mobile_admin.dart' show MobileAdminScreen;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>(); 
  
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  bool hidePassword = true;
  bool rememberMe = false;
  bool isLoading = false;
  double _buttonScale = 1.0;

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() => setState(() {}));
    _passwordFocusNode.addListener(() => setState(() {}));
    _loadRememberMe(); // استعادة حالة "تذكرني" عند فتح الصفحة
  }

  // ميثود لتحميل حالة Remember Me
  Future<void> _loadRememberMe() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      rememberMe = prefs.getBool('remember_me') ?? false;
      if (rememberMe) {
        emailController.text = prefs.getString('saved_email') ?? '';
      }
    });
  }
  // ------ Logic for login ------
  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isLoading = true);
    try {
      final response = await Supabase.instance.client.auth.signInWithPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      if (response.user != null) {
        // ---  لحفظ بيانات المستخدم ---
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        
        // سنحاول جلب الاسم من بيانات Supabase، وإذا لم يوجد سنستخدم الجزء الأول من الإيميل
        String displayName = response.user!.userMetadata?['full_name'] ?? 
                          emailController.text.split('@')[0];
        
        // حفظ البيانات الأساسية
        await prefs.setString('userName', displayName);
        await prefs.setBool('isLoggedIn', true);

        // حفظ خيارات Remember Me
        await prefs.setBool('remember_me', rememberMe);
        if (rememberMe) {
          await prefs.setString('saved_email', emailController.text.trim());
        } else {
          await prefs.remove('saved_email');
        }
        // ---------------------------------------
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Welcome back!"), backgroundColor: Colors.green),
          );
          final email = emailController.text.trim().toLowerCase();
          final bool isAdmin = email == 'hassan@gmail.com' || email == 'ammar@gmail.com';
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => isAdmin ? const MobileAdminScreen() : const HomeScreen(),
            ),
            (route) => false,
          );
        }
      }
    } on AuthException catch (e) {
      _showErrorSnackBar(e.message);
    } catch (e) {
      _showErrorSnackBar("Unexpected error occurred");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDeep, 
      body: Center(
        child: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: 0.1,
                child: Image.asset("assets/bg.png", repeat: ImageRepeat.repeat),
              ),
            ),
            Positioned.fill(
              child: Column(
                children: [
                  const SizedBox(height: 120),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: AppColors.bgCard, 
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(50),
                          topRight: Radius.circular(50),
                        ),
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              const Text(
                                "Welcome Back",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryDeep, 
                                ),
                              ),
                              const SizedBox(height: 40),

                              buildInputField(
                                label: "Email Address",
                                icon: Icons.email_outlined,
                                controller: emailController,
                                focusNode: _emailFocusNode,
                                validator: (value) {
                                  if (value == null || value.isEmpty) return 'Enter your email';
                                  if (!value.contains('@')) return 'Enter a valid email';
                                  return null;
                                },
                              ),
                              const SizedBox(height: 25),

                              buildInputField(
                                label: "Password",
                                icon: Icons.lock_outline,
                                isPassword: true,
                                isObscure: hidePassword,
                                controller: passwordController,
                                focusNode: _passwordFocusNode,
                                onEyePressed: () => setState(() => hidePassword = !hidePassword),
                                validator: (value) {
                                  if (value == null || value.isEmpty) return 'Enter your password';
                                  return null;
                                },
                              ),
                              const SizedBox(height: 10),

                              Row(
                                children: [
                                  SizedBox(
                                    height: 24, width: 24,
                                    child: Checkbox(
                                      activeColor: AppColors.gold, 
                                      checkColor: AppColors.primaryDeep,
                                      value: rememberMe,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                      onChanged: (value) => setState(() => rememberMe = value!),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text("Remember me", style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {
                                      //هنا ممكن نحط اعاده تعيين كلمه المرور 
                                    },
                                    child: const Text(
                                      "Forgot password?",
                                      style: TextStyle(color: AppColors.primaryDeep, fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 40),

                              //------- login button with scale animation -------
                              AnimatedScale(
                                scale: isLoading ? 1.0 : _buttonScale,
                                duration: const Duration(milliseconds: 100),
                                child: Container(
                                  width: 220,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [AppColors.goldLight, AppColors.gold, AppColors.goldDark],
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.gold.withOpacity(0.3),
                                        blurRadius: 12, offset: const Offset(0, 6),
                                      )
                                    ],
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(30),
                                      onTapDown: (_) => setState(() => _buttonScale = 0.92),
                                      onTapUp: (_) => setState(() => _buttonScale = 1.0),
                                      onTapCancel: () => setState(() => _buttonScale = 1.0),
                                      onTap: isLoading ? null : _handleLogin,
                                      child: Center(
                                        child: isLoading
                                          ? const SizedBox(
                                              height: 20, width: 20,
                                              child: CircularProgressIndicator(color: AppColors.primaryDeep, strokeWidth: 2),
                                            )
                                          : const Text(
                                              "Login",
                                              style: TextStyle(color: AppColors.primaryDeep, fontWeight: FontWeight.bold, fontSize: 18),
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 15),

                              // ------- OR -------
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [Colors.transparent, AppColors.textMuted.withOpacity(0.2)],
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 15),
                                      child: Text(
                                        "OR", 
                                        style: TextStyle(
                                          color: AppColors.textMuted.withOpacity(0.6),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 1.5,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [AppColors.textMuted.withOpacity(0.2), Colors.transparent],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 10),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildSocialIcon(
                                    image: "assets/facebook.png", label: "Facebook", onTap: () {},
                                  ),
                                  const SizedBox(width: 40),
                                  _buildSocialIcon(
                                    image: "assets/Google.png", label: "Google", onTap: () {},
                                  ),
                                ],
                              ),

                              const SizedBox(height: 30),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text("Don't have an account? ", style: TextStyle(color: AppColors.textSecondary)),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => const SignupScreen()));
                                    },
                                    child: const Text(
                                      "Sign up",
                                      style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDeep),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  //------- Method building social madia login icons --------
    Widget _buildSocialIcon({required String image, required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: AppColors.gold.withOpacity(0.4), width: 1.5),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
              ]
            ),
            child: Image.asset(image, height: 26, width: 26, fit: BoxFit.contain),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // ------- Method building input fields -------  
    Widget buildInputField({
    required String label, required IconData icon, required TextEditingController controller,
    required FocusNode focusNode, String? Function(String?)? validator,
    bool isPassword = false, bool isObscure = false, VoidCallback? onEyePressed,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 8),
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textPrimary, fontSize: 14)),
        ),
        TextFormField(
          controller: controller, focusNode: focusNode, validator: validator,
          obscureText: isPassword ? isObscure : false,
          style: const TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: focusNode.hasFocus ? AppColors.gold : AppColors.primaryDeep.withOpacity(0.5), size: 18),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(isObscure ? Icons.visibility : Icons.visibility_off, color: AppColors.primaryDeep.withOpacity(0.5), size: 18),
                    onPressed: onEyePressed,
                  ) : null,
            filled: true, fillColor: AppColors.bgCardAlt, 
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide(color: Colors.grey.withOpacity(0.1))),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30), 
              borderSide: const BorderSide(color: AppColors.gold, width: 1.5)
            ),
            errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: const BorderSide(color: Colors.redAccent)),
            errorStyle: const TextStyle(fontSize: 11),
          ),
        ),
      ],
    );
  }
}
