import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_settings_screen.dart';
import 'supplier_payments_screen.dart';
import 'supplier_orders_screen.dart';
import 'supplier_home_screen.dart';
import 'supplier_inventory_screen.dart';
import 'supplier_support_screen.dart';
import 'supplier_notice_board_screen.dart';
import 'supplier_catalog_upload_screen.dart';

/// Supplier Menu / Dashboard Screen matching the seller panel design.
/// Displays store details (ATS Global Tech, ratings, followers),
/// featured "My Shop" shortcut, 8 operational menu options, and seller bottom navigation.
class SupplierMenuScreen extends StatefulWidget {
  final String storeName;
  final double rating;
  final int ratingsCount;
  final int followersCount;

  const SupplierMenuScreen({
    super.key,
    this.storeName = 'ATS Global Tech',
    this.rating = 3.7,
    this.ratingsCount = 0,
    this.followersCount = 0,
  });

  @override
  State<SupplierMenuScreen> createState() => _SupplierMenuScreenState();
}

class _SupplierMenuScreenState extends State<SupplierMenuScreen> {
  int _selectedBottomNavIndex = 3; // 'Menu' is selected by default

  void _showInfoDialog(String title, String description, IconData icon) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(icon, color: const Color(0xFF00A499), size: 24),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
          ],
        ),
        content: Text(
          description,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF64748B),
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Close',
              style: TextStyle(
                color: Color(0xFF00A499),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFC7EBE3),
              Color(0xFFDCF2EC),
              Color(0xFFEEF8F5),
              Color(0xFFF7FCFA),
            ],
            stops: [0.0, 0.3, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Top Bar with back arrow and Title
              _buildTopBar(),

              const SizedBox(height: 12),

              // Store Profile Overview Card
              _buildStoreProfileCard(),

              const SizedBox(height: 16),

              // Scrollable Menu List
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      // Featured "My Shop" Card
                      _buildMyShopCard(),

                      const SizedBox(height: 12),

                      // 1. Orders
                      _buildMenuItem(
                        icon: Icons.business_center_outlined,
                        title: 'Orders',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SupplierOrdersScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),

                      // 2. Inventory
                      _buildMenuItem(
                        icon: Icons.assignment_turned_in_outlined,
                        title: 'Inventory',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SupplierInventoryScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),

                      // 3. Catalog Upload
                      _buildMenuItem(
                        icon: Icons.format_list_bulleted_rounded,
                        title: 'Catalog Upload',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SupplierCatalogUploadScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),

                      // 4. Payments
                      _buildMenuItem(
                        icon: Icons.credit_card_outlined,
                        title: 'Payments',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SupplierPaymentsScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),

                      // 5. Advertisement
                      _buildMenuItem(
                        icon: Icons.campaign_outlined,
                        title: 'Advertisement',
                        onTap: () {
                          _showInfoDialog(
                            'Supplier Ads',
                            'Boost your product discovery with Meesho Seller Ads. Create your first campaign once products are cataloged.',
                            Icons.campaign_outlined,
                          );
                        },
                      ),
                      const SizedBox(height: 10),

                      // 6. Support
                      _buildMenuItem(
                        icon: Icons.headset_mic_outlined,
                        title: 'Support',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SupplierSupportScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),

                      // 7. Notice Board
                      _buildMenuItem(
                        icon: Icons.notifications_none_outlined,
                        title: 'Notice Board',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SupplierNoticeBoardScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),

                      // 8. Settings
                      _buildMenuItem(
                        icon: Icons.settings_outlined,
                        title: 'Settings',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SupplierSettingsScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Dark Seller Bottom Navigation Bar
              _buildBottomNavigationBar(),
            ],
          ),
        ),
      ),
    );
  }

  /// Top App Bar
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20,
              color: Color(0xFF1E2530),
            ),
          ),
          const SizedBox(width: 4),
          const Text(
            'Menu',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E2530),
            ),
          ),
        ],
      ),
    );
  }

  /// Store Profile Card (ATS Global Tech, 3.7*, 0 Ratings, 0 Followers)
  Widget _buildStoreProfileCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0x2600A499),
            width: 1.0,
          ),
        ),
        child: Row(
          children: [
            // Store / ID Badge Icon
            Container(
              width: 52,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color(0xFF1E2530),
                  width: 1.4,
                ),
              ),
              child: const Icon(
                Icons.badge_outlined,
                size: 28,
                color: Color(0xFF1E2530),
              ),
            ),
            const SizedBox(width: 14),

            // Store Info Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.storeName,
                    style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E2530),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.rating}*    ${widget.ratingsCount} Ratings    ${widget.followersCount} Followers',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF4A5568),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Featured "My Shop" Card with Teal Border
  Widget _buildMyShopCard() {
    return GestureDetector(
      onTap: () {
        _showInfoDialog(
          widget.storeName,
          'Your shop catalog is ready. Products listed under "${widget.storeName}" will appear here for customers on the reseller app.',
          Icons.storefront_outlined,
        );
      },
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFFEBF8F5),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF00A499),
            width: 1.6,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1400A499),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            const Icon(
              Icons.storefront_outlined,
              color: Color(0xFF00A499),
              size: 24,
            ),
            const SizedBox(width: 14),
            const Text(
              'My Shop',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: Color(0xFF00A499),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Standard Operational Menu Item Card with chevron
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF1E2530),
            width: 1.2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 3,
              offset: Offset(0, 1),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: const Color(0xFF1E2530),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2530),
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: Color(0xFF1E2530),
            ),
          ],
        ),
      ),
    );
  }

  /// Dark Seller Bottom Navigation Bar (Home, Inventory, Orders, Menu)
  Widget _buildBottomNavigationBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF182232),
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Home
          _buildBottomNavItem(
            index: 0,
            icon: Icons.home_outlined,
            label: 'Home',
            isSelected: _selectedBottomNavIndex == 0,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SupplierHomeScreen(),
                ),
              );
            },
          ),

          // Inventory
          _buildBottomNavItem(
            index: 1,
            icon: Icons.assignment_turned_in_outlined,
            label: 'Inventory',
            isSelected: _selectedBottomNavIndex == 1,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SupplierInventoryScreen(),
                ),
              );
            },
          ),

          // Orders
          _buildBottomNavItem(
            index: 2,
            icon: Icons.business_center_outlined,
            label: 'Orders',
            isSelected: _selectedBottomNavIndex == 2,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SupplierOrdersScreen(),
                ),
              );
            },
          ),

          // Menu (Selected)
          _buildBottomNavItem(
            index: 3,
            icon: Icons.format_align_justify_rounded,
            label: 'Menu',
            isSelected: _selectedBottomNavIndex == 3,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem({
    required int index,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isSelected = false,
  }) {
    final activeColor = isSelected ? const Color(0xFF7CCCD1) : Colors.white70;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedBottomNavIndex = index;
        });
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 22,
            color: activeColor,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: activeColor,
            ),
          ),
        ],
      ),
    );
  }
}
