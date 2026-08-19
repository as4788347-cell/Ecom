import 'package:flutter/material.dart';
import 'cart_screen.dart';

/// Delivery Date & Pincode Check Screen
/// Displays estimated delivery check, dispatch timeline, and shopping feature badges.
class DeliveryDateScreen extends StatefulWidget {
  final String productName;
  final double price;
  final int quantity;
  final String selectedSize;
  final Color selectedColor;
  final String? imageAsset;
  final String? imageUrl;

  const DeliveryDateScreen({
    super.key,
    this.productName = 'Crated hay t-shirt',
    this.price = 320.0,
    this.quantity = 1,
    this.selectedSize = '2XL',
    this.selectedColor = const Color(0xFFA89F68),
    this.imageAsset = 'assets/images/product_tshirt.jpg',
    this.imageUrl =
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?q=80&w=600&auto=format&fit=crop',
  });

  @override
  State<DeliveryDateScreen> createState() => _DeliveryDateScreenState();
}

class _DeliveryDateScreenState extends State<DeliveryDateScreen> {
  final TextEditingController _pincodeController = TextEditingController();
  bool _isFavorite = false;
  String? _deliveryStatusMessage;
  bool _isPincodeValid = false;

  @override
  void dispose() {
    _pincodeController.dispose();
    super.dispose();
  }

