import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// App Navigation Screens
import 'complet_account_detail.dart';
import 'pickup_address_updated_screen.dart';
import 'Bank_Detailscreen.dart';
import 'supplier_details_screen.dart';

/// Pickup Address Screen for Complete Account Details onboarding step.
class PickupAddressScreen extends StatefulWidget {
  final String? registeredGstAddress;

  const PickupAddressScreen({
    super.key,
    this.registeredGstAddress =
        '208, 2ND FLOOR, AVOIR, NIRMAL GALAXY, MULUND W, LBS MARG, Pincode - 400080, Mumbai Suburban, Maharashtra',
  });

  @override
  State<PickupAddressScreen> createState() => _PickupAddressScreenState();
}

class _PickupAddressScreenState extends State<PickupAddressScreen> {
  int _selectedTabIndex = 1; // 1 is Pickup Address
  bool _useGstAddress = false;

  final TextEditingController _buildingController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();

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
    _buildingController.dispose();
    _streetController.dispose();
    _pincodeController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    super.dispose();
  }

  /// Toggle use address registered on GST
  void _onToggleGstAddress(bool? value) {
    setState(() {
      _useGstAddress = value ?? false;
      if (_useGstAddress) {
        _buildingController.text = '208, 2ND FLOOR, AVOIR';
        _streetController.text = 'NIRMAL GALAXY, MULUND W, LBS MARG';
        _pincodeController.text = '400080';
        _cityController.text = 'Mumbai Suburban';
        _stateController.text = 'Maharashtra';
      } else {
        _buildingController.clear();
        _streetController.clear();
        _pincodeController.clear();
        _cityController.clear();
        _stateController.clear();
      }
    });
  }

  /// Handles Continue navigation
  void _onContinue() {
    if (_buildingController.text.trim().isEmpty && !_useGstAddress) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your pickup address details'),
        ),
      );
      return;
    }

    // Format address string
    final fullAddress = _useGstAddress
        ? widget.registeredGstAddress ??
            '208, 2ND FLOOR, AVOIR, NIRMAL GALAXY, MULUND W, LBS MARG, Pincode - 400080, Mumbai Suburban, Maharashtra'
        : '${_buildingController.text.trim()}, ${_streetController.text.trim()}, Pincode - ${_pincodeController.text.trim()}, ${_cityController.text.trim()}, ${_stateController.text.trim()}';

    // Navigate to Pickup Address Updated Screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PickupAddressUpdatedScreen(
          details: {
            'GSTIN': '27AAJCA4788P1ZR',
            'Business Name': 'ATS CARGO PRIVATE LIMITED',
            'PAN Number': 'AAJCA4788P',
            'Business Type': 'Service Provision',
            'Registered Business Address': fullAddress,
          },
        ),
      ),
    );
  }

  /// Handles switching top tabs
  void _onTabSelected(int index) {
    if (index == 0) {
      // Navigate back to GST details
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const CompleteAccountDetailsScreen(),
          ),
        );
      }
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
              // Top Bar with back arrow and title
              _buildTopBar(),

              const SizedBox(height: 16),

              // 4 Step Navigation Cards
              _buildStepTabs(),

              const SizedBox(height: 24),

              // Form Section
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Section Heading
                      const Text(
                        'Product will be picked up from this location for delivery',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Checkbox: Use address registered on GST
                      _buildGstCheckbox(),

                      const SizedBox(height: 16),

                      // Room/Floor/Building Number Field
                      _buildTextField(
                        controller: _buildingController,
                        hintText: 'Room/Floor/Building Number',
                      ),
                      const SizedBox(height: 14),

                      // Street/Locality/Landmark Field
                      _buildTextField(
                        controller: _streetController,
                        hintText: 'Street/Locality/Landmark',
                      ),
                      const SizedBox(height: 14),

                      // Pincode & City Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              controller: _pincodeController,
                              hintText: 'Pincode',
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                LengthLimitingTextInputFormatter(6),
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildTextField(
                              controller: _cityController,
                              hintText: 'City',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // State Field
                      _buildTextField(
                        controller: _stateController,
                        hintText: 'State',
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Bottom Continue Button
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
          final isCompleted = index < _selectedTabIndex;
          final step = _steps[index];

          final tabColor = (isSelected || isCompleted)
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

  /// Checkbox row for "Use address registered on GST"
  Widget _buildGstCheckbox() {
    return InkWell(
      onTap: () => _onToggleGstAddress(!_useGstAddress),
      borderRadius: BorderRadius.circular(6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 22,
            height: 22,
            child: Checkbox(
              value: _useGstAddress,
              onChanged: _onToggleGstAddress,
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
          const Text(
            'Use address registered on GST',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF4A5568),
            ),
          ),
        ],
      ),
    );
  }

  /// Reusable Form Input Field
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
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
