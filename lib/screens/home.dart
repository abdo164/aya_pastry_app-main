import 'package:flutter/material.dart';
import 'package:aya_pastry_app/screens/colors.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:aya_pastry_app/providers/cart_provider.dart';
import 'package:aya_pastry_app/screens/orderlist.dart';
import 'package:aya_pastry_app/screens/settings.dart';
import 'package:aya_pastry_app/screens/CartPage.dart';
import 'package:aya_pastry_app/screens/login_screen.dart';
import 'package:aya_pastry_app/screens/bakery_product_details_screen.dart';
import 'package:aya_pastry_app/screens/bakery_favourites_screen.dart';
import 'package:aya_pastry_app/screens/bakery_state.dart';
import 'address_saved.dart';
import 'contactus_page.dart';
import 'profile_page.dart';

// ════════════════════════════════════════════════════════════════════
//  🚀  Main — لازم يكون async ويشغل Supabase.initialize الأول
// ════════════════════════════════════════════════════════════════════
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://pqjpomrgvbzhjylpjies.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBxanBvbXJndmJ6aGp5bHBqaWVzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQ0Njk1NDUsImV4cCI6MjA5NDQ1MDUzNX0.a1tPJkRbgmJMh-cUfDpDKKaW01yF1SDW1L0o7m2yUZM',
  );

  runApp(const HomeScreen());
}

// ════════════════════════════════════════════════════════════════════
//  🧭  NavItem — كلاس مُعرَّف بشكل صريح
// ════════════════════════════════════════════════════════════════════
class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem(this.icon, this.label);
}

// ════════════════════════════════════════════════════════════════════
//  🖼️  App
// ════════════════════════════════════════════════════════════════════
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: MaterialApp(
        title: 'Aya Pastry',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2F37AA),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════
//  🖼️  Assets
// ════════════════════════════════════════════════════════════════════
class AppImages {
  static const String logo = 'assets/pics/logo.png';
  static const String offer1 = 'assets/pics/offer_1.png';
  static const String offer2 = 'assets/pics/offer_2.png';
  static const String offer3 = 'assets/pics/offer_3.png';
  static const String offer4 = 'assets/pics/offer_4.png';
  static const String offer5 = 'assets/pics/offer_5.png';
  static const String cat1 = 'assets/pics/cat_1.png';
  static const String cat2 = 'assets/pics/cat_2.png';
  static const String cat3 = 'assets/pics/cat_3.png';
  static const String cat4 = 'assets/pics/cat_4.png';
  static const String cat5 = 'assets/pics/cat_5.png';
  static const String cat6 = 'assets/pics/cat_6.png';
  static const String cat7 = 'assets/pics/cat_7.png';
  static const String cat8 = 'assets/pics/cat_8.png';
  static const String prod1 = 'assets/pics/prod_1.png';
  static const String prod2 = 'assets/pics/prod_2.png';
  static const String prod3 = 'assets/pics/prod_3.png';
  static const String prod4 = 'assets/pics/prod_4.png';
  static const String prod5 = 'assets/pics/prod_5.png';
  static const String prod6 = 'assets/pics/prod_6.png';
  static const String prod7 = 'assets/pics/prod_7.png';
  static const String prod8 = 'assets/pics/prod_8.png';
  static const String prod9 = 'assets/pics/prod_9.png';
  static const String prod10 = 'assets/pics/prod_10.png';
  static const String promo = 'assets/pics/promo.png';
  static const String avatar = 'assets/pics/avatar.png';
}

// ════════════════════════════════════════════════════════════════════
//  📦  Models
// ════════════════════════════════════════════════════════════════════
class OfferItem {
  final String title, subtitle, discount, imagePath;
  final String imageUrl;
  final Color overlayColor;
  const OfferItem(
    this.title,
    this.subtitle,
    this.discount,
    this.overlayColor,
    this.imagePath, {
    this.imageUrl = '',
  });
}

