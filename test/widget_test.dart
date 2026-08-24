import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mini_mesho/main.dart';
import 'package:mini_mesho/splash_screen.dart';
import 'package:mini_mesho/login_option_screen.dart';
import 'package:mini_mesho/user_login_screen.dart';
import 'package:mini_mesho/mobile_login_screen.dart';
import 'package:mini_mesho/register_screen.dart';
import 'package:mini_mesho/otp_verification_screen.dart';
import 'package:mini_mesho/forget_password_screen.dart';
import 'package:mini_mesho/email_verification_screen.dart';
import 'package:mini_mesho/create_new_password_screen.dart';
import 'package:mini_mesho/home_screen.dart';
import 'package:mini_mesho/search_screen.dart';
import 'package:mini_mesho/product_detail_screen.dart';
import 'package:mini_mesho/delivery_date_screen.dart';
import 'package:mini_mesho/delivery_address_screen.dart';
import 'package:mini_mesho/edit_address_screen.dart';
import 'package:mini_mesho/location_screen.dart';
import 'package:mini_mesho/payment_options_screen.dart';
import 'package:mini_mesho/payment_details_screen.dart';
import 'package:mini_mesho/order_details_screen.dart';
import 'package:mini_mesho/order_tracking_screen.dart';
import 'package:mini_mesho/delivery_details_screen.dart';
import 'package:mini_mesho/cancel_order_screen.dart';
import 'package:mini_mesho/sidebar_drawer.dart';
import 'package:mini_mesho/account_.dart';

void main() {
  testWidgets('App launches and displays SplashScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('Welcome'), findsOneWidget);
  });

  testWidgets('Auth Screens render properly', (WidgetTester tester) async {
    // Login Option Screen
    await tester.pumpWidget(const MaterialApp(home: LoginOptionScreen()));
    expect(find.text('Select Login Option'), findsOneWidget);

    // User Login Screen
    await tester.pumpWidget(const MaterialApp(home: UserLoginScreen()));
    expect(find.text('User'), findsOneWidget);

    // Mobile Login Screen
    await tester.pumpWidget(const MaterialApp(home: MobileLoginScreen()));
    expect(find.byType(MobileLoginScreen), findsOneWidget);

    // Register Screen
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));
    expect(find.byType(RegisterScreen), findsOneWidget);

    // OTP Verification Screen
    await tester.pumpWidget(const MaterialApp(home: OtpVerificationScreen()));
    expect(find.byType(OtpVerificationScreen), findsOneWidget);

    // Forget Password Screen
    await tester.pumpWidget(const MaterialApp(home: ForgetPasswordScreen()));
    expect(find.byType(ForgetPasswordScreen), findsOneWidget);

    // Email Verification Screen
    await tester.pumpWidget(const MaterialApp(home: EmailVerificationScreen()));
    expect(find.byType(EmailVerificationScreen), findsOneWidget);

    // Create New Password Screen
    await tester.pumpWidget(const MaterialApp(home: CreateNewPasswordScreen()));
    expect(find.byType(CreateNewPasswordScreen), findsOneWidget);
  });

  testWidgets('Main flow and shopping screens render properly', (WidgetTester tester) async {
    // Home Screen
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    expect(find.text('Home'), findsOneWidget);

    // Search Screen
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));
    expect(find.byType(SearchScreen), findsOneWidget);

    // Product Detail Screen
    await tester.pumpWidget(const MaterialApp(home: ProductDetailScreen()));
    expect(find.byType(ProductDetailScreen), findsOneWidget);

    // Delivery Date Screen
    await tester.pumpWidget(const MaterialApp(home: DeliveryDateScreen()));
    expect(find.byType(DeliveryDateScreen), findsOneWidget);

    // Delivery Address Screen
    await tester.pumpWidget(const MaterialApp(home: DeliveryAddressScreen()));
    expect(find.byType(DeliveryAddressScreen), findsOneWidget);

    // Edit Address Screen
    await tester.pumpWidget(const MaterialApp(home: EditAddressScreen()));
    expect(find.byType(EditAddressScreen), findsOneWidget);

    // Location Screen
    await tester.pumpWidget(const MaterialApp(home: LocationScreen()));
    expect(find.byType(LocationScreen), findsOneWidget);

    // Payment Options Screen
    await tester.pumpWidget(const MaterialApp(home: PaymentOptionsScreen()));
    expect(find.byType(PaymentOptionsScreen), findsOneWidget);

    // Payment Details Screen
    await tester.pumpWidget(const MaterialApp(home: PaymentDetailsScreen()));
    expect(find.byType(PaymentDetailsScreen), findsOneWidget);

    // Order Details Screen
    await tester.pumpWidget(const MaterialApp(home: OrderDetailsScreen()));
    expect(find.byType(OrderDetailsScreen), findsOneWidget);

    // Order Tracking Screen
    await tester.pumpWidget(const MaterialApp(home: OrderTrackingScreen()));
    expect(find.byType(OrderTrackingScreen), findsOneWidget);

    // Delivery Details Screen
    await tester.pumpWidget(const MaterialApp(home: DeliveryDetailsScreen()));
    expect(find.byType(DeliveryDetailsScreen), findsOneWidget);
    expect(find.text('Item Delivered, Thank You!'), findsOneWidget);
    expect(find.text('Return Product'), findsOneWidget);

    // Cancel Order Screen
    await tester.pumpWidget(const MaterialApp(home: CancelOrderScreen()));
    expect(find.byType(CancelOrderScreen), findsOneWidget);
    expect(find.text('Cancel Order'), findsWidgets);
    expect(find.text('Cancel Reasons'), findsOneWidget);

    // Account Screen
    await tester.pumpWidget(const MaterialApp(home: AccountScreen()));
    expect(find.byType(AccountScreen), findsOneWidget);

    // App Sidebar Drawer
    await tester.pumpWidget(const MaterialApp(home: Scaffold(drawer: AppDrawer())));
    final scaffoldFinder = find.byType(Scaffold);
    final scaffoldState = tester.firstState(scaffoldFinder) as ScaffoldState;
    scaffoldState.openDrawer();
    await tester.pumpAndSettle();
    expect(find.byType(AppDrawer), findsOneWidget);
    expect(find.text('About App'), findsOneWidget);
    expect(find.text('Rate Us'), findsOneWidget);
    expect(find.text('Contact Us'), findsOneWidget);
    expect(find.text('Share with Friends'), findsOneWidget);
    expect(find.text('Supplier'), findsOneWidget);
    expect(find.text('Log Out'), findsOneWidget);
  });
}
