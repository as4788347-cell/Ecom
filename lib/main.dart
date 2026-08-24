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
      },
    );
  }
}
