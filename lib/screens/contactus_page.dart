import 'package:flutter/material.dart';
import 'colors.dart';

class ContactUsPage extends StatelessWidget {
  final GlobalKey<ScaffoldState>? parentScaffoldKey;
  const ContactUsPage({super.key, this.parentScaffoldKey});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) {
            final bool canPop = Navigator.canPop(context);
            if (parentScaffoldKey != null && !canPop) {
              return IconButton(
                icon: const Icon(Icons.menu_rounded, color: AppColors.primaryDeep, size: 26),
                onPressed: () => parentScaffoldKey!.currentState?.openDrawer(),
              );
            } else {
              return IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryDeep, size: 20),
                onPressed: () => Navigator.pop(context),
              );
            }
          },
        ),
        title: const Text(
          'Contact Us',
          style: TextStyle(color: AppColors.primaryDeep, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30.0),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: Column(
                children: [
                  // اللوجو
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Aya Pastry',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDeep),
                      ),
                      const Icon(Icons.notes, color: AppColors.primaryDeep, size: 28),
                    ],
                  ),
                  const SizedBox(height: 25),
                  // العناوين
                  const Text(
                    'Get In Touch',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primaryDeep),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Any question or remarks?\nJust write us a message!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textMuted, fontSize: 14),
                  ),
                  const SizedBox(height: 30),
                  // بلوك معلومات الاتصال (الأسود)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25.0),
                    decoration: BoxDecoration(
                      color: AppColors.darkCard,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Contact Information',
                          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 20),
                        _buildContactItem(Icons.phone_in_talk, "+20 124 554 3"),
                        _buildContactItem(Icons.email_outlined, "aya.sweets@gmail.com"),
                        _buildContactItem(Icons.location_on_outlined, "Al Hanoville St, Alexandria"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  // الحقول
                  Row(
                    children: [
                      Expanded(child: _buildInputField("First Name", "Aya")),
                      const SizedBox(width: 15),
                      Expanded(child: _buildInputField("Last Name", "Doe")),
                    ],
                  ),
                  _buildInputField("Email", "example@mail.com"),
                  _buildInputField("Message", "Write your message here..."),
                  const SizedBox(height: 30),
                  // الزر
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.darkCard,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Send Message", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          Icon(icon, color: AppColors.gold, size: 22),
          const SizedBox(height: 5),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.primaryDeep, fontSize: 12, fontWeight: FontWeight.bold)),
          TextField(
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFFC4C4C4), fontSize: 14),
              enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFC4C4C4))),
              focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primaryDeep, width: 2)),
            ),
          ),
        ],
      ),
    );
  }
}