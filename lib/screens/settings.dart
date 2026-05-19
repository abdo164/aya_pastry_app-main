import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'secuirty_update_screen.dart';
import 'contactus_page.dart';

import 'colors.dart';

// ================= APP PROVIDER =================
// تم نقله هنا ليكون داخل ملف الإعدادات مباشرة ومتاحاً للتطبيق
class AppProvider extends ChangeNotifier {
  bool isDark = false;
  bool notifications = true;
  Locale locale = const Locale('en');

  void toggleTheme(bool value) {
    isDark = value;
    notifyListeners();
  }

  void toggleNotifications(bool value) {
    notifications = value;
    notifyListeners();
  }

  void changeLanguage(String langCode) {
    locale = Locale(langCode);
    notifyListeners();
  }
}

// ================= SETTINGS PAGE =================
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final supabase = Supabase.instance.client;
  final int _bottomNavIndex = 3; // أيقونة الإعدادات نشطة افتراضياً

  // دالة لجلب بيانات بروفايل المستخدم الحالي من جدول profiles
  Future<Map<String, dynamic>?> _getUserProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    final data = await supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    return data;
  }

  // دالة تحديث الاسم ورقم الهاتف في Supabase
  Future<void> _updateProfile(String newName, String newPhone) async {
    final user = supabase.auth.currentUser;
    if (user == null) return;

    try {
      await supabase
          .from('profiles')
          .update({'username': newName, 'phone': newPhone})
          .eq('id', user.id);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'تم تحديث البيانات بنجاح! 🎉',
            style: TextStyle(fontFamily: 'Poppins'),
          ),
          backgroundColor: Colors.green,
        ),
      );

      setState(() {});
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('حدث خطأ أثناء التحديث: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // نافذة الـ Dialog لتعديل البيانات أثناء مناقشة الدكتور
  void _showEditDialog(String currentName, String currentPhone) {
    final nameController = TextEditingController(text: currentName);
    final phoneController = TextEditingController(text: currentPhone);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'تعديل الحساب الشخصي',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'الاسم الجديد',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: 'رقم الهاتف',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              Navigator.pop(context);
              _updateProfile(nameController.text, phoneController.text);
            },
            child: const Text(
              'حفظ التعديلات',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppProvider>(context);
    final currentUser = supabase.auth.currentUser;
    const Color primaryBlue = Color(0xFF2D50D1);
    const Color lightBg = Color(0xFFF1F4FF);

    return Scaffold(
      backgroundColor: Colors.white,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        title: const Text(
          "Settings",
          style: TextStyle(
            color: Color(0xFF1A1C1E),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      // (Removed Drawer because it's handled by Home)

      // ================= BODY =================
      body: FutureBuilder<Map<String, dynamic>?>(
        future: _getUserProfile(),
        builder: (context, snapshot) {
          String username = "جاري التحميل...";
          String phone = "لا يوجد هاتف مسجل";
          String email = currentUser?.email ?? "customer@example.com";

          if (snapshot.connectionState == ConnectionState.done &&
              snapshot.hasData) {
            username = snapshot.data?['username']?.toString() ?? "بدون اسم";
            phone = snapshot.data?['phone']?.toString() ?? "لا يوجد هاتف مسجل";
          }

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            children: [
              // ================= PROFILE SECTION =================
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Color(0xFFFFD8C4),
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          username,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            color: Color(0xFF1A1C1E),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          email,
                          style: const TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 14,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          phone,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: lightBg,
                    child: IconButton(
                      onPressed: () {
                        if (snapshot.connectionState == ConnectionState.done) {
                          _showEditDialog(username, phone);
                        }
                      },
                      icon: const Icon(Icons.edit, color: primaryBlue),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // ================= APPEARANCE =================
              _buildSectionHeader("APPEARANCE"),
              _buildSettingTile(
                icon: Icons.brightness_3,
                title: "Dark Mode",
                subtitle: "الميزة قيد التطوير مستقبلاً",
                trailing: Switch(
                  value: app.isDark,
                  onChanged: (val) => app.toggleTheme(val),
                  activeThumbColor: primaryBlue,
                ),
              ),
              const SizedBox(height: 25),

              // ================= PREFERENCES =================
              _buildSectionHeader("PREFERENCES"),
              _buildSettingTile(
                icon: Icons.notifications,
                title: "Notifications",
                subtitle: "Order updates, promos",
                trailing: Switch(
                  value: app.notifications,
                  onChanged: (val) => app.toggleNotifications(val),
                  activeThumbColor: primaryBlue,
                ),
              ),
              _buildSettingTile(
                icon: Icons.translate,
                title: "Language",
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      app.locale.languageCode == "en" ? "English" : "العربية",
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.grey),
                  ],
                ),
                onTap: () {
                  String newLang = app.locale.languageCode == "en"
                      ? "ar"
                      : "en";
                  app.changeLanguage(newLang);
                },
              ),
              _buildSettingTile(
                icon: Icons.lock_outline,
                title: "Security Update",
                subtitle: "Update email or password",
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SecurityUpdatePage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 25),

              // ================= SUPPORT & LEGAL =================
              _buildSectionHeader("SUPPORT & LEGAL"),
              _buildSettingTile(
                icon: Icons.security,
                title: "Privacy Policy",
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              ),
              _buildSettingTile(
                icon: Icons.description,
                title: "Terms of Service",
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              ),
              _buildSettingTile(
                icon: Icons.contact_support_outlined,
                title: "Contact Us",
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ContactUsPage(),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),

      // (Removed BottomNavigationBar because it's handled by Home)
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F4FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: const Color(0xFF2D50D1)),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
