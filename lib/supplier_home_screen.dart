import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_inventory_screen.dart';
import 'supplier_menu_screen.dart';
import 'supplier_orders_screen.dart';
import 'supplier_catalog_upload_screen.dart';

/// Supplier / Seller Home Screen matching the Meesho seller portal design.
/// Features 3-step getting started stepper, promotional banner with "Upload Catalog",
/// live training section, seller rewards card, and useful guide links.
class SupplierHomeScreen extends StatefulWidget {
  final String storeName;

  const SupplierHomeScreen({
    super.key,
    this.storeName = 'ATS Global Tech',
  });

  @override
  State<SupplierHomeScreen> createState() => _SupplierHomeScreenState();
}

class _SupplierHomeScreenState extends State<SupplierHomeScreen> {
  int _selectedStepIndex = 0; // Step 1: 'Upload Catalog' active

  void _showInfoDialog(String title, String content, IconData icon) {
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
          content,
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
              // Top Bar with back button and Title
              _buildTopBar(),

              // Scrollable Body Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),

                      // Welcome Store Heading
                      Text(
                        'Welcome ${widget.storeName}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E2530),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Let's get your business started in 3 steps",
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF4A5568),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 3 Getting Started Steps
                      _buildStepsRow(),

                      const SizedBox(height: 16),

                      // Promotional Shopping Banner
                      _buildPromotionalBanner(),

                      const SizedBox(height: 14),

                      // Primary "Upload Catalog" Button
                      _buildPrimaryButton(
                        title: 'Upload Catalog',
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

                      const SizedBox(height: 20),

                      // "Join free live training" Card
                      _buildLiveTrainingCard(),

                      const SizedBox(height: 20),

                      // "Increase Order with free rewards" Card
                      _buildRewardsCard(),

                      const SizedBox(height: 24),

                      // "Useful Links" Section
                      _buildUsefulLinksSection(),

                      const SizedBox(height: 24),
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
            'Home',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E2530),
            ),
          ),
        ],
      ),
    );
  }

  /// 3-Step Stepper Cards: 1 Upload Catalog | 2 Catalogs Go Live | 3 Get First Order
  Widget _buildStepsRow() {
    final steps = const [
      {'number': '1', 'title': 'Upload\nCatalog'},
      {'number': '2', 'title': 'Catalogs\nGo Live'},
      {'number': '3', 'title': 'Get First\nOrder'},
    ];

    return Row(
      children: List.generate(steps.length, (index) {
        final isSelected = _selectedStepIndex == index;
        final step = steps[index];

        final borderColor = isSelected
            ? const Color(0xFF00A499)
            : const Color(0xFF1E2530);

        final textColor = isSelected
            ? const Color(0xFF00A499)
            : const Color(0xFF1E2530);

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : 6,
              right: index == steps.length - 1 ? 0 : 6,
            ),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedStepIndex = index;
                });
              },
              child: Container(
                height: 86,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFEBF8F5)
                      : Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: borderColor,
                    width: isSelected ? 1.8 : 1.2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      step['number']!,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      step['title']!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        height: 1.15,
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  /// Promotional Shopping Banner matching the visual
  Widget _buildPromotionalBanner() {
    return Container(
      width: double.infinity,
      height: 130,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFFFA8231), Color(0xFFEB3B5A), Color(0xFFFED330)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Graphic Elements
          Positioned(
            left: 16,
            top: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFED330),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Christy goes shopping!',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  width: 170,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD32F2F),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Shopping for summer clothing and accessories at LowMarts.',
                    style: TextStyle(
                      fontSize: 10.5,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      height: 1.25,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Woman shopping graphic icon / image representation
          Positioned(
            right: 14,
            bottom: 8,
            top: 8,
            child: Center(
              child: Container(
                width: 96,
                height: 96,
                decoration: const BoxDecoration(
                  color: Colors.white24,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shopping_bag_rounded,
                  size: 54,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Solid Dark Navy Button
  Widget _buildPrimaryButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF182232),
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }

  /// "Join free live training" Card
  Widget _buildLiveTrainingCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0x2600A499),
          width: 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Play icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF1E2530),
                width: 2.2,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.play_arrow_rounded,
                size: 26,
                color: Color(0xFF1E2530),
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Training text and Link
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Join free live training',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E2530),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Get free live training on catalog upload with our experts',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    _showInfoDialog(
                      'Live Training Session',
                      'Live interactive webinar scheduled for today at 4:00 PM. A link has been sent to your registered email.',
                      Icons.video_camera_front_outlined,
                    );
                  },
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Book Training Now',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF00A499),
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 13,
                        color: Color(0xFF00A499),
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

  /// "Increase Order with free rewards" Card
  Widget _buildRewardsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0x2600A499),
          width: 1.0,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gift Box Outline Icon
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF1E2530),
                width: 1.6,
              ),
            ),
            child: const Icon(
              Icons.card_giftcard_rounded,
              size: 32,
              color: Color(0xFF1E2530),
            ),
          ),
          const SizedBox(width: 14),

          // Rewards Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Increase Order with free rewards',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E2530),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '1. Free 1200 Ad Credits\n2. Free Returns\n3. Free Catalog Manager',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4A5568),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    _showInfoDialog(
                      'Seller Rewards Program',
                      'Congratulations! You have been granted ₹1200 Ad credits and free returns for your first 30 days of selling.',
                      Icons.redeem_rounded,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF00A499),
                    side: const BorderSide(color: Color(0xFF00A499), width: 1.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  child: const Text(
                    'See Rewards',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// "Useful Links" Section: Prepare Catalog, Pricing & Comission, Delivery & Return
  Widget _buildUsefulLinksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Useful Links',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1E2530),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Learn to operate and grow your business on our app',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 14),

        // Link 1: Prepare Catalog
        _buildUsefulLinkItem(
          icon: Icons.slow_motion_video_rounded,
          title: 'Prepare Catalog',
          onTap: () {
            _showInfoDialog(
              'Prepare Catalog',
              'Learn photo guidelines, descriptions, and SKU naming rules for maximum buyer conversions.',
              Icons.slow_motion_video_rounded,
            );
          },
        ),
        const SizedBox(height: 10),

        // Link 2: Pricing & Comission
        _buildUsefulLinkItem(
          icon: Icons.percent_rounded,
          title: 'Pricing & Comission',
          onTap: () {
            _showInfoDialog(
              '0% Commission Marketplace',
              'Enjoy 0% commission on all product categories! You keep 100% of your earnings.',
              Icons.percent_rounded,
            );
          },
        ),
        const SizedBox(height: 10),

        // Link 3: Delivery & Return
        _buildUsefulLinkItem(
          icon: Icons.local_shipping_outlined,
          title: 'Delivery & Return',
          onTap: () {
            _showInfoDialog(
              'Delivery & Returns Policy',
              'Lowest shipping rates across India with free return protection against damaged goods.',
              Icons.local_shipping_outlined,
            );
          },
        ),
      ],
    );
  }

  Widget _buildUsefulLinkItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF1E2530),
            width: 1.2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 3,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF1E2530), size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2530),
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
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
          // Home (Active)
          _buildBottomNavItem(
            icon: Icons.home_outlined,
            label: 'Home',
            isSelected: true,
            onTap: () {},
          ),

          // Inventory
          _buildBottomNavItem(
            icon: Icons.assignment_turned_in_outlined,
            label: 'Inventory',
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
            icon: Icons.business_center_outlined,
            label: 'Orders',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SupplierOrdersScreen(),
                ),
              );
            },
          ),

          // Menu
          _buildBottomNavItem(
            icon: Icons.format_align_justify_rounded,
            label: 'Menu',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SupplierMenuScreen(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isSelected = false,
  }) {
    final activeColor = isSelected ? const Color(0xFF7CCCD1) : Colors.white70;

    return GestureDetector(
      onTap: onTap,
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
