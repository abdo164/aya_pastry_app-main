import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'orderlist.dart';
import 'address_saved.dart';
import 'contactus_page.dart';
import 'login_screen.dart';
import 'colors.dart';

class ProfilePage extends StatelessWidget {
  final void Function(int)? onTabChanged;
  final GlobalKey<ScaffoldState>? parentScaffoldKey;
  const ProfilePage({super.key, this.onTabChanged, this.parentScaffoldKey});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // استخدام لون الخلفية الفاتح للصفحة
      backgroundColor: AppColors.bgPage,
      appBar: AppBar(
        title: const Text(
          'My Profile', 
          style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)
        ),
        centerTitle: true,
        backgroundColor: AppColors.bgPage,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        leading: Builder(
          builder: (context) {
            final bool canPop = Navigator.canPop(context);
            if (parentScaffoldKey != null && !canPop) {
              return IconButton(
                icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary, size: 26),
                onPressed: () => parentScaffoldKey!.currentState?.openDrawer(),
              );
            } else if (canPop) {
              return IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 20),
                onPressed: () => Navigator.pop(context),
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              // صورة الملف الشخصي مع حدود ذهبية خفيفة
              const CircleAvatar(
                radius: 52.0,
                backgroundColor: AppColors.gold,
                child: CircleAvatar(
                  radius: 50.0,
                  backgroundImage: AssetImage('images/osh.jpeg'),
                ),
              ),
              const SizedBox(height: 15),
              // الاسم بلون النص الرئيسي العميق
              const Text(
                'Aya Sweets',
                style: TextStyle(
                  fontSize: 20,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              // الإيميل بلون نص ثانوى
              const Text(
                'aya.sweets@gmail.com',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w400,
                ),
              ),

              // قسم الإحصائيات
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    _buildStatCard('12', 'Orders', AppColors.gold, AppColors.textPrimary),
                    const SizedBox(width: 10),
                    _buildStatCard('240', 'Points', AppColors.gold, AppColors.textPrimary),
                    const SizedBox(width: 10),
                    _buildStatCard('Gold', 'Member', AppColors.gold, AppColors.textPrimary),
                  ],
                ),
              ),

              // الأقسام
              _buildSectionTitle('ACCOUNT ACTIVITY', AppColors.textMuted),
              _buildSectionCard([
                _buildActivityItem(
                  Icons.assignment_outlined,
                  'Order History',
                  'Check your previous orders',
                  AppColors.primary,
                  AppColors.textPrimary,
                  onTap: () {
                    if (onTabChanged != null) {
                      onTabChanged!(1); // الانتقال لتبويب الطلبات
                    } else {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderListPage()));
                    }
                  },
                ),
              ]),

              const SizedBox(height: 10),

              _buildSectionTitle('SAVED INFORMATION', AppColors.textMuted),
              _buildSectionCard([
                _buildActivityItem(
                  Icons.location_on_outlined,
                  'Saved Addresses',
                  'Home, Office (+2 more)',
                  AppColors.primary,
                  AppColors.textPrimary,
                  onTap: () {
                    if (onTabChanged != null) {
                      onTabChanged!(2); // الانتقال لتبويب العناوين
                    } else {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const AddressSaved()));
                    }
                  },
                ),
                const Divider(height: 1, indent: 60),
                _buildActivityItem(
                  Icons.payment_outlined,
                  'Payment Methods',
                  'Visa **** 4242',
                  AppColors.primary,
                  AppColors.textPrimary,
                ),
              ]),

              const SizedBox(height: 10),

              _buildSectionTitle('SUPPORT', AppColors.textMuted),
              _buildSectionCard([
                _buildActivityItem(
                  Icons.contact_support_outlined,
                  'Contact Us',
                  'FAQs and support',
                  AppColors.primary,
                  AppColors.textPrimary,
                  onTap: () {
                    if (onTabChanged != null) {
                      onTabChanged!(6); // الانتقال لتبويب تواصل معنا
                    } else {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ContactUsPage()));
                    }
                  },
                ),
                const Divider(height: 1, indent: 60),
                _buildActivityItem(
                  Icons.logout,
                  'Sign Out',
                  'Log out from your account',
                  AppColors.goldDark, // تم استخدام الذهبي الغامق للخروج لتمييزه
                  AppColors.goldDark,
                  onTap: () async {
                    await Supabase.instance.client.auth.signOut();
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                ),
              ]),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // حاوية بيضاء للأقسام لتعطي شكل الـ Card النظيف
  Widget _buildSectionCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        child: Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String title, Color accentColor, Color textColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.primarySurface),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: accentColor, 
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title, 
              style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.7))
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(
    IconData icon,
    String title,
    String subtitle,
    Color iconColor,
    Color textColor, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: AppColors.textMuted, fontSize: 12),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, color: AppColors.primarySurface, size: 14),
      onTap: onTap,
    );
  }
}