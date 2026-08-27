import 'package:flutter/material.dart';

// App Navigation Screens
import 'complet_account_detail.dart';
import 'pickup_address_screen.dart';
import 'Bank_Detailscreen.dart';
import 'supplier_details_screen.dart';

/// Screen displayed after the pickup address has been successfully updated.
class PickupAddressUpdatedScreen extends StatefulWidget {
  final Map<String, String>? details;

  const PickupAddressUpdatedScreen({
    super.key,
    this.details,
  });

  @override
  State<PickupAddressUpdatedScreen> createState() =>
      _PickupAddressUpdatedScreenState();
}

class _PickupAddressUpdatedScreenState
    extends State<PickupAddressUpdatedScreen> {
  int _selectedTabIndex = 1; // 1 is Pickup Address

  // Registered / Verified Address Details
  late final Map<String, String> _addressDetails;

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
  void initState() {
    super.initState();
    _addressDetails = widget.details ??
        {
          'GSTIN': '27AAJCA4788P1ZR',
          'Business Name': 'ATS CARGO PRIVATE LIMITED',
          'PAN Number': 'AAJCA4788P',
          'Business Type': 'Service Provision',
          'Registered Business Address':
              '208, 2ND FLOOR, AVOIR, NIRMAL GALAXY, MULUND W, LBS MARG, Pincode - 400080, Mumbai Suburban, Maharashtra',
        };
  }

  /// Handles Edit Address action
  void _onEditAddress() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const PickupAddressScreen(),
      ),
    );
  }

  /// Handles switching top tabs
  void _onTabSelected(int index) {
    if (index == 0) {
      // Navigate to GST details
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const CompleteAccountDetailsScreen(),
        ),
      );
    } else if (index == 2) {
      // Navigate to Bank Details
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const BankDetailsScreen(),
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

              // 4 Step Navigation Cards
              _buildStepTabs(),

              const SizedBox(height: 28),

              // Main Details Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Success Status Banner
                      _buildSuccessBanner(),

                      const SizedBox(height: 28),

                      // Business & Address Details with Teal Bullets
                      _buildDetailsList(),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Bottom Edit Address Action Button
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

  /// Success message banner with checkmark
  Widget _buildSuccessBanner() {
    return Row(
      children: [
        // Dark checkbox icon with checkmark
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: const Color(0xFF1E2530),
            borderRadius: BorderRadius.circular(4),
          ),
          child: const Icon(
            Icons.check,
            size: 14,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'Pick up address updated successfully',
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E2530),
              letterSpacing: 0.1,
            ),
          ),
        ),
      ],
    );
  }

  /// List of address & business details with teal bullet indicators
  Widget _buildDetailsList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _addressDetails.entries.map((entry) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Teal circular bullet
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
                    const SizedBox(height: 3),
                    Text(
                      entry.value,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E2530),
                        height: 1.3,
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

  /// Bottom Edit Address Action Button
  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton(
          onPressed: _onEditAddress,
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
            'Edit Address',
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