class CategoryItem {
  final String name, imagePath;
  final String imageUrl;
  final Color borderColor;
  const CategoryItem(
    this.name,
    this.imagePath,
    this.imageUrl,
    this.borderColor,
  );
}

class ProductItem {
  final String name, price, imagePath;
  final double rating;
  final Color cardColor;
  const ProductItem(
    this.name,
    this.price,
    this.rating,
    this.imagePath,
    this.cardColor,
  );
}

// ════════════════════════════════════════════════════════════════════
//  🗂️  Data
// ════════════════════════════════════════════════════════════════════
final List<OfferItem> offers = [
  OfferItem(
    'Eid Special',
    'Assorted Box 12 pcs',
    '20% OFF',
    AppColors.primaryDark,
    AppImages.offer1,
    imageUrl:
        'https://images.unsplash.com/photo-1558301211-0d8c8ddee6ec?w=600&auto=format&fit=crop',
  ),
  OfferItem(
    'Birthday Bundle',
    'Cake + 6 cupcakes',
    '15% OFF',
    AppColors.primary,
    AppImages.offer2,
    imageUrl:
        'https://images.unsplash.com/photo-1464349095431-e9a21285b5f3?w=600&auto=format&fit=crop',
  ),
  OfferItem(
    'Weekend Deal',
    'Cookies x 24',
    '25% OFF',
    AppColors.primaryLight,
    AppImages.offer3,
    imageUrl:
        'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?w=600&auto=format&fit=crop',
  ),
  OfferItem(
    'Loyalty Reward',
    'Free macaron with order',
    'FREE',
    AppColors.primaryDeep,
    AppImages.offer4,
    imageUrl:
        'https://images.unsplash.com/photo-1569864358642-9d1684040f43?w=600&auto=format&fit=crop',
  ),
  OfferItem(
    'Family Box',
    'Mix Oriental Sweets',
    '10% OFF',
    AppColors.goldDark,
    AppImages.offer5,
    imageUrl:
        'https://images.unsplash.com/photo-1517433670267-08bbd4be890f?w=600&auto=format&fit=crop',
  ),
];

final List<CategoryItem> categories = [
  CategoryItem(
    'All',
    '',
    'https://images.unsplash.com/photo-1495147466023-ac5c588e2e94?w=200&auto=format&fit=crop',
    AppColors.gold,
  ),
  CategoryItem(
    'Cakes',
    AppImages.cat1,
    'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=200&auto=format&fit=crop',
    AppColors.primary,
  ),
  CategoryItem(
    'Cupcakes',
    AppImages.cat2,
    'https://images.unsplash.com/photo-1587668178277-295251f900ce?w=200&auto=format&fit=crop',
    AppColors.primaryDark,
  ),
  CategoryItem(
    'Cookies',
    AppImages.cat3,
    'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?w=200&auto=format&fit=crop',
    AppColors.primaryDeep,
  ),
  CategoryItem(
    'Macarons',
    AppImages.cat4,
    'https://images.unsplash.com/photo-1569864358642-9d1684040f43?w=200&auto=format&fit=crop',
    AppColors.primaryLight,
  ),
  CategoryItem(
    'Brownies',
    AppImages.cat5,
    'https://images.unsplash.com/photo-1606890737304-57a1ca8a5b62?w=200&auto=format&fit=crop',
    AppColors.primary,
  ),
  CategoryItem(
    'Pastries',
    AppImages.cat6,
    'https://images.unsplash.com/photo-1530610476181-d83430b64dcd?w=200&auto=format&fit=crop',
    AppColors.primaryDark,
  ),
  CategoryItem(
    'Chocolates',
    AppImages.cat7,
    'https://images.unsplash.com/photo-1481391319762-47dff72954d9?w=200&auto=format&fit=crop',
    AppColors.primaryDeep,
  ),
  CategoryItem(
    'Donuts',
    AppImages.cat8,
    'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=200&auto=format&fit=crop',
    AppColors.primaryLight,
  ),
];

