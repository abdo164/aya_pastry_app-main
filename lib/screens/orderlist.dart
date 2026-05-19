import 'package:flutter/material.dart';
import 'colors.dart';
import 'order_invoice_screen.dart';

class OrderListPage extends StatefulWidget {
  const OrderListPage({super.key});

  @override
  State<OrderListPage> createState() => _OrderListPageState();
}

class _OrderListPageState extends State<OrderListPage> {
  // بيانات الطلبات الوهمية
  final List<Map<String, dynamic>> dummyOrders = [
    {
      "id": "AYA-9842",
      "date": "24 Oct, 2023 10:30 AM",
      "items": "Red Velvet Cake, Latte",
      "price": "450.00",
      "status": "Delivered",
      "image": "assets/pics/prod_1.png",
    },
    {
      "id": "AYA-8721",
      "date": "25 Oct, 2023 02:15 PM",
      "items": "Blueberry Tart",
      "price": "150.00",
      "status": "Pending",
      "image": "assets/pics/prod_8.png",
    },
    {
      "id": "AYA-1049",
      "date": "22 Oct, 2023 09:00 AM",
      "items": "Chocolate Croissant",
      "price": "120.00",
      "status": "Cancelled",
      "image": "assets/pics/prod_4.png",
    },
    {
      "id": "AYA-7734",
      "date": "20 Oct, 2023 06:45 PM",
      "items": "Custom Wedding Cake",
      "price": "890.00",
      "status": "Delivered",
      "image": "assets/pics/prod_5.png",
    },
    {
      "id": "AYA-5512",
      "date": "26 Oct, 2023 11:20 AM",
      "items": "Strawberry Cheesecake",
      "price": "220.00",
      "status": "Pending",
      "image": "assets/pics/prod_3.png",
    },
  ];

  // دالة لتحديد لون الحالة
  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "pending":
        return AppColors.gold;
      case "delivered":
        return Colors.green;
      case "cancelled":
        return Colors.red;
      default:
        return AppColors.textMuted;
    }
  }

  // تصفية البيانات حسب التاب النشط
  List<Map<String, dynamic>> filterOrders(List<Map<String, dynamic>> allOrders, String? status) {
    if (status == null) return allOrders;
    return allOrders.where((order) => order['status'].toString().toLowerCase() == status.toLowerCase()).toList();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.bgPage,

        appBar: AppBar(
          backgroundColor: AppColors.bgCard,
          elevation: 0,
          iconTheme: const IconThemeData(color: AppColors.textPrimary),
          leading: IconButton(
            icon: const Icon(Icons.menu_rounded),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
          title: const Text(
            "My Orders",
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          bottom: const TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textMuted,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: "All Orders"),
              Tab(text: "Delivered"),
              Tab(text: "Pending"),
              Tab(text: "Cancelled"),
            ],
          ),
        ),

        body: TabBarView(
          children: [
            buildOrdersList(filterOrders(dummyOrders, null)),
            buildOrdersList(filterOrders(dummyOrders, "delivered")),
            buildOrdersList(filterOrders(dummyOrders, "pending")),
            buildOrdersList(filterOrders(dummyOrders, "cancelled")),
          ],
        ),
      ),
    );
  }

  Widget buildOrdersList(List<Map<String, dynamic>> list) {
    if (list.isEmpty) {
      return const Center(
        child: Text("لا توجد طلبات في هذا القسم", style: TextStyle(color: AppColors.textMuted)),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final order = list[index];

          return Column(
            children: [
              orderCard(
                orderId: order["id"].toString(),
                date: order["date"].toString(),
                items: order["items"].toString(),
                price: "${order["price"]} EGP",
                status: order["status"].toString(),
                image: order["image"].toString(),
              ),
              const SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }

  Widget orderCard({
    required String orderId,
    required String date,
    required String items,
    required String price,
    required String status,
    required String image,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Order # $orderId",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(date, style: const TextStyle(color: AppColors.textSecondary)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: getStatusColor(status).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: getStatusColor(status),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: image.startsWith('http') 
                        ? NetworkImage(image) as ImageProvider
                        : AssetImage(image), // يدعم روابط الإنترنت أو الـ Assets
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(items, style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 6),
                    Text(
                      price,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OrderInvoicePage(orderId: "#$orderId"),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.primarySurface,
                    foregroundColor: AppColors.primary,
                    side: BorderSide(color: AppColors.primary.withValues(alpha: 0.2)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text("Details"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}