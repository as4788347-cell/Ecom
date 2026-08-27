import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_home_screen.dart';
import 'supplier_inventory_screen.dart';
import 'supplier_orders_screen.dart';
import 'supplier_menu_screen.dart';

/// Supplier Catalog Upload Screen matching Screenshot 4.
/// Multi-step catalog creator with category selector, multi-angle image upload,
/// product details, and seller bottom navigation.
class SupplierCatalogUploadScreen extends StatefulWidget {
  const SupplierCatalogUploadScreen({super.key});

  @override
  State<SupplierCatalogUploadScreen> createState() =>
      _SupplierCatalogUploadScreenState();
}

class _SupplierCatalogUploadScreenState
    extends State<SupplierCatalogUploadScreen> {
  int _viewTab = 0; // 0: Upload Product, 1: All Products
  int _stepIndex = 0; // 0: Add Product, 1: Basic Details, 2: Additional Details
  String? _selectedCategory;
  final TextEditingController _productNameController = TextEditingController();
  final List<String> _uploadedImages = [];

  final List<String> _availableCategories = const [
    'Women Ethnic - Sarees & Kurtis',
    'Men Fashion - Shirts & T-Shirts',
    'Kids Wear & Toys',
    'Home, Kitchen & Living',
    'Beauty, Health & Personal Care',
    'Jewellery & Accessories',
    'Bags, Footwear & Luggage',
    'Electronics & Mobile Accessories',
  ];

  @override
  void dispose() {
    _productNameController.dispose();
    super.dispose();
  }

  void _openCategoryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Select Product Category',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2530),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close, color: Color(0xFF64748B)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.separated(
                itemCount: _availableCategories.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final cat = _availableCategories[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      cat,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1E2530),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: Color(0xFF00A499),
                    ),
                    onTap: () {
                      setState(() {
                        _selectedCategory = cat;
                      });
                      Navigator.pop(ctx);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _simulateUploadImage() {
    setState(() {
      _uploadedImages.add('image_${_uploadedImages.length + 1}');
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Product image added successfully!'),
        backgroundColor: Color(0xFF00A499),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _proceedToNextStep() {
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a category first'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (_productNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a product name'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Catalog "${_productNameController.text.trim()}" ready for QC submission!',
        ),
        backgroundColor: const Color(0xFF00A499),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _buildSellerBottomBar(),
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
          child: Column(
            children: [
              // Top Bar
              _buildTopBar(),

              const SizedBox(height: 8),

              // View Tabs: Upload Product | All Products
              _buildViewTabs(),

              const SizedBox(height: 14),

              // Wizard Steps: Add Product | Basic Details | Additional Details
              _buildWizardTabs(),

              const SizedBox(height: 20),

              // Form Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Field 1: Select Category*
                      const Text(
                        'Select Category*',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                        ),
                      ),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: _openCategoryPicker,
                        child: Container(
                          height: 48,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFF00A499),
                              width: 1.4,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  _selectedCategory ??
                                      'Click here to select category',
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: _selectedCategory != null
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: _selectedCategory != null
                                        ? const Color(0xFF1E2530)
                                        : const Color(0xFF64748B),
                                  ),
                                  overflow: TextOverflow.ellipsis,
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
                      ),

                      const SizedBox(height: 20),

                      // Field 2: Product Image *
                      const Text(
                        'Product Image *',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Upload the same product from different sides',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Upload Button Box
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          GestureDetector(
                            onTap: _simulateUploadImage,
                            child: Container(
                              width: 88,
                              height: 88,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.8),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFF00A499),
                                  width: 1.4,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.upload_rounded,
                                    color: Color(0xFF00A499),
                                    size: 32,
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Upload',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF00A499),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Display Uploaded thumbnails
                          ..._uploadedImages.map(
                            (img) => Container(
                              width: 88,
                              height: 88,
                              decoration: BoxDecoration(
                                color: const Color(0xFFD6F3EE),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFF00A499),
                                  width: 1.4,
                                ),
                              ),
                              child: Stack(
                                children: [
                                  const Center(
                                    child: Icon(
                                      Icons.image_outlined,
                                      color: Color(0xFF00A499),
                                      size: 36,
                                    ),
                                  ),
                                  Positioned(
                                    top: 4,
                                    right: 4,
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          _uploadedImages.remove(img);
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(2),
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.close,
                                          size: 14,
                                          color: Colors.redAccent,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      // Field 3: Product Name *
                      const Text(
                        'Product Name *',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFF00A499),
                            width: 1.2,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: TextField(
                          controller: _productNameController,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E2530),
                          ),
                          decoration: const InputDecoration(
                            hintText: 'e.g. Brown leather wallet',
                            hintStyle: TextStyle(
                              fontSize: 13.5,
                              color: Color(0xFF94A3B8),
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 26),

                      // Submit / Proceed CTA
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: _proceedToNextStep,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF182232),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Save & Continue to Basic Details',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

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
            'Catalog Upload',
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

  /// Top View Tabs: Upload Product | All Products
  Widget _buildViewTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _viewTab = 0),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                alignment: Alignment.center,
                child: Text(
                  'Upload Product',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _viewTab == 0
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => _viewTab = 1);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('All Products list loaded: 0 active products'),
                    backgroundColor: Color(0xFF00A499),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                alignment: Alignment.center,
                child: Text(
                  'All Products',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _viewTab == 1
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 3 Wizard Step Tabs: Add Product | Basic Details | Additional Details
  Widget _buildWizardTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          // Step 1: Add Product
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _stepIndex = 0),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: _stepIndex == 0
                      ? const Color(0xFFD6F3EE)
                      : Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _stepIndex == 0
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                    width: _stepIndex == 0 ? 1.6 : 1.2,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Add\nProduct',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.15,
                    fontWeight: FontWeight.w700,
                    color: _stepIndex == 0
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Step 2: Basic Details
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _stepIndex = 1),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: _stepIndex == 1
                      ? const Color(0xFFD6F3EE)
                      : Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _stepIndex == 1
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                    width: _stepIndex == 1 ? 1.6 : 1.2,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Basic\nDetails',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.15,
                    fontWeight: FontWeight.w700,
                    color: _stepIndex == 1
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Step 3: Additional Details
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _stepIndex = 2),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: _stepIndex == 2
                      ? const Color(0xFFD6F3EE)
                      : Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _stepIndex == 2
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                    width: _stepIndex == 2 ? 1.6 : 1.2,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Additional\nDetails',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.15,
                    fontWeight: FontWeight.w700,
                    color: _stepIndex == 2
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Seller Bottom Navigation Bar matching Screenshot 4
  Widget _buildSellerBottomBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF182232),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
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
          _buildBottomNavItem(
            icon: Icons.assignment_outlined,
            label: 'Inventory',
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SupplierInventoryScreen(),
                ),
              );
            },
          ),
          _buildBottomNavItem(
            icon: Icons.business_center_outlined,
            label: 'Orders',
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SupplierOrdersScreen(),
                ),
              );
            },
          ),
          _buildBottomNavItem(
            icon: Icons.table_rows_outlined,
            label: 'Menu',
            isSelected: false,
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
    bool isSelected = false,
    required VoidCallback onTap,
  }) {
    final color = isSelected ? const Color(0xFF00A499) : const Color(0xFF94A3B8);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
