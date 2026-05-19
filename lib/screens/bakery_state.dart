import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BakeryProduct {
  final String id;
  final String title;
  final String description;
  final String price;
  final String imageUrl;
  final String category;
  bool isFavourite;
  
  // Rating stats
  double totalRatingSum;
  int ratingCount;
  int? userRating;

  BakeryProduct({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.category = 'All',
    this.isFavourite = false,
    this.totalRatingSum = 0,
    this.ratingCount = 0,
    this.userRating,
  });

  factory BakeryProduct.fromMap(Map<String, dynamic> map) {
    return BakeryProduct(
      id: map['id'].toString(),
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      price: map['price'] ?? '',
      imageUrl: map['image_url'] ?? '',
      category: map['category'] ?? 'All',
      totalRatingSum: double.tryParse(map['total_rating_sum']?.toString() ?? '0') ?? 0.0,
      ratingCount: map['rating_count'] ?? 0,
    );
  }

  String get averageRating {
    if (ratingCount == 0) return '0.0';
    return (totalRatingSum / ratingCount).toStringAsFixed(1);
  }
}

class BakeryState extends ChangeNotifier {
  static final BakeryState _instance = BakeryState._internal();
  factory BakeryState() => _instance;
  
  BakeryState._internal() {
    // Products matching the home page with network images
    _products = [
      BakeryProduct(
        id: '1',
        title: 'Red Velvet Cake',
        description: 'A luxurious red velvet cake with cream cheese frosting, perfectly moist and rich in flavor. A signature treat from Aya Pastry.',
        price: 'EGP 350',
        category: 'Cakes',
        imageUrl: 'https://images.unsplash.com/photo-1616541823729-00fe0aacd32c?w=500&auto=format&fit=crop',
        totalRatingSum: 49.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '2',
        title: 'Lotus Cheesecake',
        description: 'Creamy cheesecake topped with Lotus Biscoff spread and crushed biscuits. A heavenly combination of smooth and crunchy textures.',
        price: 'EGP 280',
        category: 'Cakes',
        imageUrl: 'https://images.unsplash.com/photo-1567171466295-4afa63d45416?w=500&auto=format&fit=crop',
        totalRatingSum: 48.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '3',
        title: 'Mini Cupcakes',
        description: 'Adorable bite-sized cupcakes with colorful buttercream frosting. Perfect for parties and celebrations.',
        price: 'EGP 120',
        category: 'Cupcakes',
        imageUrl: 'https://images.unsplash.com/photo-1587668178277-295251f900ce?w=500&auto=format&fit=crop',
        totalRatingSum: 47.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '4',
        title: 'Nutella Brownies',
        description: 'Rich, fudgy brownies swirled with premium Nutella hazelnut spread. Decadent chocolate indulgence in every bite.',
        price: 'EGP 95',
        category: 'Brownies',
        imageUrl: 'https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?w=500&auto=format&fit=crop',
        totalRatingSum: 49.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '5',
        title: 'French Macarons',
        description: 'Delicate French macarons in assorted flavors — pistachio, rose, vanilla, and chocolate. Light, crispy shells with smooth ganache filling.',
        price: 'EGP 180',
        category: 'Macarons',
        imageUrl: 'https://images.unsplash.com/photo-1569864358642-9d1684040f43?w=500&auto=format&fit=crop',
        totalRatingSum: 48.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '6',
        title: 'Croissant Box',
        description: 'Freshly baked butter croissants, golden and flaky. Box of 6 classic French croissants, perfect for breakfast.',
        price: 'EGP 160',
        category: 'Pastries',
        imageUrl: 'https://images.unsplash.com/photo-1530610476181-d83430b64dcd?w=500&auto=format&fit=crop',
        totalRatingSum: 46.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '7',
        title: 'Ferrero Cake',
        description: 'A showstopping chocolate cake layered with Ferrero Rocher hazelnut cream and topped with whole Ferrero chocolates.',
        price: 'EGP 420',
        category: 'Cakes',
        imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=500&auto=format&fit=crop',
        totalRatingSum: 50.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '8',
        title: 'Blueberry Tart',
        description: 'Fresh blueberry tart with buttery shortcrust pastry and vanilla custard filling, topped with glazed blueberries.',
        price: 'EGP 75',
        category: 'Pastries',
        imageUrl: 'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=500&auto=format&fit=crop',
        totalRatingSum: 47.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '9',
        title: 'Caramel Eclairs',
        description: 'Classic French eclairs filled with rich caramel pastry cream and topped with a glossy caramel glaze.',
        price: 'EGP 110',
        category: 'Pastries',
        imageUrl: 'https://images.unsplash.com/photo-1509365465985-25d11c17e812?w=500&auto=format&fit=crop',
        totalRatingSum: 48.0,
        ratingCount: 10,
      ),
      BakeryProduct(
        id: '10',
        title: 'Pistachio Basbousa',
        description: 'Traditional Egyptian semolina cake soaked in sweet syrup, generously topped with crushed pistachios. An oriental delight.',
        price: 'EGP 200',
        category: 'Cookies',
        imageUrl: 'https://images.unsplash.com/photo-1579372786545-d24232daf58c?w=500&auto=format&fit=crop',
        totalRatingSum: 49.0,
        ratingCount: 10,
      ),
    ];
    
    // Attempt to fetch from Supabase
    fetchProducts();
  }

