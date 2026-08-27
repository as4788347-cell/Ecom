import 'package:flutter/material.dart';

/// Supplier Bank Details Status Screen matching Screenshot 3.
/// Displays bank account verification progress and details:
/// Beneficiary Name, Account Number, Bank Name, and IFSC Code.
class SupplierBankDetailsStatusScreen extends StatelessWidget {
  final String beneficiaryName;
  final String accountNumber;
  final String bankName;
  final String ifscCode;

  const SupplierBankDetailsStatusScreen({
    super.key,
    this.beneficiaryName = 'Kumar sanjay vinod kumar singh',
    this.accountNumber = '6648777632',
    this.bankName = 'Kotak Mahindra Bank Limited',
    this.ifscCode = 'KKBK0001422',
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

              const SizedBox(height: 16),

              // Content Area
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Verification in progress Notice
                      const Text(
                        'Verification in progress. We will notify you once we have verified your details',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E2530),
                          height: 1.35,
                        ),
                      ),

                      const SizedBox(height: 36),

                      // Bullet 1: Beneficiary Name
                      _buildDetailItem(
                        label: 'Beneficary Name',
                        value: beneficiaryName,
                      ),

                      const SizedBox(height: 24),

                      // Bullet 2: Account Number
                      _buildDetailItem(
                        label: 'Account Number',
                        value: accountNumber,
                      ),

                      const SizedBox(height: 24),

                      // Bullet 3: Bank Name
                      _buildDetailItem(
                        label: 'Bank Name',
                        value: bankName,
                      ),

                      const SizedBox(height: 24),

                      // Bullet 4: IFSC Code
                      _buildDetailItem(
                        label: 'IFSC Code',
                        value: ifscCode,
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Button matching Screenshot 3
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
                            'Bank details are submitted for penny-drop verification.',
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
            'Bank Details',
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
          margin: const EdgeInsets.only(top: 5),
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
