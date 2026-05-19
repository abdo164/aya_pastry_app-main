import 'package:flutter/material.dart';
import 'bakery_state.dart';
import 'bakery_product_details_screen.dart';
import 'colors.dart';

class BakeryFavouritesScreen extends StatefulWidget {
  const BakeryFavouritesScreen({super.key});

  @override
  State<BakeryFavouritesScreen> createState() => _BakeryFavouritesScreenState();
}

class _BakeryFavouritesScreenState extends State<BakeryFavouritesScreen> {
  final Color darkTeal = AppColors.primaryDeep;
  final Color orange = AppColors.gold;
  final Color greyBg = AppColors.bgPage;

  @override
  void initState() {
    super.initState();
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
    final favourites = BakeryState().favourites;

    return Scaffold(
      backgroundColor: greyBg,
      body: Column(
        children: [
          // Header section
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: darkTeal,
              image: const DecorationImage(
                image: NetworkImage(
                    'https://images.unsplash.com/photo-1481391319762-47dff72954d9?w=600&auto=format&fit=crop'),
                fit: BoxFit.cover,
                opacity: 0.1,
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Builder(
                      builder: (context) {
                        final bool canPop = Navigator.canPop(context);
                        if (canPop) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Icon(Icons.arrow_back_ios, color: orange, size: 28),
                          );
                        } else {
                          return GestureDetector(
                            onTap: () {
                              Scaffold.of(context).openDrawer();
                            },
                            child: Icon(Icons.menu_rounded, color: orange, size: 28),
                          );
                        }
                      },
                    ),
                    const Spacer(),
                    const Text(
                      'Favourites',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),

          // List of Favourites
          Expanded(
            child: favourites.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_border, color: darkTeal.withAlpha(100), size: 64),
                        const SizedBox(height: 16),
                        Text(
                          'No favourites yet!',
                          style: TextStyle(color: darkTeal, fontSize: 18),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap the heart icon on any product to add it here.',
                          style: TextStyle(color: darkTeal.withAlpha(150), fontSize: 14),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: favourites.length,
                    itemBuilder: (context, index) {
                      return _buildFavouriteItem(favourites[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavouriteItem(BakeryProduct product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BakeryProductDetailsScreen(product: product),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        height: 120,
        decoration: BoxDecoration(
          color: darkTeal,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(51),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Image.network(
                product.imageUrl,
                width: 110,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            
            // Details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            BakeryState().toggleFavourite(product.id);
                          },
                          child: Icon(Icons.favorite, color: orange, size: 20),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.description,
                      style: const TextStyle(
                        color: Color(0xFFA8B4B8),
                        fontSize: 10,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(Icons.star, color: orange, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          product.averageRating,
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          product.price,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            BakeryState().addToCart(product, 1);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Added ${product.title} to cart!')),
                            );
                          },
                          child: Icon(Icons.add_circle_outline, color: orange, size: 24),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
