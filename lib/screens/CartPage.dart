import 'package:flutter/material.dart';
import 'colors.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      appBar: AppBar(
        backgroundColor: AppColors.bgPage,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
            size: 24,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Cart',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: Container(
        color: AppColors.bgPage,
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
        child: ElevatedButton(
          onPressed: () {
            // اكشن الدفع
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Proceeding to checkout...')),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.gold,
            minimumSize: const Size(double.infinity, 54),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            elevation: 4,
            shadowColor: AppColors.gold.withValues(alpha: 0.4),
          ),
          child: const Text(
            'Proceed to Pay',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            // 1. كارت الطلبات (Your Order)
            _buildOrderCard(),
            const SizedBox(height: 20),

            // 2. زرار إضافة عناصر أخرى
            _buildActionRow('Add more items', Icons.add_circle_outline, onTap: () {
              Navigator.pop(context); // Go back to Home
            }),
            const SizedBox(height: 14),

            // 3. زرار إضافة الكوبونات
            _buildActionRow('Apply coupons', Icons.local_offer_outlined),
            const SizedBox(height: 24),

            // عنوان تفاصيل الفاتورة
            const Text(
              'Bill Details',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // 4. كارت تفاصيل الفاتورة
            _buildBillDetailsCard(),
            const SizedBox(height: 20),

            // 5. زرار تعليمات التوصيل
            _buildActionRow('Add delivery instructions', Icons.edit_note_rounded),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // الـ Widget الخاصة بكارت المنتجات
  Widget _buildOrderCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your Order',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildOrderItem(
            'Red velvet cake',
            '350.00 EGP',
            'assets/pics/prod_1.png',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: AppColors.primarySurface, height: 1),
          ),
          _buildOrderItem(
            'Blueberry Tart',
            '75.00 EGP',
            'assets/pics/prod_8.png',
          ),
        ],
      ),
    );
  }

  // الـ Widget الخاصة بالمنتج الواحد داخل الكارت
  Widget _buildOrderItem(String name, String price, String imagePath) {
    return Row(
      children: [
        // صورة المنتج
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 65,
            height: 65,
            color: AppColors.bgPage,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.fastfood_rounded, color: AppColors.primary),
            ),
          ),
        ),
        const SizedBox(width: 14),
        // اسم المنتج والـ Counter
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              // الـ Counter (زرار الزيادة والنقصان)
              Container(
                height: 30,
                width: 85,
                decoration: BoxDecoration(
                  color: AppColors.primarySurface,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.remove,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ),
                    const Text(
                      '1',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.add,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // السعر وأيقونة الحذف
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              price,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () {},
              child: const Icon(
                Icons.delete_outline_rounded,
                color: Colors.redAccent,
                size: 22,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // الـ Widget الخاصة بالأزرار العريضة (Add more items / Apply coupons / Instructions)
  Widget _buildActionRow(String title, IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimary.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: AppColors.gold, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.textMuted,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  // الـ Widget الخاصة بكارت تفاصيل الفاتورة
  Widget _buildBillDetailsCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildBillRow('Item Total', '425.00 EGP', isBold: false),
          const SizedBox(height: 12),
          _buildBillRow('Delivery Fee', '20.00 EGP', isBold: false),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: AppColors.primarySurface, height: 1),
          ),
          _buildBillRow('Taxes & platform charges', '14.00 EGP', isBold: false),
          const SizedBox(height: 12),
          _buildBillRow('SubTotal', '459.00 EGP', isBold: true),
        ],
      ),
    );
  }

  // سطر البيانات داخل الفاتورة
  Widget _buildBillRow(String label, String value, {required bool isBold}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isBold ? AppColors.textPrimary : AppColors.textSecondary,
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: isBold ? AppColors.primary : AppColors.textPrimary,
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
