import 'package:flutter/material.dart';

/// Supplier GST Details Screen matching Screenshot 1.
/// Displays verified GSTIN registered mobile number, email, and GSTIN number.
class SupplierGstDetailsScreen extends StatelessWidget {
  final String registeredMobile;
  final String registeredEmail;
  final String gstinNumber;

  const SupplierGstDetailsScreen({
    super.key,
    this.registeredMobile = '+91 - 9********05',
    this.registeredEmail = 'RA***H@ATSCARGO.IN',
    this.gstinNumber = '27AAJCA4788P1ZR',
  });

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
              // Top Bar with back arrow and Title
              _buildTopBar(context),

              const SizedBox(height: 24),

              // Content Area
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Bullet 1: GSTIN Registered Mobile Number
                      _buildDetailItem(
                        label: 'GSTIN Registered Mobile Number',
                        value: registeredMobile,
                      ),

                      const SizedBox(height: 24),

                      // Bullet 2: GSTIN Registered Email Id
                      _buildDetailItem(
                        label: 'GSTIN Registered Email Id',
                        value: registeredEmail,
                      ),

                      const SizedBox(height: 24),

                      // Bullet 3: GSTIN Number
                      _buildDetailItem(
                        label: 'GSTIN Number',
                        value: gstinNumber,
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Button matching Screenshot 1
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'GSTIN profile is active and verified for e-invoicing.',
                          ),
                          backgroundColor: Color(0xFF00A499),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF182232),
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Subscribe',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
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
            'GST Details',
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

  /// Detail Item with teal circular bullet point
  Widget _buildDetailItem({
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Teal bullet dot
        Container(
          margin: const EdgeInsets.only(top: 6),
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
            color: Color(0xFF00A499),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 14),

        // Label and Value
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A5568),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E2530),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
