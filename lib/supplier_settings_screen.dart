import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_bank_details_status_screen.dart';
import 'supplier_whatsapp_notifications_screen.dart';
import 'supplier_gst_details_screen.dart';
import 'supplier_legal_policies_screen.dart';
import 'supplier_email_notifications_screen.dart';

/// Supplier Settings Screen matching Screenshot 1.
/// Displays settings options:
/// 1. Whatsapp Notifications
/// 2. Bank Details
/// 3. GSTIN Details
/// 4. Legal & Policies
/// 5. Email Notifications
class SupplierSettingsScreen extends StatelessWidget {
  const SupplierSettingsScreen({super.key});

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

              const SizedBox(height: 16),

              // Settings List
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    // 1. Whatsapp Notifications
                    _buildSettingsCard(
                      title: 'Whatsapp Notifications',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SupplierWhatsappNotificationsScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // 2. Bank Details
                    _buildSettingsCard(
                      title: 'Bank Details',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SupplierBankDetailsStatusScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // 3. GSTIN Details
                    _buildSettingsCard(
                      title: 'GSTIN Details',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SupplierGstDetailsScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // 4. Legal & Policies
                    _buildSettingsCard(
                      title: 'Legal & Policies',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SupplierLegalPoliciesScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // 5. Email Notifications
                    _buildSettingsCard(
                      title: 'Email Notifications',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SupplierEmailNotificationsScreen(),
                          ),
                        );
                      },
                    ),
                  ],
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
            'Settings',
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

  Widget _buildSettingsCard({
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF1E2530),
            width: 1.2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2530),
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: Color(0xFF1E2530),
            ),
          ],
        ),
      ),
    );
  }
}
