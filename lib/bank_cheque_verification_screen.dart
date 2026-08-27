import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// App Navigation Screens
import 'complet_account_detail.dart';
import 'pickup_address_screen.dart';
import 'Bank_Detailscreen.dart';
import 'supplier_details_screen.dart';

/// Screen displayed when beneficiary name cannot be fetched automatically,
/// requiring the user to upload a Cancelled Cheque or Passbook copy.
class BankChequeVerificationScreen extends StatefulWidget {
  final String? accountNumber;
  final String? ifscCode;

  const BankChequeVerificationScreen({
    super.key,
    this.accountNumber,
    this.ifscCode,
  });

  @override
  State<BankChequeVerificationScreen> createState() =>
      _BankChequeVerificationScreenState();
}

class _BankChequeVerificationScreenState
    extends State<BankChequeVerificationScreen> {
  int _selectedTabIndex = 2; // Active step: 'Bank Details'
  String? _uploadedFileName = 'cancelled_cheque.jpg';

  late final TextEditingController _accountNumberController;
  late final TextEditingController _confirmAccountController;
  late final TextEditingController _ifscController;

  // 4 Top Stepper Steps Data
  final List<Map<String, dynamic>> _steps = const [
    {'title': 'GST\nDetails', 'icon': Icons.payments_outlined},
    {'title': 'Pickup\nAddress', 'icon': Icons.my_location_rounded},
    {'title': 'Bank\nDetails', 'icon': Icons.account_balance_outlined},
    {'title': 'Supplier\nDetails', 'icon': Icons.storefront_outlined},
  ];

  @override
  void initState() {
    super.initState();
    final defaultAcc = widget.accountNumber ?? '6467666236';
    final defaultIfsc = widget.ifscCode ?? 'KKBK0001244';

    _accountNumberController = TextEditingController(
      text: '*' * defaultAcc.length,
    );
    _confirmAccountController = TextEditingController(text: defaultAcc);
    _ifscController = TextEditingController(text: defaultIfsc);
  }

  @override
  void dispose() {
    _accountNumberController.dispose();
    _confirmAccountController.dispose();
    _ifscController.dispose();
    super.dispose();
  }

  /// Bottom sheet to choose upload option (Camera, Gallery, PDF)
  void _onUploadCheque() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upload Document',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Select Cancelled Cheque or Bank Passbook front page (JPG, PNG or PDF)',
              style: TextStyle(
                fontSize: 13.5,
                color: Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 18),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined,
                  color: Color(0xFF00A499)),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.pop(ctx);
                setState(() {
                  _uploadedFileName = 'cheque_photo_${DateTime.now().millisecondsSinceEpoch}.jpg';
                });
                _showUploadedSnackBar();
              },
            ),
            ListTile(
              leading:
                  const Icon(Icons.image_outlined, color: Color(0xFF00A499)),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(ctx);
                setState(() {
                  _uploadedFileName = 'cheque_scan.jpg';
                });
                _showUploadedSnackBar();
              },
            ),
            ListTile(
              leading: const Icon(Icons.picture_as_pdf_outlined,
                  color: Color(0xFF00A499)),
              title: const Text('Upload PDF Document'),
              onTap: () {
                Navigator.pop(ctx);
                setState(() {
                  _uploadedFileName = 'passbook_statement.pdf';
                });
                _showUploadedSnackBar();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showUploadedSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Document uploaded: $_uploadedFileName'),
        backgroundColor: const Color(0xFF00A499),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Handles "Submit" action and navigates to the next onboarding step
  void _onSubmit() {
    if (_confirmAccountController.text.trim().isEmpty ||
        _ifscController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please check and fill all bank details'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (_uploadedFileName == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please upload Cancelled Cheque or Passbook'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Bank verification details submitted successfully!'),
        backgroundColor: Color(0xFF00A499),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // Navigate forward to Supplier Details Screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SupplierDetailsScreen(),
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
      // Navigate to Bank Details screen
      Navigator.pushReplacement(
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
                      // Notice Heading
                      const Text(
                        'Unable to fetch your full beneficiary name. please add Cancelled Cheque/Passbook for verification.',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Masked Account Number Field
                      _buildTextField(
                        controller: _accountNumberController,
                        hintText: 'Account Number',
                        readOnly: true,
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
                      const SizedBox(height: 16),

                      // Upload Button
                      _buildUploadButton(),

                      const SizedBox(height: 14),

                      // Upload Guideline Subtext
                      const Center(
                        child: Text(
                          'Cheaque/Passbook should have business or trade name on it.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF4A5568),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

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

  /// Horizontal Stepper Cards matching the design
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
    bool readOnly = false,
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
        readOnly: readOnly,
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

  /// Upload Button Widget
  Widget _buildUploadButton() {
    return GestureDetector(
      onTap: _onUploadCheque,
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF1E2530),
            width: 1.4,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Upload Cancelled Cheaque/Passbook',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E2530),
                letterSpacing: 0.1,
              ),
            ),
            if (_uploadedFileName != null) ...[
              const SizedBox(width: 8),
              const Icon(
                Icons.check_circle,
                color: Color(0xFF00A499),
                size: 18,
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Bottom Submit Action Button
  Widget _buildBottomButton() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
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
