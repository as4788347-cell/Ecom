import 'package:flutter/material.dart';

// Authentication & Onboarding Screens
import 'splash_screen.dart';
import 'login_option_screen.dart';
import 'user_login_screen.dart';
import 'mobile_login_screen.dart';
import 'register_screen.dart';
import 'otp_verification_screen.dart';
import 'forget_password_screen.dart';
import 'email_verification_screen.dart';
import 'create_new_password_screen.dart';

// Main App & Shopping Screens
import 'home_screen.dart';
import 'search_screen.dart';
import 'product_detail_screen.dart';
import 'delivery_date_screen.dart';
import 'delivery_address_screen.dart';
import 'favorites_screen.dart';
import 'chat_screen.dart';

// Checkout, Payment & Order Screens
import 'payment_options_screen.dart';
import 'payment_details_screen.dart';
import 'order_details_screen.dart';
import 'order_tracking_screen.dart';
import 'delivery_details_screen.dart';
import 'cancel_order_screen.dart';
import 'location_screen.dart';

// Profile & Account Screens
import 'account_.dart';
import 'legal_policies_screen.dart';
import 'complet_account_detail.dart';
import 'pickup_address_screen.dart';
import 'pickup_address_updated_screen.dart';
import 'Bank_Detailscreen.dart';
import 'bank_cheque_verification_screen.dart';
import 'supplier_details_screen.dart';
import 'supplier_menu_screen.dart';
import 'supplier_orders_screen.dart';
import 'supplier_home_screen.dart';
import 'supplier_inventory_screen.dart';
import 'supplier_settings_screen.dart';
import 'supplier_whatsapp_notifications_screen.dart';
import 'supplier_bank_details_status_screen.dart';
import 'supplier_gst_details_screen.dart';
import 'supplier_legal_policies_screen.dart';
import 'supplier_email_notifications_screen.dart';
import 'supplier_notice_board_screen.dart';
import 'supplier_leave_reason_screen.dart';
import 'supplier_support_screen.dart';
import 'supplier_return_issues_screen.dart';
import 'supplier_return_tracking_screen.dart';
import 'supplier_raise_ticket_screen.dart';
import 'supplier_payments_screen.dart';
import 'supplier_compensation_recoveries_screen.dart';
import 'supplier_catalog_upload_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Meesho',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF0096A5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0096A5),
          primary: const Color(0xFF0096A5),
        ),
      ),
      // Default Start Screen
      home: const SplashScreen(),
      // Named Routes for seamless navigation across all screens
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login-options': (context) => const LoginOptionScreen(),
        '/user-login': (context) => const UserLoginScreen(),
        '/mobile-login': (context) => const MobileLoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/otp': (context) => const OtpVerificationScreen(),
        '/forget-password': (context) => const ForgetPasswordScreen(),
        '/email-verification': (context) => const EmailVerificationScreen(),
        '/create-new-password': (context) => const CreateNewPasswordScreen(),
        '/home': (context) => const HomeScreen(),
        '/favorites': (context) => const FavoritesScreen(),
        '/chat': (context) => const ChatScreen(),
        '/search': (context) => const SearchScreen(),
        '/product-detail': (context) => const ProductDetailScreen(),
        '/delivery-date': (context) => const DeliveryDateScreen(),
        '/delivery-address': (context) => const DeliveryAddressScreen(),
        '/location': (context) => const LocationScreen(),
        '/payment-options': (context) => const PaymentOptionsScreen(),
        '/payment-details': (context) => const PaymentDetailsScreen(),
        '/order-details': (context) => const OrderDetailsScreen(),
        '/order-tracking': (context) => const OrderTrackingScreen(),
        '/delivery-details': (context) => const DeliveryDetailsScreen(),
        '/cancel-order': (context) => const CancelOrderScreen(),
        '/account': (context) => const AccountScreen(),
        '/legal-policies': (context) => const LegalPoliciesScreen(),
        '/complete-account-details': (context) =>
            const CompleteAccountDetailsScreen(),
        '/pickup-address': (context) => const PickupAddressScreen(),
        '/pickup-address-updated': (context) =>
            const PickupAddressUpdatedScreen(),
        '/bank-details': (context) => const BankDetailsScreen(),
        '/bank-cheque-verification': (context) =>
            const BankChequeVerificationScreen(),
        '/supplier-details': (context) => const SupplierDetailsScreen(),
        '/supplier-menu': (context) => const SupplierMenuScreen(),
        '/supplier-orders': (context) => const SupplierOrdersScreen(),
        '/supplier-home': (context) => const SupplierHomeScreen(),
        '/supplier-inventory': (context) => const SupplierInventoryScreen(),
        '/supplier-settings': (context) => const SupplierSettingsScreen(),
        '/supplier-whatsapp-notifications': (context) =>
            const SupplierWhatsappNotificationsScreen(),
        '/supplier-bank-details-status': (context) =>
            const SupplierBankDetailsStatusScreen(),
        '/supplier-gst-details': (context) => const SupplierGstDetailsScreen(),
        '/supplier-legal-policies': (context) =>
            const SupplierLegalPoliciesScreen(),
        '/supplier-email-notifications': (context) =>
            const SupplierEmailNotificationsScreen(),
        '/supplier-notice-board': (context) =>
            const SupplierNoticeBoardScreen(),
        '/supplier-leave-reason': (context) =>
            const SupplierLeaveReasonScreen(),
        '/supplier-support': (context) => const SupplierSupportScreen(),
        '/supplier-return-issues': (context) =>
            const SupplierReturnIssuesScreen(),
        '/supplier-return-tracking': (context) =>
            const SupplierReturnTrackingScreen(),
        '/supplier-raise-ticket': (context) =>
            const SupplierRaiseTicketScreen(),
        '/supplier-payments': (context) => const SupplierPaymentsScreen(),
        '/supplier-compensation-recoveries': (context) =>
            const SupplierCompensationRecoveriesScreen(),
        '/supplier-catalog-upload': (context) =>
            const SupplierCatalogUploadScreen(),
      },
    );
  }
}
