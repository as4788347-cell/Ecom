import 'package:flutter/material.dart';

// App Navigation Screens
import 'complet_account_detail.dart';
import 'pickup_address_screen.dart';
import 'Bank_Detailscreen.dart';
import 'supplier_home_screen.dart';

/// Supplier Details Screen (Step 4 of Complete Account Details).
/// Prompts the user for Store Name and Full Name, with Seller T&C agreement.
class SupplierDetailsScreen extends StatefulWidget {
  const SupplierDetailsScreen({super.key});

  @override
  State<SupplierDetailsScreen> createState() => _SupplierDetailsScreenState();
}

class _SupplierDetailsScreenState extends State<SupplierDetailsScreen> {
  int _selectedTabIndex = 3; // 3 represents 'Supplier Details'
  bool _agreedToTerms = false;

  final TextEditingController _storeNameController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();

  // 4 Top Stepper Steps Data - all completed / active in this final step
  final List<Map<String, dynamic>> _steps = const [
    {'title': 'GST\nDetails', 'icon': Icons.payments_outlined},
    {'title': 'Pickup\nAddress', 'icon': Icons.my_location_rounded},
    {'title': 'Bank\nDetails', 'icon': Icons.account_balance_outlined},
    {'title': 'Supplier\nDetails', 'icon': Icons.storefront_outlined},
  ];

  @override
  void dispose() {
    _storeNameController.dispose();
    _fullNameController.dispose();
    super.dispose();
  }

  /// Displays Seller Terms & Conditions Modal Dialog
  void _showTermsDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Seller Terms & Conditions',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2530),
          ),
        ),
        content: const SingleChildScrollView(
          child: Text(
            'By registering as a supplier, you agree to:\n\n'
            '1. Dispatch all confirmed orders within 48 hours.\n'
            '2. Maintain high product quality and genuine merchandise.\n'
            '3. Follow marketplace return and refund policies.\n'
            '4. Keep bank and tax compliance up to date.',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
              height: 1.4,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Understood',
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

  /// Handles "Submit" final onboarding action
  void _onSubmit() {
    final storeName = _storeNameController.text.trim();
    final fullName = _fullNameController.text.trim();

    if (storeName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your Store Name'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (fullName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your Full Name'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree to comply with seller T&C'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    // Success Dialog & Navigation to Account/Dashboard
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(
                color: Color(0xFFD6F3EE),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF00A499),
                size: 38,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Supplier Onboarding Complete!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Store "$storeName" registered successfully under $fullName. You can now list and sell products.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                color: Color(0xFF64748B),
                height: 1.35,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SupplierHomeScreen(
                        storeName: storeName,
                      ),
                    ),
                    (route) => route.isFirst,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF182232),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Go to Seller Dashboard'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Handles Top Tab Switching & Navigation
  void _onTabSelected(int index) {
    if (index == 0) {
      // Navigate to GST details
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const CompleteAccountDetailsScreen(),
        ),
      );
    } else if (index == 1) {
      // Navigate to Pickup Address
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const PickupAddressScreen(),
        ),
      );
    } else if (index == 2) {
      // Navigate to Bank Details
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const BankDetailsScreen(),
        ),
      );
    } else {
      setState(() {
        _selectedTabIndex = index;
      });
    }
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
          child: Column(
            children: [
              // Top Bar with back chevron and title
              _buildTopBar(),

              const SizedBox(height: 16),

              // 4 Step Stepper Cards
              _buildStepTabs(),

              const SizedBox(height: 24),

              // Form Section
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Subheading
                      const Text(
                        '“Store Name” is visible on the reseller app with your listed products.',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Store Name Field
                      _buildTextField(
                        controller: _storeNameController,
                        hintText: 'Store Name',
                      ),
                      const SizedBox(height: 6),

                      // Hint / Helper text below Store Name
                      const Padding(
                        padding: EdgeInsets.only(left: 4.0),
                        child: Text(
                          'Eg. Business Name, Trade Name, etc.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Your Full Name Field
                      _buildTextField(
                        controller: _fullNameController,
                        hintText: 'Your Full Name',
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),

              // Terms & Conditions Checkbox Row
              _buildTermsCheckbox(),

              const SizedBox(height: 8),

              // Bottom "Submit" Button
              _buildBottomButton(),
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
            'Complete Account Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E2530),
            ),
          ),
        ],
      ),
    );
  }

  /// Horizontal Stepper Cards - All 4 steps active/completed
  Widget _buildStepTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(_steps.length, (index) {
          final isSelected = _selectedTabIndex == index;
          final step = _steps[index];

          // All steps are completed / active in this final step
          const tabColor = Color(0xFF00A499);

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () => _onTabSelected(index),
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFD6F3EE)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: tabColor,
                      width: isSelected ? 1.8 : 1.2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        step['icon'] as IconData,
                        size: 24,
                        color: tabColor,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step['title'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          height: 1.1,
                          color: tabColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  /// Reusable Input Field Widget
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0x991E2530),
          width: 1.2,
        ),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF1E2530),
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            fontSize: 13.5,
            color: Color(0xFF94A3B8),
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  /// Terms & Conditions Checkbox Row
  Widget _buildTermsCheckbox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: () {
          setState(() {
            _agreedToTerms = !_agreedToTerms;
          });
        },
        borderRadius: BorderRadius.circular(6),
        child: Row(
          children: [
            SizedBox(
              width: 22,
              height: 22,
              child: Checkbox(
                value: _agreedToTerms,
                onChanged: (val) {
                  setState(() {
                    _agreedToTerms = val ?? false;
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
            const SizedBox(width: 10),
            Expanded(
              child: Row(
                children: [
                  const Text(
                    'I agree to Comply with seller ',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF4A5568),
                    ),
                  ),
                  GestureDetector(
                    onTap: _showTermsDialog,
                    child: const Text(
                      'T&C',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00A499),
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFF00A499),
                      ),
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

  /// Bottom Submit Action Button
  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: _onSubmit,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF182232),
            foregroundColor: Colors.white,
            elevation: 3,
            shadowColor: const Color(0x4D000000),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Submit',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }
}
