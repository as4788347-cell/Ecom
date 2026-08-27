import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_menu_screen.dart';
import 'supplier_home_screen.dart';
import 'supplier_inventory_screen.dart';

/// Supplier Orders Screen matching the seller panel orders management design.
/// Displays order processing tutorial, status filter tabs (On Hold, Pending, Ready to Ship),
/// search by SKU ID, and selectable orders list.
class SupplierOrdersScreen extends StatefulWidget {
  const SupplierOrdersScreen({super.key});

  @override
  State<SupplierOrdersScreen> createState() => _SupplierOrdersScreenState();
}

class _SupplierOrdersScreenState extends State<SupplierOrdersScreen> {
  int _selectedStatusTabIndex = 2; // 'Ready to Ship' is active by default
  String _selectedSearchFilter = 'SKU ID';
  final TextEditingController _searchController = TextEditingController();

  // 8 Order Items matching the screenshot
  final List<Map<String, dynamic>> _orders = List.generate(
    8,
    (index) => {
      'id': 'ATS-ORD-882${index + 10}',
      'qty': 1,
      'customer': 'Dollie Bullock',
      'amount': '₹ 73.31',
      'payment': 'Credit Card',
      'isSelected': false,
      'sku': 'TSHIRT-BLK-M',
      'date': '27 Aug 2026',
    },
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showTutorialDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.play_circle_fill_rounded,
                color: Color(0xFF00A499), size: 28),
            SizedBox(width: 10),
            Text(
              'Order Processing Guide',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Follow these 3 simple steps to process orders:',
              style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF1E2530)),
            ),
            SizedBox(height: 12),
            Text('1. Select orders and click "Generate Shipping Label".'),
            SizedBox(height: 6),
            Text('2. Pack the item and paste the generated Meesho barcode label.'),
            SizedBox(height: 6),
            Text('3. Hand over the package to the designated courier partner.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Got it',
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

  void _showOrderDetailsModal(Map<String, dynamic> order) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(22.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order['id'] as String,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2530),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD6F3EE),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Ready to Ship',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF00A499),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text('Customer: ${order['customer']}'),
            const SizedBox(height: 4),
            Text('SKU ID: ${order['sku']}'),
            const SizedBox(height: 4),
            Text('Quantity: ${order['qty']} item(s)'),
            const SizedBox(height: 4),
            Text('Amount: ${order['amount']} (${order['payment']})'),
            const SizedBox(height: 4),
            Text('Order Date: ${order['date']}'),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Shipping label for ${order['id']} downloaded!'),
                      backgroundColor: const Color(0xFF00A499),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF182232),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Download Shipping Label'),
              ),
            ),
          ],
        ),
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

              const SizedBox(height: 12),

              // "Learn how to process your order" Banner
              _buildTutorialBanner(),

              const SizedBox(height: 16),

              // 3 Status Tabs: (0) On Hold, (0) Pending, Ready to Ship
              _buildStatusTabs(),

              const SizedBox(height: 14),

              // Search & Filter Row: SKU ID dropdown | Search field
              _buildSearchFilterBar(),

              const SizedBox(height: 12),

              // Scrollable Orders List
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  physics: const BouncingScrollPhysics(),
                  itemCount: _orders.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final order = _orders[index];
                    return _buildOrderCard(order, index);
                  },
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
            'Orders',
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

  /// "Learn how to process your order" video banner
  Widget _buildTutorialBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GestureDetector(
        onTap: _showTutorialDialog,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0x2600A499),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              // Play icon with dashed circle look
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF1E2530),
                    width: 2.0,
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.play_arrow_rounded,
                    size: 22,
                    color: Color(0xFF1E2530),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Text(
                  'Learn how to process your order',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E2530),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 3 Status Tabs: (0) On Hold, (0) Pending, Ready to Ship
  Widget _buildStatusTabs() {
    final tabs = const [
      '(0)\nOn Hold',
      '(0)\nPending',
      'Ready to\nShip',
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _selectedStatusTabIndex == index;

          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: index == 0 ? 0 : 6,
                right: index == tabs.length - 1 ? 0 : 6,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStatusTabIndex = index;
                  });
                },
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFD6F3EE)
                        : Colors.white.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFF00A499),
                      width: isSelected ? 1.8 : 1.2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      tabs[index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        height: 1.15,
                        color: Color(0xFF00A499),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  /// Search & Filter Bar: SKU ID dropdown | Search text field
  Widget _buildSearchFilterBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF1E2530),
            width: 1.3,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 3,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            // Dropdown button for filter type
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedSearchFilter,
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Color(0xFF1E2530),
                    size: 20,
                  ),
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E2530),
                  ),
                  items: ['SKU ID', 'Order ID', 'Customer'].map((filter) {
                    return DropdownMenuItem<String>(
                      value: filter,
                      child: Text(filter),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _selectedSearchFilter = val;
                      });
                    }
                  },
                ),
              ),
            ),

            // Vertical divider line
            Container(
              width: 1.2,
              height: 28,
              color: const Color(0xFF1E2530),
            ),

            // Search TextField with search icon
            Expanded(
              child: TextField(
                controller: _searchController,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF1E2530),
                  fontWeight: FontWeight.w500,
                ),
                decoration: const InputDecoration(
                  hintText: 'Search...',
                  hintStyle: TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF94A3B8),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  suffixIcon: Icon(
                    Icons.search_rounded,
                    color: Color(0xFF1E2530),
                    size: 22,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Order row card matching the screenshot
  Widget _buildOrderCard(Map<String, dynamic> order, int index) {
    final bool isSelected = order['isSelected'] as bool;

    return GestureDetector(
      onTap: () => _showOrderDetailsModal(order),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color(0xFF1E2530),
            width: 1.2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          children: [
            // Checkbox
            SizedBox(
              width: 22,
              height: 22,
              child: Checkbox(
                value: isSelected,
                onChanged: (val) {
                  setState(() {
                    order['isSelected'] = val ?? false;
                  });
                },
                activeColor: const Color(0xFF00A499),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: const BorderSide(
                  color: Color(0x991E2530),
                  width: 1.2,
                ),
              ),
            ),
            const SizedBox(width: 8),

            // Quantity
            SizedBox(
              width: 18,
              child: Text(
                '${order['qty']}',
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E2530),
                ),
              ),
            ),
            const SizedBox(width: 6),

            // Customer Name
            Expanded(
              flex: 3,
              child: Text(
                order['customer'] as String,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E2530),
                ),
              ),
            ),

            // Amount
            Expanded(
              flex: 2,
              child: Text(
                order['amount'] as String,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E2530),
                ),
              ),
            ),

            // Payment Mode
            Text(
              order['payment'] as String,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E2530),
              ),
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
            icon: Icons.home_outlined,
            label: 'Home',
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

          // Orders (Active Selected)
          _buildBottomNavItem(
            icon: Icons.business_center_outlined,
            label: 'Orders',
            isSelected: true,
            onTap: () {},
          ),

          // Menu
          _buildBottomNavItem(
            icon: Icons.format_align_justify_rounded,
            label: 'Menu',
            onTap: () {
              Navigator.pushReplacement(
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
