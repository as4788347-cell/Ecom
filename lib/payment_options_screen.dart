import 'package:flutter/material.dart';
import 'delivery_address_screen.dart';
import 'payment_details_screen.dart';

/// Available payment method options
enum PaymentMethodType {
  upi('UPI / Net Banking'),
  cards('Debit/Credit/ATM Cards'),
  emi('EMI'),
  cod('Pay on Delivery');

  final String title;
  const PaymentMethodType(this.title);
}

/// Payment Options selection screen
class PaymentOptionsScreen extends StatefulWidget {
  final VoidCallback? onBackTap;
  final ValueChanged<PaymentMethodType>? onContinue;
  final AddressItem? selectedAddress;
  final double? itemsPrice;
  final double? deliveryFee;
  final double? grandTotal;
  final String? productName;
  final int? quantity;
  final String? selectedSize;
  final String? imageAsset;
  final String? imageUrl;

  const PaymentOptionsScreen({
    super.key,
    this.onBackTap,
    this.onContinue,
    this.selectedAddress,
    this.itemsPrice,
    this.deliveryFee,
    this.grandTotal,
    this.productName,
    this.quantity,
    this.selectedSize,
    this.imageAsset,
    this.imageUrl,
  });

  @override
  State<PaymentOptionsScreen> createState() => _PaymentOptionsScreenState();
}

class _PaymentOptionsScreenState extends State<PaymentOptionsScreen> {
  // Currently selected payment option (defaults to UPI / Net Banking)
  PaymentMethodType _selectedOption = PaymentMethodType.upi;

  // Custom colors matching the design
  static const Color _backgroundColor = Color(0xFFD6EDE7);
  static const Color _cardColor = Color(0xFFCEECE6);
  static const Color _cardBorderColor = Color(0xFF78CBC0);
  static const Color _primaryDark = Color(0xFF192231);
  static const Color _textDark = Color(0xFF1E293B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top App Bar / Header
              _buildHeader(context),
              const SizedBox(height: 28.0),

              // 2. Section Heading
              const Text(
                'More way to pay',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w700,
                  color: _textDark,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 20.0),

              // 3. Payment Option Cards
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: PaymentMethodType.values.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 14.0),
                  itemBuilder: (context, index) {
                    final option = PaymentMethodType.values[index];
                    return _buildOptionCard(option);
                  },
                ),
              ),

              // 4. Bottom Continue Button
              _buildContinueButton(context),
              const SizedBox(height: 8.0),
            ],
          ),
        ),
      ),
    );
  }

  /// Top navigation bar with back arrow and title
  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: _textDark,
            size: 20,
          ),
          onPressed: widget.onBackTap ?? () => Navigator.maybePop(context),
          splashRadius: 24,
        ),
        const SizedBox(width: 14.0),
        const Text(
          'Payment Options',
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.w700,
            color: _textDark,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }

  /// Interactive selectable payment method card
  Widget _buildOptionCard(PaymentMethodType option) {
    final isSelected = _selectedOption == option;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedOption = option;
        });
      },
      borderRadius: BorderRadius.circular(10.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(
            color: isSelected
                ? _cardBorderColor
                : _cardBorderColor.withValues(alpha: 0.5),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            // Custom radio / circular indicator
            Container(
              width: 22.0,
              height: 22.0,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10.0,
                        height: 10.0,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: _primaryDark,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 16.0),

            // Option label
            Expanded(
              child: Text(
                option.title,
                style: const TextStyle(
                  fontSize: 15.0,
                  fontWeight: FontWeight.w600,
                  color: _textDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Full-width bottom "Continue" action button
  Widget _buildContinueButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52.0,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryDark,
          foregroundColor: Colors.white,
          elevation: 4.0,
          shadowColor: _primaryDark.withValues(alpha: 0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        onPressed: () {
          if (widget.onContinue != null) {
            widget.onContinue!(_selectedOption);
          } else {
            final address = widget.selectedAddress;
            final addressInfo = address != null
                ? AddressInfo(
                    name: address.name,
                    addressLine1: address.line1,
                    addressLine2: address.line2,
                    city: address.city,
                    state: address.state,
                    pincode: address.pincode,
                  )
                : const AddressInfo(
                    name: 'Pawan Kumar',
                    addressLine1: '8/41 Chitrakoot',
                    addressLine2: 'Near SBI Bank Vashali Nagar,',
                    city: 'Jaipur,',
                    state: 'Rajasthan',
                    pincode: '302021',
                  );

            // Navigate to Payment Details Screen with selected method and data
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PaymentDetailsScreen(
                  paymentMethod: _selectedOption.title,
                  shippingAddress: addressInfo,
                  billingAddress: addressInfo,
                  breakdown: PaymentBreakdown(
                    itemsPrice: widget.itemsPrice ?? 320.0,
                    postageAndPacking: widget.deliveryFee ?? 40.0,
                    totalBeforeTax: widget.itemsPrice ?? 320.0,
                    tax: 0.0,
                    total: widget.grandTotal ?? 330.0,
                  ),
                  productName: widget.productName,
                  quantity: widget.quantity,
                  selectedSize: widget.selectedSize,
                  imageAsset: widget.imageAsset,
                  imageUrl: widget.imageUrl,
                ),
              ),
            );
          }
        },
        child: const Text(
          'Continue',
          style: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