final List<ProductItem> products = [
  ProductItem(
    'Red Velvet Cake',
    'EGP 350',
    4.9,
    AppImages.prod1,
    AppColors.bgPage,
  ),
  ProductItem(
    'Lotus Cheesecake',
    'EGP 280',
    4.8,
    AppImages.prod2,
    AppColors.bgCardAlt,
  ),
  ProductItem(
    'Mini Cupcakes',
    'EGP 120',
    4.7,
    AppImages.prod3,
    AppColors.bgPage,
  ),
  ProductItem(
    'Nutella Brownies',
    'EGP 95',
    4.9,
    AppImages.prod4,
    AppColors.bgCardAlt,
  ),
  ProductItem(
    'French Macarons',
    'EGP 180',
    4.8,
    AppImages.prod5,
    AppColors.bgPage,
  ),
  ProductItem(
    'Croissant Box',
    'EGP 160',
    4.6,
    AppImages.prod6,
    AppColors.bgCardAlt,
  ),
  ProductItem(
    'Ferrero Cake',
    'EGP 420',
    5.0,
    AppImages.prod7,
    AppColors.bgPage,
  ),
  ProductItem(
    'Blueberry Tart',
    'EGP 75',
    4.7,
    AppImages.prod8,
    AppColors.bgCardAlt,
  ),
  ProductItem(
    'Caramel Eclairs',
    'EGP 110',
    4.8,
    AppImages.prod9,
    AppColors.bgPage,
  ),
  ProductItem(
    'Pistachio Basbousa',
    'EGP 200',
    4.9,
    AppImages.prod10,
    AppColors.bgCardAlt,
  ),
];

