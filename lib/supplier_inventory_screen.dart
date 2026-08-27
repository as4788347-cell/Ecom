import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_home_screen.dart';
import 'supplier_menu_screen.dart';
import 'supplier_orders_screen.dart';

/// Supplier Inventory Screen matching the seller panel inventory design.
/// Displays order process video tutorial banner, "Upload New Catalog Here" shortcut,
/// 3 status tabs (Active, Activation Pending, Blocked), stock filter pills,
/// Sort & Filter action buttons, and selectable inventory table.
class SupplierInventoryScreen extends StatefulWidget {
  const SupplierInventoryScreen({super.key});

  @override
  State<SupplierInventoryScreen> createState() =>
      _SupplierInventoryScreenState();
}

class _SupplierInventoryScreenState extends State<SupplierInventoryScreen> {
  int _selectedStatusTab = 0; // 0: Active, 1: Pending, 2: Blocked
  int _selectedStockFilter = 0; // 0: All Stock, 1: Out of Stock, 2: Low Stock

  // Sample inventory items matching the screenshot
  final List<Map<String, dynamic>> _inventoryItems = List.generate(
    5,
    (index) => {
      'id': 'SKU-00${index + 1}',
      'qty': 1,
      'name': 'Dollie Bullock',
      'price': '₹ 73.31',
      'tag': 'Credit Card',
      'isSelected': false,
    },
  );

  void _showSortDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sort Inventory By',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              title: const Text('Stock: High to Low'),
              onTap: () => Navigator.pop(ctx),
            ),
            ListTile(
              title: const Text('Stock: Low to High'),
              onTap: () => Navigator.pop(ctx),
            ),
            ListTile(
              title: const Text('Price: Low to High'),
              onTap: () => Navigator.pop(ctx),
            ),
            ListTile(
              title: const Text('Recently Added'),
              onTap: () => Navigator.pop(ctx),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter Inventory',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              value: true,
              activeColor: const Color(0xFF00A499),
              title: const Text('In Stock Only'),
              onChanged: (v) => Navigator.pop(ctx),
            ),
            CheckboxListTile(
              value: false,
              activeColor: const Color(0xFF00A499),
              title: const Text('Out of Stock'),
              onChanged: (v) => Navigator.pop(ctx),
            ),
            CheckboxListTile(
              value: false,
              activeColor: const Color(0xFF00A499),
              title: const Text('Ready for Dispatch'),
              onChanged: (v) => Navigator.pop(ctx),
            ),
          ],
        ),
      ),
    );
  }

  void _showUploadCatalogModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upload Catalog to Inventory',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add new SKUs or products to your inventory stock:',
              style: TextStyle(fontSize: 14, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.add_photo_alternate_outlined,
                  color: Color(0xFF00A499)),
              title: const Text('Single Catalog Upload'),
              onTap: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Single catalog creator launched!'),
                    backgroundColor: Color(0xFF00A499),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.upload_file_outlined, color: Color(0xFF00A499)),
              title: const Text('Bulk Upload (Excel File)'),
              onTap: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Excel catalog template downloader opened'),
                    backgroundColor: Color(0xFF00A499),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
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

              const SizedBox(height: 10),

              // "Learn how to process your order" Banner
              _buildTutorialBanner(),

              const SizedBox(height: 14),

              // "Upload New Catalog Here" Row
              _buildUploadCatalogRow(),

              const SizedBox(height: 14),

              // Status Tabs: Active (0) | Activation Pending (0) | Blocked (0)
              _buildStatusTabsRow(),

              const SizedBox(height: 12),

              // Stock Filter Pills: All Stock | Out of Stock | Low Stock
              _buildStockFilterPills(),

              const SizedBox(height: 12),

              // SORT & FILTER Buttons Row
              _buildSortFilterButtons(),

              const SizedBox(height: 12),

              // Selectable Inventory Rows List
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  physics: const BouncingScrollPhysics(),
                  itemCount: _inventoryItems.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final item = _inventoryItems[index];
                    return _buildInventoryRowCard(item);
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
            'Inventory',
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

  /// "Learn how to process your order" Banner
  Widget _buildTutorialBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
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
    );
  }

  /// "Upload New Catalog Here" Row
  Widget _buildUploadCatalogRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Upload New Catalog Here',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E2530),
            ),
          ),
          OutlinedButton(
            onPressed: _showUploadCatalogModal,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF00A499),
              side: const BorderSide(color: Color(0xFF00A499), width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            ),
            child: const Text(
              'Upload',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Status Tabs: Active (0) | Activation Pending (0) | Blocked (0)
  Widget _buildStatusTabsRow() {
    final statusTabs = ['Active (0)', 'Activation\nPending (0)', 'Blocked (0)'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(statusTabs.length, (index) {
          final isSelected = _selectedStatusTab == index;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedStatusTab = index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: isSelected
                          ? const Color(0xFF00A499)
                          : Colors.transparent,
                      width: 2.0,
                    ),
                  ),
                ),
                child: Text(
                  statusTabs[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    color: isSelected
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                    height: 1.15,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  /// Stock Filter Pills: All Stock | Out of Stock | Low Stock
  Widget _buildStockFilterPills() {
    final filters = ['All Stock', 'Out of\nStock', 'Low Stock'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(filters.length, (index) {
          final isSelected = _selectedStockFilter == index;

          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: index == 0 ? 0 : 6,
                right: index == filters.length - 1 ? 0 : 6,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStockFilter = index;
                  });
                },
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFD6F3EE)
                        : Colors.white.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xFF00A499),
                      width: isSelected ? 1.8 : 1.2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      filters[index],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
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

  /// SORT & FILTER Buttons Row
  Widget _buildSortFilterButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // SORT Button
          Expanded(
            child: SizedBox(
              height: 44,
              child: ElevatedButton.icon(
                onPressed: _showSortDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF182232),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(Icons.swap_vert_rounded, size: 20),
                label: const Text(
                  'SORT',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // FILTER Button
          Expanded(
            child: SizedBox(
              height: 44,
              child: ElevatedButton.icon(
                onPressed: _showFilterDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF182232),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(Icons.filter_alt_outlined, size: 20),
                label: const Text(
                  'FILTER',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Inventory Row Card matching the screenshot
  Widget _buildInventoryRowCard(Map<String, dynamic> item) {
    final bool isSelected = item['isSelected'] as bool;

    return Container(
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
                  item['isSelected'] = val ?? false;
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

          // Qty
          SizedBox(
            width: 18,
            child: Text(
              '${item['qty']}',
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E2530),
              ),
            ),
          ),
          const SizedBox(width: 6),

          // Customer/Item Name
          Expanded(
            flex: 3,
            child: Text(
              item['name'] as String,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E2530),
              ),
            ),
          ),

          // Price
          Expanded(
            flex: 2,
            child: Text(
              item['price'] as String,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E2530),
              ),
            ),
          ),

          // Tag/Payment
          Text(
            item['tag'] as String,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E2530),
            ),
          ),
        ],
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

          // Inventory (Active)
          _buildBottomNavItem(
            icon: Icons.assignment_turned_in_outlined,
            label: 'Inventory',
            isSelected: true,
            onTap: () {},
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
