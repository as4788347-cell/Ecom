import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// App Navigation Screens
import 'account_.dart';
import 'pickup_address_screen.dart';
import 'Bank_Detailscreen.dart';
import 'supplier_details_screen.dart';

/// Complete Account Details Screen with GST verification and step navigation.
class CompleteAccountDetailsScreen extends StatefulWidget {
  const CompleteAccountDetailsScreen({super.key});

  @override
  State<CompleteAccountDetailsScreen> createState() =>
      _CompleteAccountDetailsScreenState();
}

class _CompleteAccountDetailsScreenState
    extends State<CompleteAccountDetailsScreen> {
  int _selectedTabIndex = 0;
  bool _isVerified = true;

  final TextEditingController _gstinController =
      TextEditingController(text: '27AAJCA4788P1ZR');

  // Business verification details
  final Map<String, String> _businessDetails = {
    'GSTIN': '27AAJCA4788P1ZR',
    'Business Name': 'ATS CARGO PRIVATE LIMITED',
    'PAN Number': 'AAJCA4788P',
    'Business Type': 'Service Provision',
    'Registered Business Address':
        '208, 2ND FLOOR, AVOIR, NIRMAL GALAXY, MULUND W, LBS MARG, Pincode - 400080, Mumbai Suburban, Maharashtra',
  };

  // 4 Top Stepper Steps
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
    _gstinController.dispose();
    super.dispose();
  }

  /// Handles GST verification action
  void _onVerify() {
    final gstin = _gstinController.text.trim();
    if (gstin.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid GSTIN')),
      );
      return;
    }

    setState(() {
      _isVerified = true;
      _businessDetails['GSTIN'] = gstin;
      if (gstin.length >= 12) {
        _businessDetails['PAN Number'] = gstin.substring(2, 12);
      }
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('GSTIN verified successfully!'),
        backgroundColor: Color(0xFF00A499),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Handles Next / Continue navigation
  void _onContinue() {
    if (!_isVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please verify your GST number before continuing.'),
        ),
      );
      return;
    }

    if (_selectedTabIndex == 0) {
      // Navigate to Pickup Address screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const PickupAddressScreen(),
        ),
      );
    } else {
      // Navigate to Account screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const AccountScreen(),
        ),
      );
    }
  }

  /// Handles switching tabs
  void _onTabSelected(int index) {
    setState(() {
      _selectedTabIndex = index;
    });

    if (index == 1) {
      // Direct navigation to pickup address if tapped
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const PickupAddressScreen(),
        ),
      );
    } else if (index == 2) {
      // Direct navigation to bank details if tapped
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const BankDetailsScreen(),
        ),
      );
    } else if (index == 3) {
      // Direct navigation to supplier details
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SupplierDetailsScreen(),
        ),
      );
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
              // Top Bar with Back Arrow and Title
              _buildTopBar(),

              const SizedBox(height: 16),

              // 4 Step Navigation Cards
              _buildStepTabs(),

              const SizedBox(height: 24),

              // Scrollable Form & Details Section
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Heading
                      const Text(
                        'GST number is required to sell',
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Description
                      const Text(
                        'Because the Government needs all suppliers to provide their GST number to sell online.',
                        style: TextStyle(
                          fontSize: 13.5,
                          height: 1.35,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF4A5568),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // GSTIN Input & Verify / Verified Button Row
                      _buildInputVerifyRow(),

                      const SizedBox(height: 24),

                      // Verified Details List
                      if (_isVerified) _buildVerifiedDetailsList(),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Pinned Bottom Continue Button
              _buildBottomButton(),
            ],
          ),
        ),
      ),
    );
  }

  /// Top App Bar with back navigation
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
          final step = _steps[index];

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
                      color: isSelected
                          ? const Color(0xFF00A499)
                          : const Color(0xFF1E2530),
                      width: isSelected ? 1.8 : 1.2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        step['icon'] as IconData,
                        size: 24,
                        color: isSelected
                            ? const Color(0xFF00A499)
                            : const Color(0xFF1E2530),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step['title'] as String,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          height: 1.1,
                          color: isSelected
                              ? const Color(0xFF00A499)
                              : const Color(0xFF1E2530),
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

  /// Input Field and Verify Button
  Widget _buildInputVerifyRow() {
    return Row(
      children: [
        // Text Input Field
        Expanded(
          child: Container(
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
              controller: _gstinController,
              textCapitalization: TextCapitalization.characters,
              inputFormatters: [
                LengthLimitingTextInputFormatter(15),
                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
              ],
              onChanged: (_) {
                if (_isVerified) {
                  setState(() {
                    _isVerified = false;
                  });
                }
              },
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF1E2530),
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
              decoration: const InputDecoration(
                hintText: 'Enter GSTIN',
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF94A3B8),
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.2,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Verify / Verified Button
        SizedBox(
          height: 48,
          child: ElevatedButton(
            onPressed: _onVerify,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF182232),
              foregroundColor: Colors.white,
              elevation: 2,
              shadowColor: const Color(0x4D000000),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              _isVerified ? 'Verified' : 'Verify',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// List of verified details with teal bullets
  Widget _buildVerifiedDetailsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _businessDetails.entries.map((entry) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Teal circular bullet indicator
              Container(
                margin: const EdgeInsets.only(top: 5, right: 12),
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF00A499),
                  shape: BoxShape.circle,
                ),
              ),

              // Title and Value text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.key,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF4A5568),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      entry.value,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E2530),
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  /// Bottom Continue Action Button
  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: _onContinue,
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
            'Continue',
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
