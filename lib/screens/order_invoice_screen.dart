import 'package:flutter/material.dart';
import 'colors.dart';

class OrderInvoicePage extends StatelessWidget {
  final String orderId;

  const OrderInvoicePage({super.key, this.orderId = "#AYA-9842"});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // خلفية رمادي فاتح جداً زي الصورة
      appBar: AppBar(
        leading: const BackButton(color: AppColors.mainColor),
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text("Orders", style: TextStyle(color: AppColors.textDark, fontSize: 18)),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 450), // عشان يفضل شكل موبايل
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. كارت عنوان التوصيل (من صورة 2)
                _buildAddressCard(),
                
                const SizedBox(height: 25),
                const Text("Items Ordered", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                const SizedBox(height: 10),

                // 2. قائمة المنتجات
                _buildOrderItem("Chocolate Dream Cupcake", "Qty: 2", "\$8.00"),
                _buildOrderItem("Rainbow Macarons (Box of 6)", "Qty: 1", "\$15.00"),
                _buildOrderItem("Tiramisu Jar", "Qty: 1", "\$6.50"),

                const SizedBox(height: 20),
                const Divider(),

                // 3. ملخص الحساب (Subtotal / Delivery)
                _buildSummaryRow("Subtotal", "\$29.50"),
                _buildSummaryRow("Delivery Fee", "FREE", isFree: true),
                const SizedBox(height: 10),
                _buildSummaryRow("Total Amount", "\$29.50", isTotal: true),

                const SizedBox(height: 30),

                // 4. كارت رقم الأوردر والتحميل (من صورة 3 و 4)
                _buildInvoiceDownloadCard(orderId),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F2FD),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        children: [
          Icon(Icons.location_on, color: Colors.blue),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("DELIVERY ADDRESS", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blue)),
                Text("124 Baker Street, West End", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text("London, NW1 6XE", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Icon(Icons.close, size: 18, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildOrderItem(String title, String qty, String price) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.bakery_dining, color: AppColors.mainColor),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(qty, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isFree = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: isTotal ? 16 : 14, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text(value, style: TextStyle(
            color: isFree ? Colors.green : (isTotal ? AppColors.mainColor : Colors.black),
            fontWeight: FontWeight.bold,
            fontSize: isTotal ? 18 : 14
          )),
        ],
      ),
    );
  }

  Widget _buildInvoiceDownloadCard(String id) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("ORDER IDENTIFIER", style: TextStyle(color: Colors.grey, fontSize: 10)),
                  Text(id, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.mainColor)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(5)),
                child: const Text("● COMPLETED", style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold)),
              )
            ],
          ),
          const Divider(height: 30),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download),
              label: const Text("Download Invoice"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentColor,
                foregroundColor: AppColors.textDark,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}