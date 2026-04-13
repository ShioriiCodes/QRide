import 'package:flutter/material.dart';
import 'package:qride_app/features/booking/screens/booking_history_screen.dart';
import 'package:qride_app/features/booking/screens/booking_screen.dart';
import 'package:qride_app/features/business_owner/screens/manage_products_screen.dart';
import 'package:qride_app/features/business_owner/screens/my_listings_screen.dart';
import 'package:qride_app/features/profile/screens/profile_screen.dart';
import 'package:qride_app/shared/widgets/app_card.dart';
import 'package:qride_app/shared/widgets/category_card.dart';

class BusinessOwnerHomeScreen extends StatefulWidget {
  const BusinessOwnerHomeScreen({super.key});

  @override
  State<BusinessOwnerHomeScreen> createState() => _BusinessOwnerHomeScreenState();
}

class _BusinessOwnerHomeScreenState extends State<BusinessOwnerHomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      const _DashboardTab(),
      const ManageProductsScreen(),
      const BookingHistoryScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2),
            label: 'Products',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Bookings',
          ),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _DashboardTab extends StatelessWidget {
  const _DashboardTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Business Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: const [
              Expanded(
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total Products'),
                      SizedBox(height: 6),
                      Text('24', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Active Bookings'),
                      SizedBox(height: 6),
                      Text('5', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          CategoryCard(
            title: 'Add Food Item',
            subtitle: 'Create a new food product listing',
            icon: Icons.fastfood_rounded,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageProductsScreen())),
          ),
          const SizedBox(height: 10),
          CategoryCard(
            title: 'Add Hardware Item',
            subtitle: 'Create a new hardware product listing',
            icon: Icons.hardware_rounded,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ManageProductsScreen())),
          ),
          const SizedBox(height: 10),
          CategoryCard(
            title: 'Book a Driver',
            subtitle: 'Request delivery or transport support',
            icon: Icons.local_shipping_rounded,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingScreen())),
          ),
          const SizedBox(height: 10),
          CategoryCard(
            title: 'My Listings',
            subtitle: 'View all your posted products',
            icon: Icons.storefront_rounded,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MyListingsScreen())),
          ),
        ],
      ),
    );
  }
}
