import 'package:flutter/material.dart';
import 'package:shebi/widgets/bottomNavBar.dart';
import 'package:shebi/widgets/login.dart';
import 'package:shebi/widgets/order.dart';
class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    FeaturedScreens(),
    OrderScreen(),
    Login(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: "Order",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.login),
            label: "Login",
          ),
        ],
      ),
    );
  }
}

class FeaturedScreens extends StatelessWidget {
  const FeaturedScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: FeaturedScreen(),
    );
  }
}


