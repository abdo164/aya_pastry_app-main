import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart';
import 'home.dart';
import 'colors.dart';
import 'mobile_admin.dart' show MobileAdminScreen;

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _nameFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _confirmFocusNode = FocusNode();

  bool _showPasswordRequirements = false;
  bool isLoading = false;
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  bool hasMinLength = false;
  bool hasNumbers = false;
  bool hasUppercase = false;

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() => setState(() {}));
    _nameFocusNode.addListener(() => setState(() {}));
    _confirmFocusNode.addListener(() => setState(() {}));

    _passwordFocusNode.addListener(() {
      setState(() {
        _showPasswordRequirements = _passwordFocusNode.hasFocus;
      });
    });
  }

  ///-------logic for signup-------
  Future<void> _handleSignUp() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => isLoading = true);
    try {
      //  هنا يتم إرسال البيانات لـ Supabase وحفظ الاسم في الـ Metadata
      final response = await Supabase.instance.client.auth.signUp(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        data: {'full_name': nameController.text.trim()},
      );

      if (response.user != null) {
        // حفظ الاسم والحالة في SharedPreferences فوراً
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('userName', nameController.text.trim());
        await prefs.setBool('isLoggedIn', true);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Account created successfully!"),
              backgroundColor: Colors.green,
            ),
          );
          final email = emailController.text.trim().toLowerCase();
          final bool isAdmin =
              email == 'hassan@gmail.com' || email == 'ammar@gmail.com';
          Navigator.pushAndRemoveUntil(
            // استخدمت pushAndRemoveUntil لمنع الرجوع لصفحه التسجيل
            context,
            MaterialPageRoute(
              builder: (context) =>
                  isAdmin ? const MobileAdminScreen() : const HomeScreen(),
            ),
            (route) => false,
          );
        }
      }
    } on AuthException catch (e) {
      if (mounted) _showError(e.message);
    } catch (e) {
      if (mounted) _showError("An unexpected error occurred");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  void _updatePasswordStatus(String value) {
    setState(() {
      hasMinLength = value.length >= 8;
      hasNumbers = value.contains(RegExp(r'[0-9]'));
      hasUppercase = value.contains(RegExp(r'[A-Z]'));
    });
  }

  Widget _buildConditionTag(String text, bool isValid) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isValid
            ? Colors.green.withOpacity(0.12)
            : Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isValid ? Colors.green.withOpacity(0.4) : Colors.transparent,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.cancel,
            color: isValid ? Colors.green : Colors.grey,
            size: 14,
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isValid ? Colors.green : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _nameFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmFocusNode.dispose();
    emailController.dispose();
    nameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
                  const SizedBox(height: 80),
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
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 30,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              const Text(
                                "Create Account",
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
                                  if (value == null || value.isEmpty) {
                                    return 'Enter your email';
                                  }
                                  if (!RegExp(
                                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                  ).hasMatch(value)) {
                                    return 'Enter a valid email';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 25),

                              buildInputField(
                                label: "Full Name",
                                icon: Icons.person_outline,
                                controller: nameController,
                                focusNode: _nameFocusNode,
                                validator: (value) =>
                                    (value == null || value.isEmpty)
                                    ? 'Enter your name'
                                    : null,
                              ),
                              const SizedBox(height: 25),

                              buildInputField(
                                label: "Password",
                                icon: Icons.lock_outline,
                                isPassword: true,
                                isObscure: hidePassword,
                                controller: passwordController,
                                focusNode: _passwordFocusNode,
                                onChanged: _updatePasswordStatus,
                                onEyePressed: () => setState(
                                  () => hidePassword = !hidePassword,
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Enter a password';
                                  }
                                  if (!hasMinLength ||
                                      !hasNumbers ||
                                      !hasUppercase) {
                                    return 'Weak password';
                                  }
                                  return null;
                                },
                              ),

                              if (_showPasswordRequirements)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 15,
                                    bottom: 5,
                                  ),
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Wrap(
                                      alignment: WrapAlignment.start,
                                      spacing: 8,
                                      runSpacing: 8,
                                      children: [
                                        _buildConditionTag(
                                          "8+ Characters",
                                          hasMinLength,
                                        ),
                                        _buildConditionTag(
                                          "Numbers",
                                          hasNumbers,
                                        ),
                                        _buildConditionTag(
                                          "Uppercase",
                                          hasUppercase,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                              const SizedBox(height: 25),

                              buildInputField(
                                label: "Confirm Password",
                                icon: Icons.lock_reset_outlined,
                                isPassword: true,
                                isObscure: hideConfirmPassword,
                                controller: confirmPasswordController,
                                focusNode: _confirmFocusNode,
                                onEyePressed: () => setState(
                                  () => hideConfirmPassword =
                                      !hideConfirmPassword,
                                ),
                                validator: (value) {
                                  if (value != passwordController.text) {
                                    return 'Not matching';
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 45),

                              Container(
                                width: 220,
                                height: 52,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      AppColors.goldLight,
                                      AppColors.gold,
                                      AppColors.goldDark,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.gold.withOpacity(0.3),
                                      blurRadius: 12,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(30),
                                    onTap: isLoading
                                        ? null
                                        : () {
                                            if (_formKey.currentState!
                                                .validate()) {
                                              _handleSignUp();
                                            }
                                          },
                                    child: Center(
                                      child: isLoading
                                          ? const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                color: AppColors.primaryDeep,
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : const Text(
                                              "Sign Up",
                                              style: TextStyle(
                                                color: AppColors.primaryDeep,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 25),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Already have an account? ",
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const LoginScreen(),
                                      ),
                                    ),
                                    child: const Text(
                                      "Login",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primaryDeep,
                                      ),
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

  Widget buildInputField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required FocusNode focusNode,
    String? Function(String?)? validator,
    Function(String)? onChanged,
    bool isPassword = false,
    bool isObscure = false,
    VoidCallback? onEyePressed,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 8),
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          validator: validator,
          onChanged: onChanged,
          autovalidateMode: focusNode.hasFocus
              ? AutovalidateMode.disabled
              : AutovalidateMode.onUserInteraction,
          obscureText: isPassword ? isObscure : false,
          style: const TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: focusNode.hasFocus
                  ? AppColors.gold
                  : AppColors.primaryDeep.withOpacity(0.5),
              size: 18,
            ),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      isObscure ? Icons.visibility : Icons.visibility_off,
                      color: AppColors.primaryDeep.withOpacity(0.5),
                      size: 18,
                    ),
                    onPressed: onEyePressed,
                  )
                : null,
            filled: true,
            fillColor: AppColors.bgCardAlt,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 20,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide(color: Colors.grey.withOpacity(0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Colors.redAccent),
            ),
            errorStyle: const TextStyle(fontSize: 11),
          ),
        ),
      ],
    );
  }
}
