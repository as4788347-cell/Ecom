import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_compensation_recoveries_screen.dart';

/// Supplier Payments Screen matching Screenshot 5.
class SupplierPaymentsScreen extends StatelessWidget {
  const SupplierPaymentsScreen({super.key});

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

              // Scrollable Payments Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Card 1: Payments to Date
                      _buildPaymentSummaryCard(
                        context: context,
                        title: 'Payments to Date',
                        amount: '₹0',
                        lastPayment: '₹0',
                      ),

                      const SizedBox(height: 16),

                      // Card 2: Payments to Date (duplicate metric card matching screenshot)
                      _buildPaymentSummaryCard(
                        context: context,
                        title: 'Payments to Date',
                        amount: '₹0',
                        lastPayment: '₹0',
                      ),

                      const SizedBox(height: 24),

                      // Section Title: Payment over time
                      const Text(
                        'Payment over time',
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Legend: • Payments to Date    • Outstanding Payment
                      Row(
                        children: [
                          _buildLegendDot(
                            color: const Color(0xFF00A499),
                            label: 'Payments to Date',
                          ),
                          const SizedBox(width: 20),
                          _buildLegendDot(
                            color: const Color(0xFF007A70),
                            label: 'Outstanding Payment',
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // "No Trade to Show" Container
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 40,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF00A499),
                            width: 1.2,
                          ),
                        ),
                        child: Column(
                          children: const [
                            Text(
                              'No Trade to Show',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E2530),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'There is no sufficient data to show the results in the selected timeframe.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF64748B),
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),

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

  /// Metric Card matching Screenshot 5
  Widget _buildPaymentSummaryCard({
    required BuildContext context,
    required String title,
    required String amount,
    required String lastPayment,
  }) {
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
            color: Color(0x0F00A499),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4A5568),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      amount,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E2530),
                      ),
                    ),
                  ],
                ),
                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const SupplierCompensationRecoveriesScreen(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF00A499),
                    side: const BorderSide(
                      color: Color(0xFF00A499),
                      width: 1.4,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                  ),
                  child: const Text(
                    'View Details',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEBF8F5),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(11),
              ),
              border: Border(
                top: BorderSide(
                  color: const Color(0xFF00A499).withValues(alpha: 0.3),
                  width: 1.0,
                ),
              ),
            ),
            child: Text(
              'Last payment: $lastPayment',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E2530),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendDot({required Color color, required String label}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E2530),
          ),
        ),
      ],
    );
  }
}
