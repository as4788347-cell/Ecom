import 'package:flutter/material.dart';
import 'delivery_date_screen.dart';
import 'order_details_screen.dart';

/// Data model representing an address in the payment flow.
class AddressInfo {
  final String? name;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String pincode;

  const AddressInfo({
    this.name,
    required this.addressLine1,
    required this.addressLine2,
    required this.city,
    required this.state,
    required this.pincode,
  });

  /// Formatted multiline representation of the address.
  List<String> get formattedLines {
    final lines = <String>[];
    if (name != null && name!.trim().isNotEmpty) {
      lines.add(name!.trim());
    }
    lines.addAll([
      addressLine1,
      addressLine2,
      city,
      state,
      pincode,
    ]);
    return lines;
  }
}

/// Data model representing the order price breakdown.
class PaymentBreakdown {
  final double itemsPrice;
  final double postageAndPacking;
  final double totalBeforeTax;
  final double tax;
  final double total;
  final String currencySymbol;

  const PaymentBreakdown({
    required this.itemsPrice,
    this.postageAndPacking = 0.00,
    this.totalBeforeTax = 0.00,
    this.tax = 0.00,
    required this.total,
    this.currencySymbol = '₹',
  });

  String formatAmount(double amount) =>
      '$currencySymbol${amount.toStringAsFixed(2)}';
}

/// A clean, pixel-perfect implementation of the Payment Details screen.
class PaymentDetailsScreen extends StatelessWidget {
  final String paymentMethod;
  final AddressInfo billingAddress;
  final AddressInfo shippingAddress;
  final PaymentBreakdown breakdown;
  final VoidCallback? onBackTap;
  final VoidCallback? onCartTap;
  final VoidCallback? onPlaceOrder;
  final String? productName;
  final int? quantity;
  final String? selectedSize;
  final String? imageAsset;
  final String? imageUrl;

  const PaymentDetailsScreen({
    super.key,
    this.paymentMethod = 'BHIM UPI',
    this.billingAddress = const AddressInfo(
      addressLine1: '8/41 Chitrakoot',
      addressLine2: 'Near SBI Bank Vashali Nagar,',
      city: 'Jaipur,',
      state: 'Rajasthan',
      pincode: '302021',
    ),
    this.shippingAddress = const AddressInfo(
      name: 'Pawan Kumar',
      addressLine1: '8/41 Chitrakoot',
      addressLine2: 'Near SBI Bank Vashali Nagar,',
      city: 'Jaipur,',
      state: 'Rajasthan',
      pincode: '302021',
    ),
    this.breakdown = const PaymentBreakdown(
      itemsPrice: 350.00,
      postageAndPacking: 0.00,
      totalBeforeTax: 0.00,
      tax: 0.00,
      total: 350.00,
      currencySymbol: '₹',
    ),
    this.onBackTap,
    this.onCartTap,
    this.onPlaceOrder,
    this.productName,
    this.quantity,
    this.selectedSize,
    this.imageAsset,
    this.imageUrl,
  });

  // Design system constants tailored to match the UI precisely
  static const Color _backgroundColor = Color(0xFFD6EDE7);
  static const Color _cardColor = Color(0xFFCEECE6);
  static const Color _textPrimaryColor = Color(0xFF1E293B);
  static const Color _textSecondaryColor = Color(0xFF334155);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar
            _buildAppBar(context),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. Payment Method Card
                    _buildPaymentMethodCard(),
                    const SizedBox(height: 16.0),

                    // 2. Billing Address Card
                    _buildAddressCard(
                      title: 'Billing Address:',
                      address: billingAddress,
                    ),
                    const SizedBox(height: 16.0),

                    // 3. Shipping Address Card
                    _buildAddressCard(
                      title: 'Shipping Address:',
                      address: shippingAddress,
                    ),
                    const SizedBox(height: 16.0),