// ════════════════════════════════════════════════════════════════════
//  🏠  HomePage
// ════════════════════════════════════════════════════════════════════
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  // Controllers & Keys
  final PageController _pageController = PageController();
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late AnimationController _waveController;

  // State
  int _selectedNav = 0;
  int _hoveredProduct = -1;
  String _displayName = 'User';
  String _selectedCategory = 'All';

  // Nav items
  final List<_NavItem> _navItems = const [
    _NavItem(Icons.home_rounded, 'Home'),
    _NavItem(Icons.favorite_rounded, 'Favourites'),
    _NavItem(Icons.shopping_bag_rounded, 'Orders'),
    _NavItem(Icons.location_on_rounded, 'Addresses'),
    _NavItem(Icons.person_rounded, 'Profile'),
  ];

  // ── Lifecycle ────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
    _fetchData();
    // Listen to BakeryState changes (favourites, products)
    BakeryState().addListener(_onBakeryStateChanged);
  }

  @override
  void dispose() {
    BakeryState().removeListener(_onBakeryStateChanged);
    _pageController.dispose();
    _waveController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onBakeryStateChanged() {
    if (mounted) setState(() {});
  }

  // ── Data ─────────────────────────────────────────────────────────
  Future<void> _fetchData() async {
    final prefs = await SharedPreferences.getInstance();
    final user = Supabase.instance.client.auth.currentUser;

    final String fullName =
        user?.userMetadata?['full_name'] as String? ??
        prefs.getString('userName') ??
        'User';

    final String firstName = fullName.trim().split(' ').first;

    if (mounted) {
      setState(() => _displayName = fullName);
    }

    final bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

    if (!mounted) return;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      await Future.delayed(const Duration(milliseconds: 300));

      if (!mounted) return;

      showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel: 'Welcome',
        transitionDuration: const Duration(milliseconds: 450),
        routeSettings: const RouteSettings(name: 'welcome_dialog'),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SizedBox.shrink(),
        transitionBuilder: (ctx, animation, _, _) {
          return ScaleTransition(
            scale: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutBack,
            ),
            child: FadeTransition(
              opacity: animation,
              child: Center(
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: 300,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E2A78),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('👋', style: TextStyle(fontSize: 26)),
                            const SizedBox(width: 8),
                            Text(
                              isFirstTime ? 'Welcome' : 'Welcome back',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          isFirstTime
                              ? 'Happy to see you with us, $firstName'
                              : 'Hey $firstName, good to see you again',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF1E2A78),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () =>
                              Navigator.of(ctx, rootNavigator: true).pop(),
                          child: const Text("Let's Start"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
    });

    await prefs.setBool('isFirstTime', false);
  }

  // ── Build ─────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.bgPage,
      drawer: _buildSidebar(),
      bottomNavigationBar: _buildBottomNav(),
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          onPageChanged: (index) {
            if (index < _navItems.length) {
              setState(() => _selectedNav = index);
            }
          },
          children: [
            // 0: Home
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(),
                        _buildSearchBar(),
                        _buildOffersSection(),
                        _buildCategoriesSection(),
                        _buildPopularSection(),
                        _buildPromoSection(),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // 1: Favourites
            const BakeryFavouritesScreen(),
            // 2: My Orders
            const OrderListPage(),
            // 3: Saved Addresses
            AddressSaved(parentScaffoldKey: _scaffoldKey),
            // 4: Profile
            ProfilePage(
              parentScaffoldKey: _scaffoldKey,
              onTabChanged: (index) {
                setState(() => _selectedNav = index);
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
            ),
            // 5: Gift Cards
            const Center(
              child: Text('Gift Cards Page', style: TextStyle(fontSize: 20)),
            ),
            // 6: Settings
            const SettingsPage(),
            // 7: Contact Us
            ContactUsPage(parentScaffoldKey: _scaffoldKey),
          ],
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.bgHeaderStart, AppColors.bgHeaderEnd],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -30,
            right: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryLight.withValues(alpha: 0.15),
              ),
            ),
          ),
          Positioned(
            bottom: -20,
            left: -30,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.gold.withValues(alpha: 0.10),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              children: [
                // Top row: menu + notification
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => _scaffoldKey.currentState?.openDrawer(),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.menu_rounded,
                          color: AppColors.textOnDark,
                          size: 22,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartPage(),
                        ),
                      ),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.shopping_cart_outlined,
                          color: AppColors.textOnDark,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Welcome card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 22,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.20),
                    ),
                  ),
                  child: Column(
                    children: [
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [AppColors.goldLight, AppColors.gold],
                        ).createShader(bounds),
                        child: Text(
                          'Welcome to Aya Pastry, ${_displayName.trim().split(' ').first}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.3,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'ELHanovil Branch - Alexandria',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textOnDark.withValues(alpha: 0.70),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Logo
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.gold.withValues(alpha: 0.70),
                            width: 2.5,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            AppImages.logo,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  color: Colors.white.withValues(alpha: 0.15),
                                  child: const Icon(
                                    Icons.image_rounded,
                                    color: AppColors.goldLight,
                                    size: 36,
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
          ),
        ],
      ),
    );
  }

  // ── Search Bar ────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.bgCard,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.10),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search cakes, pastries, cookies',
            hintStyle: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 14,
            ),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppColors.primary,
              size: 22,
            ),
            suffixIcon: Container(
              margin: const EdgeInsets.all(6),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.tune_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 4,
            ),
          ),
        ),
      ),
    );
  }

  // ── Offers ────────────────────────────────────────────────────────
  Widget _buildOffersSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Special Offers', 'See all'),
        SizedBox(
          height: 165,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            physics: const BouncingScrollPhysics(),
            itemCount: offers.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, i) {
              final o = offers[i];
              return ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  width: 230,
                  height: 165,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        o.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Container(color: o.overlayColor),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              o.overlayColor.withValues(alpha: 0.25),
                              o.overlayColor.withValues(alpha: 0.82),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.gold.withValues(alpha: 0.92),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                o.discount,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  o.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  o.subtitle,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.80),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── Categories ────────────────────────────────────────────────────
  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('All Categories', 'View all'),
        SizedBox(
          height: 108,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            physics: const BouncingScrollPhysics(),
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 16),
            itemBuilder: (context, i) {
              final c = categories[i];
              final isSelected = _selectedCategory == c.name;
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedCategory = c.name);
                },
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? c.borderColor.withValues(alpha: 0.25)
                            : c.borderColor.withValues(alpha: 0.10),
                        border: Border.all(
                          color: isSelected
                              ? c.borderColor
                              : c.borderColor.withValues(alpha: 0.40),
                          width: isSelected ? 2.5 : 1.8,
                        ),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          c.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.image_outlined,
                            color: c.borderColor,
                            size: 26,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      c.name,
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontSize: 11,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── Popular Products ──────────────────────────────────────────────
  Widget _buildPopularSection() {
    final bakeryProducts = BakeryState().getByCategory(_selectedCategory);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Popular Products', 'See all'),
        SizedBox(
          height: 230,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            physics: const BouncingScrollPhysics(),
            itemCount: bakeryProducts.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, i) {
              final p = bakeryProducts[i];
              final isActive = _hoveredProduct == i;
              final cardColor = i.isEven
                  ? AppColors.bgPage
                  : AppColors.bgCardAlt;
              return GestureDetector(
                onTapDown: (_) => setState(() => _hoveredProduct = i),
                onTapUp: (_) {
                  setState(() => _hoveredProduct = -1);
                  // Navigate to product details screen with actual BakeryProduct
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          BakeryProductDetailsScreen(product: p),
                    ),
                  );
                },
                onTapCancel: () => setState(() => _hoveredProduct = -1),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                  width: isActive ? 160 : 144,
                  transform: Matrix4.identity()
                    ..translate(0.0, isActive ? -7.0 : 0.0),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.20),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.07),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                    border: Border.all(
                      color: isActive
                          ? AppColors.primary.withValues(alpha: 0.40)
                          : AppColors.primarySurface,
                      width: isActive ? 1.5 : 1,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Product image from network
                        ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: SizedBox(
                            width: double.infinity,
                            height: 105,
                            child: Image.network(
                              p.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.08,
                                    ),
                                    child: const Icon(
                                      Icons.image_outlined,
                                      color: AppColors.primary,
                                      size: 36,
                                    ),
                                  ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Product name
                        Text(
                          p.title,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.price,
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.star_rounded,
                                        color: AppColors.gold,
                                        size: 13,
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        p.averageRating,
                                        style: const TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Favourite heart icon
                            GestureDetector(
                              onTap: () {
                                BakeryState().toggleFavourite(p.id);
                              },
                              child: Icon(
                                p.isFavourite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: p.isFavourite
                                    ? Colors.redAccent
                                    : AppColors.textMuted,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── Promo ─────────────────────────────────────────────────────────
  Widget _buildPromoSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: SizedBox(
          width: double.infinity,
          height: 155,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                AppImages.promo,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primaryDeep, AppColors.primaryDark],
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColors.primaryDeep.withValues(alpha: 0.88),
                      AppColors.primaryDeep.withValues(alpha: 0.25),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withValues(alpha: 0.20),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppColors.gold.withValues(alpha: 0.50),
                          ),
                        ),
                        child: const Text(
                          'FREE DELIVERY',
                          style: TextStyle(
                            color: AppColors.goldLight,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Order above\nEGP 500 today!',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          height: 1.1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Order Now',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Bottom Nav ────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.10),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(_navItems.length, (i) {
          final item = _navItems[i];
          final isSelected = _selectedNav == i;
          return GestureDetector(
            onTap: () {
              setState(() => _selectedNav = i);
              _pageController.animateToPage(
                i,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: 0.12)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.icon,
                    size: 22,
                    color: isSelected ? AppColors.primary : AppColors.textMuted,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // ── Sidebar ───────────────────────────────────────────────────────
  Widget _buildSidebar() {
    return Drawer(
      backgroundColor: AppColors.sidebarBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 60),
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.gold, width: 2.5),
            ),
            child: ClipOval(
              child: Image.asset(
                AppImages.avatar,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppColors.primary,
                  child: const Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Welcome Back!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Aya Pastry Member',
            style: TextStyle(
              color: AppColors.sidebarItem.withValues(alpha: 0.70),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 28),
          Divider(
            color: Colors.white.withValues(alpha: 0.10),
            height: 1,
            indent: 24,
            endIndent: 24,
          ),
          const SizedBox(height: 12),
          ..._buildSidebarItems(),
          const Spacer(),
          Divider(
            color: Colors.white.withValues(alpha: 0.10),
            height: 1,
            indent: 24,
            endIndent: 24,
          ),
          _buildSidebarTile(Icons.settings_rounded, 'Settings', 6),
          _buildSidebarTile(Icons.contact_support_rounded, 'Contact Us', 7),
          const SizedBox(height: 12),
          _buildLogoutButton(),
          const SizedBox(height: 28),
        ],
      ),
    );
  }

  List<Widget> _buildSidebarItems() {
    final List<Map<String, dynamic>> items = [
      {'icon': Icons.home_rounded, 'label': 'Home', 'index': 0},
      {'icon': Icons.favorite_rounded, 'label': 'Favourites', 'index': 1},
      {'icon': Icons.shopping_bag_rounded, 'label': 'My Orders', 'index': 2},
      {
        'icon': Icons.location_on_rounded,
        'label': 'Saved Addresses',
        'index': 3,
      },
      {'icon': Icons.person_rounded, 'label': 'My Profile', 'index': 4},
    ];

    final int currentIndex = _selectedNav;

    return items.map((e) {
      final int pageIndex = e['index'] as int;
      final bool isActive = currentIndex == pageIndex;

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.sidebarActive.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: isActive
              ? Border.all(
                  color: AppColors.sidebarActive.withValues(alpha: 0.40),
                )
              : null,
        ),
        child: ListTile(
          dense: true,
          leading: Icon(
            e['icon'] as IconData,
            color: isActive ? AppColors.gold : AppColors.sidebarItem,
            size: 20,
          ),
          title: Text(
            e['label'] as String,
            style: TextStyle(
              color: isActive ? AppColors.goldLight : AppColors.sidebarItem,
              fontSize: 14,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          onTap: () {
            Navigator.pop(context);
            _pageController.animateToPage(
              pageIndex,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
            setState(() {});
          },
        ),
      );
    }).toList();
  }

  Widget _buildSidebarTile(IconData icon, String label, int pageIndex) {
    final int currentIndex = _pageController.hasClients
        ? (_pageController.page?.round() ?? 0)
        : 0;
    final bool isActive = currentIndex == pageIndex;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.sidebarActive.withValues(alpha: 0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        dense: true,
        leading: Icon(
          icon,
          color: isActive ? AppColors.gold : AppColors.sidebarItem,
          size: 20,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? AppColors.goldLight : AppColors.sidebarItem,
            fontSize: 14,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        onTap: () {
          Navigator.pop(context);
          _pageController.animateToPage(
            pageIndex,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
          setState(() {});
        },
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
      child: ListTile(
        dense: true,
        leading: const Icon(
          Icons.logout_rounded,
          color: Colors.redAccent,
          size: 20,
        ),
        title: const Text(
          'Logout',
          style: TextStyle(
            color: Colors.redAccent,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        onTap: () async {
          Navigator.pop(context); // Close Drawer
          await Supabase.instance.client.auth.signOut();
          if (!mounted) return;
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        },
      ),
    );
  }

  // ── Section Header ────────────────────────────────────────────────
  Widget _buildSectionHeader(String title, String action) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            action,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
