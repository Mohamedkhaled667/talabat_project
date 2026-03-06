import 'package:flutter/material.dart';

import 'cart_screen.dart';
import 'orders_list/orders_list_view.dart';
import 'product_details/view/product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    _HomeContent(),
    _FavoritesScreen(),
    _OrdersScreen(),
    _ProfileScreen(),
  ];

  void _onItemSelected(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FB),
      body: SafeArea(
        child: _screens[_currentIndex],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFF55540),
        elevation: 4,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const CartScreen(),
            ),
          );
        },
        child: const Icon(
          Icons.shopping_cart_outlined,
          color: Colors.white,
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 6,
        color: Colors.white,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                index: 0,
                currentIndex: _currentIndex,
                onTap: _onItemSelected,
              ),
              _NavItem(
                icon: Icons.favorite_border,
                index: 1,
                currentIndex: _currentIndex,
                onTap: _onItemSelected,
              ),
              const SizedBox(width: 48),
              _NavItem(
                icon: Icons.receipt_long_outlined,
                index: 2,
                currentIndex: _currentIndex,
                onTap: _onItemSelected,
              ),
              _NavItem(
                icon: Icons.person_outline,
                index: 3,
                currentIndex: _currentIndex,
                onTap: _onItemSelected,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final int index;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.icon,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = index == currentIndex;
    final Color color =
        isActive ? const Color(0xFFF55540) : const Color(0xFF292D32);

    return InkWell(
      onTap: () => onTap(index),
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        width: 48,
        height: 56,
        child: Icon(
          icon,
          color: color,
          size: 26,
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    const bottomBarHeight = 90.0;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16 + bottomBarHeight),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage('assets/images/person.png'),
                  backgroundColor: Color(0xffF8F9FB),
                ),
                Column(
                  children: const [
                    Text('الموقع الحالي', style: TextStyle(fontSize: 12)),
                    SizedBox(height: 4),
                    Text(
                      '19 الشيخ أحمد الصاوي , مدينة نصر',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const Icon(Icons.notifications_none, size: 28),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              height: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.orange),
              ),
              child: Row(
                children: const [
                  Icon(Icons.search, color: Colors.orange),
                  Expanded(
                    child: Text(
                      'تبحث عن وجبة معينة ؟',
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                CategoryItem(
                  'وجبات سريعة',
                  'assets/images/burger.png',
                  Color(0xFFFF6E5A),
                ),
                SizedBox(width: 7),
                CategoryItem(
                  'مشويات',
                  'assets/images/grill.png',
                  Color(0xFFF7C6D0),
                ),
                SizedBox(width: 7),
                CategoryItem(
                  'مأكولات بحرية',
                  'assets/images/seafood.png',
                  Color(0xFF00B5AA),
                ),
                SizedBox(width: 7),
                CategoryItem(
                  'لحوم',
                  'assets/images/meat.png',
                  Color(0xFFB9EFE9),
                ),
              ],
            ),
            Container(
              height: 180,
              margin: const EdgeInsets.only(top: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/images/menu.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: const [
                Icon(
                  Icons.local_fire_department,
                  color: Colors.red,
                  size: 26,
                ),
                SizedBox(width: 6),
                Text(
                  'الأفضل خلال اليوم',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FoodCard(
                  'مكرونة بالصوص',
                  'assets/images/grill.png',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ProductDetailsScreen.demo(),
                      ),
                    );
                  },
                ),
                FoodCard(
                  'برجر سبايسي',
                  'assets/images/burger.png',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ProductDetailsScreen.demo(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoritesScreen extends StatelessWidget {
  const _FavoritesScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'المفضلة',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class _OrdersScreen extends StatelessWidget {
  const _OrdersScreen();

  @override
  Widget build(BuildContext context) {
    return const OrdersListView();
  }
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'الحساب الشخصي',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String title;
  final String image;
  final Color color;

  const CategoryItem(this.title, this.image, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Image.asset(image),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}

class FoodCard extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback? onTap;

  const FoodCard(this.title, this.image, {this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0x0F000000),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                height: 150,
                decoration: const BoxDecoration(
                  color: Color(0xffFFF1F1),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16),
                    topLeft: Radius.circular(16),
                  ),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  image,
                  height: 150,
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const SizedBox(height: 4),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    const Text('وجبات سريعة', style: TextStyle(fontSize: 12)),
                    const SizedBox(height: 8),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '150 ج.م',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF6E5A),
                          ),
                        ),
                        Icon(
                          Icons.shopping_cart,
                          color: Colors.orange,
                        ),
                      ],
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
}

