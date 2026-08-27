import 'package:flutter/material.dart';

/// Supplier Compensation & Recoveries Screen matching Screenshot 3.
/// Displays detailed breakdown of compensations and recoveries against seller payouts.
class SupplierCompensationRecoveriesScreen extends StatelessWidget {
  const SupplierCompensationRecoveriesScreen({super.key});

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
              // Top Bar
              _buildTopBar(context),

              const SizedBox(height: 14),

              // Content Cards
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      // Card 1: Full breakdown
                      _buildCompensationCard1(),

                      const SizedBox(height: 16),

                      // Card 2: Summary total card matching screenshot
                      _buildCompensationCard2(),

                      const SizedBox(height: 24),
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
            'Payments',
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

  /// Card 1 matching Screenshot 3
  Widget _buildCompensationCard1() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF00A499),
          width: 1.4,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A00A499),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Compensation & Recoveries',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E2530),
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Payments to Date',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 14),
          _buildRowItem('Compensation', '₹ 0'),
          const SizedBox(height: 8),
          _buildRowItem('Recoveries', '₹ 0'),
          const SizedBox(height: 8),
          _buildRowItem('Total', '₹ 0'),
        ],
      ),
    );
  }

  /// Card 2 matching Screenshot 3
  Widget _buildCompensationCard2() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF00A499),
          width: 1.4,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A00A499),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Compensation & Recoveries',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E2530),
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Payments to Date',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 14),
          _buildRowItem('Total', '₹ 0'),
        ],
      ),
    );
  }

  Widget _buildRowItem(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF4A5568),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E2530),
          ),
        ),
      ],
    );
  }
}
