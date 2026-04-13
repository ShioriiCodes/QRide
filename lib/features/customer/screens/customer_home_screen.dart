import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:qride_app/core/constants/app_constants.dart';
import 'package:qride_app/features/booking/screens/booking_history_screen.dart';
import 'package:qride_app/features/booking/screens/booking_screen.dart';
import 'package:qride_app/features/chat/screens/chat_screen.dart';
import 'package:qride_app/features/customer/screens/foods_screen.dart';
import 'package:qride_app/features/customer/screens/hardware_screen.dart';
import 'package:qride_app/features/profile/screens/profile_screen.dart';
import 'package:qride_app/shared/widgets/category_card.dart';
import 'package:qride_app/shared/widgets/category_button.dart';
import 'package:qride_app/shared/widgets/map_not_configured_view.dart';
import 'package:qride_app/shared/widgets/map_search_bar.dart';
import 'package:qride_app/shared/widgets/app_bottom_sheet.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      const _CustomerMapHomeTab(),
      const BookingHistoryScreen(),
      const ChatScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: KeyedSubtree(
          key: ValueKey(selectedIndex),
          child: screens[selectedIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) => setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Bookings',
          ),
          NavigationDestination(icon: Icon(Icons.chat_outlined), selectedIcon: Icon(Icons.chat), label: 'Messages'),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _CustomerMapHomeTab extends StatelessWidget {
  const _CustomerMapHomeTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          if (AppConstants.hasGoogleMapsKey)
            const GoogleMap(
              myLocationEnabled: true,
              myLocationButtonEnabled: false,
              initialCameraPosition: CameraPosition(target: LatLng(9.7476, 118.7384), zoom: 14),
            )
          else
            const MapNotConfiguredView(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: MapSearchBar(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const BookingScreen()),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  FloatingActionButton.small(
                    heroTag: 'notif-btn',
                    onPressed: () {},
                    child: const Icon(Icons.notifications_none_rounded),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Theme.of(context).cardColor,
                    child: IconButton(
                      icon: const Icon(Icons.person_outline_rounded, size: 20),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ProfileScreen()),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 16, bottom: 210),
              child: FloatingActionButton.small(
                heroTag: 'location-btn',
                onPressed: () {},
                child: const Icon(Icons.my_location_rounded),
              ),
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.25,
            minChildSize: 0.2,
            maxChildSize: 0.72,
            builder: (context, controller) {
              return AppBottomSheet(
                child: ListView(
                  controller: controller,
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 22),
                  children: [
                    Center(
                      child: Container(
                        width: 42,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.outlineVariant,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text('Book with QRide', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        CategoryButton(
                          icon: Icons.local_taxi_rounded,
                          label: 'Ride',
                          onTap: () =>
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingScreen())),
                        ),
                        const SizedBox(width: 10),
                        CategoryButton(
                          icon: Icons.fastfood_rounded,
                          label: 'Food',
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FoodsScreen())),
                        ),
                        const SizedBox(width: 10),
                        CategoryButton(
                          icon: Icons.hardware_rounded,
                          label: 'Hardware',
                          onTap: () =>
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const HardwareScreen())),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    CategoryCard(
                      title: 'Book a Ride',
                      subtitle: 'Fast and safe travel around Alfonso XIII',
                      icon: Icons.local_taxi_rounded,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingScreen())),
                    ),
                    const SizedBox(height: 10),
                    CategoryCard(
                      title: 'Food',
                      subtitle: 'Order meals from nearby stores',
                      icon: Icons.fastfood_rounded,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FoodsScreen())),
                    ),
                    const SizedBox(height: 10),
                    CategoryCard(
                      title: 'Hardware',
                      subtitle: 'Find tools and supplies near you',
                      icon: Icons.hardware_rounded,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HardwareScreen())),
                    ),
                    const SizedBox(height: 18),
                    Text('Recent Bookings', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.history_rounded),
                        title: const Text('Municipal Hall -> Alfonso Market'),
                        subtitle: const Text('Ride • Completed'),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const BookingHistoryScreen()),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text('Nearby Businesses', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    const Card(
                      child: ListTile(
                        leading: CircleAvatar(child: Icon(Icons.store_rounded)),
                        title: Text('Alfonso Hardware Supply'),
                        subtitle: Text('0.9 km away'),
                      ),
                    ),
                    const Card(
                      child: ListTile(
                        leading: CircleAvatar(child: Icon(Icons.restaurant_rounded)),
                        title: Text('Palawan Eats'),
                        subtitle: Text('1.1 km away'),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
