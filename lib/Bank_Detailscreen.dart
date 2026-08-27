// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// App Navigation Screens
import 'complet_account_detail.dart';
import 'pickup_address_screen.dart';
import 'bank_cheque_verification_screen.dart';
import 'supplier_details_screen.dart';

/// Bank Details Screen for Complete Account Details onboarding step.
class BankDetailsScreen extends StatefulWidget {
  const BankDetailsScreen({super.key});

  @override
  State<BankDetailsScreen> createState() => _BankDetailsScreenState();
}

class _BankDetailsScreenState extends State<BankDetailsScreen> {
  int _selectedTabIndex = 2; // 2 represents 'Bank Details'

  // Form Controllers
  final TextEditingController _accountNumberController =
      TextEditingController();
  final TextEditingController _confirmAccountController =
      TextEditingController();
  final TextEditingController _ifscController = TextEditingController();

  // 4 Top Stepper Steps Data
  final List<Map<String, dynamic>> _steps = const [
    {
      'title': 'GST\nDetails',
      'icon': Icons.payments_outlined,
    },
    {
      'title': 'Pickup\nAddress',
      'icon': Icons.my_location_rounded,
    },
    {
      'title': 'Bank\nDetails',
      'icon': Icons.account_balance_outlined,
    },
    {
      'title': 'Supplier\nDetails',
      'icon': Icons.storefront_outlined,
    },
  ];

  @override
  void dispose() {
    _accountNumberController.dispose();
    _confirmAccountController.dispose();
    _ifscController.dispose();
    super.dispose();
  }

  /// Handles "Find IFSC Code" action
  void _onFindIfscCode() {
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
              'Find Your Bank IFSC Code',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'You can find your 11-digit IFSC code printed on your bank cheque leaf or passbook front page.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF64748B),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF182232),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Got it'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Handles Bank Verification & Next Navigation
  void _onVerify() {
    final accountNo = _accountNumberController.text.trim();
    final confirmAccountNo = _confirmAccountController.text.trim();
    final ifsc = _ifscController.text.trim();

    if (accountNo.isEmpty || confirmAccountNo.isEmpty || ifsc.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all bank details'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (accountNo != confirmAccountNo) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Account numbers do not match'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (ifsc.length != 11) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid 11-character IFSC code'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Bank account verified! Please upload cheque/passbook.'),
        backgroundColor: Color(0xFF00A499),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // Navigate to Bank Cheque / Passbook Verification Screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BankChequeVerificationScreen(
          accountNumber: accountNo,
          ifscCode: ifsc,
        ),
      ),
    );
  }

  /// Handles Top Tab Switching & Navigation
  void _onTabSelected(int index) {
    if (index == 0) {
      // Navigate back to GST Details
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const CompleteAccountDetailsScreen(),
        ),
      );
    } else if (index == 1) {
      // Navigate back to Pickup Address
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const PickupAddressScreen(),
        ),
      );
    } else if (index == 3) {
      // Navigate to Supplier Details
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SupplierDetailsScreen(),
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

              // Form Body Section
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Information Heading
                      const Text(
                        'Bank account should be in the name of registered business name or trade name as per GSTIN.',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Account Number Field
                      _buildTextField(
                        controller: _accountNumberController,
                        hintText: 'Account Number',
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(18),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Confirm Account Number Field
                      _buildTextField(
                        controller: _confirmAccountController,
                        hintText: 'Confirm Account Number',
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(18),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // IFSC Code Field
                      _buildTextField(
                        controller: _ifscController,
                        hintText: 'IFSC Code',
                        textCapitalization: TextCapitalization.characters,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[A-Za-z0-9]'),
                          ),
                          LengthLimitingTextInputFormatter(11),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // "Don't remember IFSC Code? Find IFSC Code" Link
                      Row(
                        children: [
                          const Text(
                            "Don't remember IFSC Code? ",
                            style: TextStyle(
                              fontSize: 13.5,
                              color: Color(0xFF4A5568),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          GestureDetector(
                            onTap: _onFindIfscCode,
                            child: const Text(
                              'Find IFSC Code',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: Color(0xFF00A499),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Bottom "Verify" Button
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

  /// Horizontal Stepper Cards
  Widget _buildStepTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(_steps.length, (index) {
          final isSelected = _selectedTabIndex == index;
          final isCompleted = index <= _selectedTabIndex;
          final step = _steps[index];

          final tabColor = isCompleted
              ? const Color(0xFF00A499)
              : const Color(0xFF1E2530);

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
                        style: TextStyle(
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
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
    List<TextInputFormatter>? inputFormatters,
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
        keyboardType: keyboardType,
        textCapitalization: textCapitalization,
        inputFormatters: inputFormatters,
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

  /// Bottom Verify Action Button
  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: _onVerify,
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
            'Verify',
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
