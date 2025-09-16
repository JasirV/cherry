import 'package:flutter/material.dart';
import 'package:shebi/widgets/bottomNavBar.dart';
import 'package:shebi/widgets/userList.dart';
import 'package:shebi/widgets/productsPage.dart';
class TopStatsBar extends StatelessWidget {
  const TopStatsBar({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double cardSize = screenWidth * 0.22;

    // Dynamic horizontal padding (5% of screen width, min 12, max 24)
    double horizontalPadding = (screenWidth * 0.05);

    return SizedBox(
      height: cardSize + 20,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 10,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center, // ✅ Properly centered
          children: [
            _StatCard(
              title: 'Orders',
              color: const Color(0xFF1976D2),
              brightColor: const Color(0xFFBBDEFB),
              icon: Icons.shopping_cart,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FeaturedScreen(),
                  ),
                );
              },
            ),
            _StatCard(
              title: 'Users',
              color: const Color(0xFF388E3C),
              brightColor: const Color(0xFFC8E6C9),
              icon: Icons.person,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const UserListPage()),
                );
              },
            ),
            _StatCard(
              title: 'Products',
              color: const Color(0xFFFBC02D),
              brightColor: const Color(0xFFFFF9C4),
              icon: Icons.inventory_2,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProductsPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final Color color;
  final Color brightColor;
  final IconData icon;
  final VoidCallback? onTap;

  const _StatCard({
    required this.title,
    required this.color,
    required this.brightColor,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double cardSize = MediaQuery.of(context).size.width * 0.22;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        width: cardSize,
        height: cardSize,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, brightColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: cardSize * 0.38, color: Colors.white),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: cardSize * 0.16,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