                    // 4. Payment Breakdown Summary Card
                    _buildBreakdownCard(),
                    const SizedBox(height: 16.0),
                  ],
                ),
              ),
            ),

            // Bottom "Place Order" Button
            _buildPlaceOrderButton(context),
          ],
        ),
      ),
    );
  }

  /// Custom top app bar with back navigation and cart icon
  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button
          IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: _textPrimaryColor,
              size: 20,
            ),
            onPressed: onBackTap ?? () => Navigator.maybePop(context),
            splashRadius: 24,
            tooltip: 'Back',
          ),

          // Title
          const Text(
            'Payment Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: _textPrimaryColor,
              letterSpacing: 0.2,
            ),
          ),

          // Shopping Bag / Cart Icon
          IconButton(
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: _textPrimaryColor,
              size: 24,
            ),
            onPressed: onCartTap ??
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DeliveryDateScreen(),
                    ),
                  );
                },
            splashRadius: 24,
            tooltip: 'Cart',
          ),
        ],
      ),
    );
  }

  /// Base container for reusable consistent card styling
  Widget _buildCardContainer({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: child,
    );
  }

  /// Section 1: Payment Method Card
  Widget _buildPaymentMethodCard() {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Method',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: _textPrimaryColor,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            paymentMethod,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: _textSecondaryColor,
            ),
          ),
        ],
      ),
    );
  }

  /// Section 2 & 3: Reusable Address Card (Billing & Shipping)
  Widget _buildAddressCard({
    required String title,
    required AddressInfo address,
  }) {
    return _buildCardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: _textPrimaryColor,
            ),
          ),
          const SizedBox(height: 10.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: address.formattedLines
                .map(
                  (line) => Padding(
                    padding: const EdgeInsets.only(bottom: 2.5),
                    child: Text(
                      line,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                        color: _textSecondaryColor,
                        height: 1.35,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  /// Section 4: Price & Tax Breakdown Card
  Widget _buildBreakdownCard() {
    return _buildCardContainer(
      child: Column(
        children: [
          _buildBreakdownRow(
            label: 'Items:',
            amount: breakdown.formatAmount(breakdown.itemsPrice),
          ),
          const SizedBox(height: 8.0),
          _buildBreakdownRow(
            label: 'Postage & Packing:',
            amount: breakdown.formatAmount(breakdown.postageAndPacking),
          ),
          const SizedBox(height: 8.0),
          _buildBreakdownRow(
            label: 'Total Before Tax:',
            amount: breakdown.formatAmount(breakdown.totalBeforeTax),
          ),
          const SizedBox(height: 8.0),
          _buildBreakdownRow(
            label: 'Tax:',
            amount: breakdown.formatAmount(breakdown.tax),
          ),
          const SizedBox(height: 8.0),
          _buildBreakdownRow(
            label: 'Total:',
            amount: breakdown.formatAmount(breakdown.total),
            isBold: true,
          ),
        ],
      ),
    );
  }

  /// Reusable row for line items in the price breakdown
  Widget _buildBreakdownRow({
    required String label,
    required String amount,
    bool isBold = false,
  }) {
    final textStyle = TextStyle(
      fontSize: 14,
      fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
      color: _textPrimaryColor,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: textStyle),
        Text(amount, style: textStyle),
      ],
    );
  }

  /// Bottom "Place Order" Action Button
  Widget _buildPlaceOrderButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20.0, 0, 20.0, 16.0),
      child: SizedBox(
        width: double.infinity,
        height: 52.0,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: _textPrimaryColor,
            foregroundColor: Colors.white,
            elevation: 4.0,
            shadowColor: _textPrimaryColor.withValues(alpha: 0.3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
          onPressed: () {
            if (onPlaceOrder != null) {
              onPlaceOrder!();
            } else {
              final custName = shippingAddress.name ?? 'Pawan Kumar';
              final addrText = '${shippingAddress.addressLine1}\n${shippingAddress.addressLine2}\n${shippingAddress.city} ${shippingAddress.state} ${shippingAddress.pincode}';

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderDetailsScreen(
                    productName: productName ?? 'Crated hay t-shirt',
                    price: breakdown.itemsPrice,
                    quantity: quantity ?? 1,
                    selectedSize: selectedSize ?? '2XL',
                    customerName: custName,
                    address: addrText,
                    imageAsset: imageAsset,
                    imageUrl: imageUrl,
                  ),
                ),
              );
            }
          },
          child: const Text(
            'Place Order',
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
