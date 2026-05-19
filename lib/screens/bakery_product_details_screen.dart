import 'package:flutter/material.dart';
import 'bakery_state.dart';
import 'colors.dart';

class BakeryProductDetailsScreen extends StatefulWidget {
  final BakeryProduct? product;
  const BakeryProductDetailsScreen({super.key, this.product});

  @override
  State<BakeryProductDetailsScreen> createState() => _BakeryProductDetailsScreenState();
}

class _BakeryProductDetailsScreenState extends State<BakeryProductDetailsScreen> {
  final Color darkTeal = AppColors.primaryDeep;
  final Color orange = AppColors.gold;
  final Color lightGreyText = AppColors.textMuted;
  
  late BakeryProduct product;
  int quantity = 1;
  String selectedWeight = '500g';

  @override
  void initState() {
    super.initState();
    product = widget.product ?? BakeryState().products.first;
    BakeryState().addListener(_onStateChanged);
  }

  @override
  void dispose() {
    BakeryState().removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      body: Stack(
        children: [
          // Top Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.45,
            child: Image.network(
              product.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
          
          // Back Button
          Positioned(
            top: 50,
            left: 20,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back_ios, color: orange, size: 28),
            ),
          ),

          // Main Content Card
          Positioned(
            top: MediaQuery.of(context).size.height * 0.4,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              decoration: BoxDecoration(
                color: darkTeal,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title and Heart
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            BakeryState().toggleFavourite(product.id);
                          },
                          child: Icon(
                            product.isFavourite ? Icons.favorite : Icons.favorite_border,
                            color: orange,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    
                    // Rating and Time
                    Row(
                      children: [
                        // Interactive Stars
                        Row(
                          children: List.generate(5, (index) {
                            int starValue = index + 1;
                            bool isFilled = (product.userRating ?? 0) >= starValue || 
                                           (product.userRating == null && double.parse(product.averageRating) >= starValue);
                            
                            return GestureDetector(
                              onTap: () {
                                BakeryState().rateProduct(product.id, starValue);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('You rated this $starValue stars!'), duration: const Duration(seconds: 1)),
                                );
                              },
                              child: Icon(
                                isFilled ? Icons.star : Icons.star_border,
                                color: orange,
                                size: 18,
                              ),
                            );
                          }),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          product.averageRating,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '(${product.ratingCount})',
                          style: TextStyle(color: lightGreyText, fontSize: 12),
                        ),
                        const Spacer(),
                        Icon(Icons.access_time, color: orange, size: 16),
                        const SizedBox(width: 4),
                        const Text(
                          '15-20Min',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Description & Price
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Description',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha(204),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            product.price,
                            style: TextStyle(
                              color: darkTeal,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Tabs
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            const Text('Info', style: TextStyle(color: Colors.white, fontSize: 12)),
                            const SizedBox(height: 4),
                            Container(width: 20, height: 2, color: Colors.white),
                          ],
                        ),
                        Text('Ingredients', style: TextStyle(color: lightGreyText, fontSize: 12)),
                        Text('Nutrients', style: TextStyle(color: lightGreyText, fontSize: 12)),
                        const SizedBox(width: 40),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Description text
                    Text(
                      product.description,
                      style: TextStyle(color: lightGreyText, fontSize: 12, height: 1.5),
                    ),
                    const SizedBox(height: 20),

                    // Select Weight
                    const Text(
                      'Select Weight',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildWeightBadge('200g'),
                        _buildWeightBadge('500g'),
                        _buildWeightBadge('1kg'),
                        _buildWeightBadge('2kg'),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Build your own meal
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Customization coming soon!')),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.primaryDeep,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.black.withAlpha(76)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(51),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Build your own meal',
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                              decoration: BoxDecoration(
                                color: orange,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'Customize',
                                style: TextStyle(
                                  color: AppColors.primaryDeep,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // You may also like
                    const Text(
                      'You May also like',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 80,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: BakeryState().products.length,
                        itemBuilder: (context, index) {
                          final p = BakeryState().products[index];
                          if (p.id == product.id) return const SizedBox.shrink();
                          return _buildRecommendedItem(p);
                        },
                      ),
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Bar
          Positioned(
            bottom: 20,
            left: 24,
            right: 24,
            child: Row(
              children: [
                // Quantity Selector
                Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: orange,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (quantity > 1) {
                            setState(() => quantity--);
                          }
                        },
                        child: const Text('-', style: TextStyle(fontSize: 24, color: AppColors.primaryDeep, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 20),
                      Text(
                        quantity.toString(),
                        style: const TextStyle(fontSize: 20, color: AppColors.primaryDeep, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {
                          setState(() => quantity++);
                        },
                        child: const Text('+', style: TextStyle(fontSize: 24, color: AppColors.primaryDeep, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                
                // Add Button
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      BakeryState().addToCart(product, quantity);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Added $quantity ${product.title} to cart!')),
                      );
                    },
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: orange,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: const Center(
                        child: Text(
                          'Add',
                          style: TextStyle(
                            color: Color(0xFF082E38),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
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
    );
  }

  Widget _buildWeightBadge(String weight) {
    bool isSelected = selectedWeight == weight;
    return GestureDetector(
      onTap: () {
        setState(() => selectedWeight = weight);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? orange : const Color(0xFFCDCECE),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          weight,
          style: TextStyle(
            color: isSelected ? darkTeal : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendedItem(BakeryProduct p) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BakeryProductDetailsScreen(product: p)),
        );
      },
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: NetworkImage(p.imageUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
