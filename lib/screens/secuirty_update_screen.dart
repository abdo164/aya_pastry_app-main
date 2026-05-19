import 'package:flutter/material.dart';
import 'colors.dart';

class SecurityUpdatePage extends StatelessWidget {
  const SecurityUpdatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: const BackButton(color: AppColors.mainColor),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      // ضفنا Center و ConstrainedBox عشان نظبط العرض على الـ Web
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450), // نفس عرض شاشة الموبايل
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Security Update',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mainColor,
                  ),
                ),
                const SizedBox(height: 20),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(color: Colors.black54, fontSize: 15, height: 1.5),
                    children: [
                      TextSpan(text: 'Ensure your account remains a '),
                      TextSpan(
                        text: 'Vaulted Sanctuary',
                        style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                      TextSpan(
                          text: '. Regularly updating your credentials is your first line of defense against unauthorized access.'),
                    ],
                  ),
                ),
                const SizedBox(height: 35),
                _buildTextField("EMAIL ADDRESS", "user@sanctuary.com"),
                const SizedBox(height: 20),
                _buildTextField("CURRENT PASSWORD", "************", isPassword: true),
                const SizedBox(height: 20),
                _buildTextField("NEW PASSWORD", "Create a strong password", isPassword: true),
                const SizedBox(height: 10),
                const Text(
                  "Include at least 12 characters and one unique symbol.",
                  style: TextStyle(fontSize: 11, color: Colors.grey, fontStyle: FontStyle.italic),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.lock_outline, size: 18),
                    label: const Text("Update Password", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentColor,
                      foregroundColor: AppColors.textDark,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Center(
                  child: TextButton(
                    onPressed: () {},
                    child: const Text("Need help? Contact Support", 
                      style: TextStyle(color: Colors.blue, decoration: TextDecoration.underline)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
        const SizedBox(height: 10),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[100],
            suffixIcon: isPassword ? const Icon(Icons.visibility_outlined, color: Colors.grey) : null,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15), 
              borderSide: BorderSide.none
            ),
          ),
        ),
      ],
    );
  }
}