  late List<BakeryProduct> _products;
  bool isLoading = false;

  List<BakeryProduct> get products => _products;
  List<BakeryProduct> get favourites => _products.where((p) => p.isFavourite).toList();

  /// Get products filtered by category. If category is 'All' or null, returns all.
  List<BakeryProduct> getByCategory(String? category) {
    if (category == null || category == 'All') return _products;
    return _products.where((p) => p.category == category).toList();
  }

  Future<void> fetchProducts() async {
    try {
      final supabase = Supabase.instance.client;
      
      isLoading = true;
      notifyListeners();

      final data = await supabase.from('products').select();
      if (data.isNotEmpty) {
        _products = data.map((e) => BakeryProduct.fromMap(e)).toList();

        final userId = supabase.auth.currentUser?.id;
        if (userId != null) {
          final favData = await supabase.from('user_favourites').select('product_id').eq('user_id', userId);
          final favProductIds = favData.map((e) => e['product_id'].toString()).toSet();

          final ratingData = await supabase.from('user_ratings').select('product_id, rating').eq('user_id', userId);
          final userRatingsMap = {for (var item in ratingData) item['product_id'].toString(): item['rating'] as int};

          for (var product in _products) {
            product.isFavourite = favProductIds.contains(product.id);
            product.userRating = userRatingsMap[product.id];
          }
        }
      }
    } catch (e) {
      debugPrint('Error fetching products from Supabase: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavourite(String id) async {
    final index = _products.indexWhere((p) => p.id == id);
    if (index == -1) return;
    
    final product = _products[index];
    final newFavState = !product.isFavourite;
    product.isFavourite = newFavState;
    notifyListeners();

    try {
      final supabase = Supabase.instance.client;
      
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) {
        // Not logged in — keep local state only, don't revert
        debugPrint("Favourite toggled locally (user not logged in)");
        return;
      }

      if (newFavState) {
        await supabase.from('user_favourites').insert({
          'user_id': userId,
          'product_id': id,
        });
      } else {
        await supabase.from('user_favourites')
            .delete()
            .match({'user_id': userId, 'product_id': id});
      }
    } catch (e) {
      // Don't revert — keep local state so favourites still work offline
      debugPrint('Error syncing favourite to Supabase: $e');
    }
  }

  Future<void> rateProduct(String id, int rating) async {
    final index = _products.indexWhere((p) => p.id == id);
    if (index == -1) return;

    final product = _products[index];
    final existingRating = product.userRating;
    
    // Optimistic UI update
    if (existingRating != null) {
      product.totalRatingSum = product.totalRatingSum - existingRating + rating;
    } else {
      product.totalRatingSum += rating;
      product.ratingCount++;
    }
    product.userRating = rating;
    notifyListeners();

    try {
      final supabase = Supabase.instance.client;
      
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) {
        debugPrint("Rating saved locally (user not logged in)");
        return;
      }

      await supabase.from('user_ratings').upsert({
        'user_id': userId,
        'product_id': id,
        'rating': rating,
      }, onConflict: 'user_id, product_id');

      // Update product's total rating on Supabase table as well
      await supabase.from('products').update({
        'total_rating_sum': product.totalRatingSum,
        'rating_count': product.ratingCount,
      }).eq('id', id);

    } catch (e) {
      debugPrint('Error syncing rating to Supabase: $e');
    }
  }

  void addToCart(BakeryProduct product, int quantity) {
    debugPrint('Added ${product.title} x$quantity to cart');
    notifyListeners();
  }
}