  void _checkPincode() {
    final pincode = _pincodeController.text.trim();
    if (pincode.isEmpty) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a pincode'),
          backgroundColor: Color(0xFF182232),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(bottom: 85, left: 24, right: 24),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (pincode.length == 6 && int.tryParse(pincode) != null) {
      setState(() {
        _isPincodeValid = true;
        _deliveryStatusMessage = 'Delivery by Friday, 22 Aug | FREE Delivery';
      });
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text('Delivery available at this pincode!'),
            ],
          ),
          backgroundColor: Color(0xFF0096A5),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(bottom: 85, left: 24, right: 24),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      setState(() {
        _isPincodeValid = false;
        _deliveryStatusMessage = 'Please enter a valid 6-digit pincode.';
      });
    }
  }

  void _navigateToCart() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartScreen(
          productName: widget.productName,
          productPrice: widget.price,
          quantity: widget.quantity,
          selectedSize: widget.selectedSize,
          selectedColor: widget.selectedColor,
          imageAsset: widget.imageAsset,
          imageUrl: widget.imageUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = (widget.price * widget.quantity).toInt();

    return Scaffold(
      backgroundColor: const Color(0xFFE6F2EF),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 1. Top App Bar
            _buildTopBar(),

            // 2. Scrollable Body Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Section Heading
                    const Text(
                      'Check Delivery Date:',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF182232),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Pincode Input & Check Button Row
                    Row(
                      children: [
                        // Pincode Input Box
                        Expanded(
                          child: Container(
                            height: 48,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE4F0EE),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: const Color(0xFF94A3B8),
                                width: 1.2,
                              ),
                            ),
                            child: TextField(
                              controller: _pincodeController,
                              keyboardType: TextInputType.number,
                              maxLength: 6,
                              style: const TextStyle(
                                fontSize: 15,
                                color: Color(0xFF182232),
                                fontWeight: FontWeight.w500,
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Pincode',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF94A3B8),
                                ),
                                border: InputBorder.none,
                                counterText: '',
                                isDense: true,
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 14),
                              ),
                              onSubmitted: (_) => _checkPincode(),
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        // Check Button
                        GestureDetector(
                          onTap: _checkPincode,
                          child: Container(
                            height: 48,
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            decoration: BoxDecoration(
                              color: const Color(0xFF182232),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x20182232),
                                  blurRadius: 6,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                'Check',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Pincode Result Feedback
                    if (_deliveryStatusMessage != null) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            _isPincodeValid
                                ? Icons.check_circle
                                : Icons.error_outline,
                            size: 18,
                            color: _isPincodeValid
                                ? const Color(0xFF0096A5)
                                : Colors.red,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _deliveryStatusMessage!,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: _isPincodeValid
                                    ? const Color(0xFF006D77)
                                    : Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],

                    const SizedBox(height: 24),

                    // Delivery Timeline / Info Items
                    _buildInfoRow(
                      icon: Icons.local_shipping_outlined,
                      text: 'Enter pincode for Estimated delivery date',
                    ),

                    const SizedBox(height: 16),

                    _buildInfoRow(
                      icon: Icons.calendar_today_outlined,
                      text: 'Dispatch in 2 days',
                    ),

                    const SizedBox(height: 32),

                    // 3 Feature Cards (Low Price, COD, 7-days Return)
                    Row(
                      children: [
                        _buildFeatureCard(
                          icon: Icons.local_offer_rounded,
                          title: 'Low Price',
                        ),
                        const SizedBox(width: 14),
                        _buildFeatureCard(
                          icon: Icons.local_shipping_outlined,
                          title: 'COD',
                        ),
                        const SizedBox(width: 14),
                        _buildFeatureCard(
                          icon: Icons.replay_rounded,
                          title: '7 - days\nReturn',
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // 3. Bottom Sticky Bar (Price & Add to Cart)
            _buildBottomBar(totalPrice),
          ],
        ),
      ),
    );
  }

  // --- Top App Bar ---
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              Navigator.maybePop(context);
            },
            icon: const Icon(
              Icons.chevron_left_rounded,
              size: 36,
              color: Color(0xFF182232),
            ),
            splashRadius: 24,
          ),

          // Actions: Wishlist, Share, Cart
          Row(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        _isFavorite
                            ? 'Added to wishlist!'
                            : 'Removed from wishlist!',
                      ),
                      duration: const Duration(seconds: 1),
                      backgroundColor: const Color(0xFF182232),
                      behavior: SnackBarBehavior.floating,
                      margin: const EdgeInsets.only(bottom: 85, left: 24, right: 24),
                    ),
                  );
                },
                icon: Icon(
                  _isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 26,
                  color: _isFavorite
                      ? const Color(0xFFE11D48)
                      : const Color(0xFF182232),
                ),
                splashRadius: 22,
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Delivery details link shared!'),
                      duration: Duration(seconds: 1),
                      backgroundColor: Color(0xFF182232),
                      behavior: SnackBarBehavior.floating,
                      margin: EdgeInsets.only(bottom: 85, left: 24, right: 24),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.reply_outlined,
                  size: 26,
                  color: Color(0xFF182232),
                ),
                splashRadius: 22,
              ),
              IconButton(
                onPressed: _navigateToCart,
                icon: const Icon(
                  Icons.shopping_bag_outlined,
                  size: 26,
                  color: Color(0xFF182232),
                ),
                splashRadius: 22,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- Info Row (Icon Box + Text) ---
  Widget _buildInfoRow({
    required IconData icon,
    required String text,
  }) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFFD2EBE7),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            icon,
            size: 22,
            color: const Color(0xFF334155),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF475569),
            ),
          ),
        ),
      ],
    );
  }

  // --- Feature Card ---
  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
  }) {
    return Expanded(
      child: Container(
        height: 100,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFD2EBE7),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 28,
              color: const Color(0xFF334155),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Bottom Sticky Bar (Price & Add to Cart) ---
  Widget _buildBottomBar(int totalPrice) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF182232),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.only(
        left: 24.0,
        right: 20.0,
        top: 18.0,
        bottom: 24.0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Price
          Text(
            '₹ $totalPrice',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
          ),

          // Add To Cart Button
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  margin: const EdgeInsets.only(bottom: 85, left: 24, right: 24),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  content: Row(
                    children: [
                      const Icon(
                        Icons.check_circle_rounded,
                        color: Color(0xFF0096A5),
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Added ${widget.quantity} x ${widget.productName} to cart!',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  action: SnackBarAction(
                    label: 'VIEW CART',
                    textColor: const Color(0xFF7CCCD1),
                    onPressed: _navigateToCart,
                  ),
                  backgroundColor: const Color(0xFF182232),
                  duration: const Duration(milliseconds: 2000),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x26000000),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 20,
                    color: Color(0xFF182232),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Add To Cart',
                    style: TextStyle(
                      color: Color(0xFF182232),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
