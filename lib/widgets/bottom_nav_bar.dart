import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatefulWidget {
    const CustomBottomNavBar({Key? key}) : super(key: key);

    @override
    State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
    int _selectedIndex = 0;

    @override
    Widget build(BuildContext context) {
        return Container(
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                ),
                boxShadow: [
                    BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        spreadRadius: 2,
                        blurRadius: 8,
                        offset: const Offset(0, -2),
                    ),
                ],
            ),
            child: ClipRRect(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                ),
                child: BottomNavigationBar(
                    currentIndex: _selectedIndex,
                    onTap: (index) => setState(() => _selectedIndex = index),
                    type: BottomNavigationBarType.fixed,
                    backgroundColor: Colors.white,
                    selectedItemColor: Colors.green,
                    unselectedItemColor: Colors.grey,
                    selectedFontSize: 12,
                    unselectedFontSize: 12,
                    elevation: 0,
                    items: const [
                        BottomNavigationBarItem(
                            icon: Icon(Icons.home_outlined),
                            activeIcon: Icon(Icons.home),
                            label: 'Home',
                        ),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.shopping_cart_outlined),
                            activeIcon: Icon(Icons.shopping_cart),
                            label: 'Cart',
                        ),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.favorite_border),
                            activeIcon: Icon(Icons.favorite),
                            label: 'Wishlist',
                        ),
                        BottomNavigationBarItem(
                            icon: Icon(Icons.person_outline),
                            activeIcon: Icon(Icons.person),
                            label: 'Profile',
                        ),
                    ],
                ),
            ),
        );
    }
}
