import 'package:flutter/material.dart';
import 'cancel_order_screen.dart';
import 'home_screen.dart';

/// Delivery Details Screen shown after an order has been successfully delivered.
/// Displays delivery confirmation status, product card summary, delivered date,
/// and a return product action.
class DeliveryDetailsScreen extends StatefulWidget {
  final String productName;
  final String rating;
  final double price;
  final int quantity;
  final String selectedSize;
  final String deliveredDate;
  final String? imageAsset;
  final String? imageUrl;

  const DeliveryDetailsScreen({
    super.key,
    this.productName = 'Crated hay t-shirt',
    this.rating = '4.5(Reviews)',
    this.price = 320.0,
    this.quantity = 1,
    this.selectedSize = '2XL',
    this.deliveredDate = 'Wednesday, 28 December, 2023',
    this.imageAsset = 'assets/images/product_tshirt.jpg',
    this.imageUrl =
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?q=80&w=600&auto=format&fit=crop',
  });

  @override
  State<DeliveryDetailsScreen> createState() => _DeliveryDetailsScreenState();
}

class _DeliveryDetailsScreenState extends State<DeliveryDetailsScreen> {
  // Theme Colors matching the visual design
  static const Color _backgroundColor = Color(0xFFE5F4F1);
  static const Color _primaryDark = Color(0xFF182232);
  static const Color _textDark = Color(0xFF182232);
  static const Color _textSecondary = Color(0xFF64748B);
  static const Color _deliveredGreen = Color(0xFF168038);
  static const Color _imageBackground = Color(0xFFBBE5EB);

  /// Handle Share action
  void _handleShare() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Delivery details copied to clipboard!'),
        backgroundColor: const Color(0xFF0096A5),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Handle Return Product action
  void _handleReturnProduct() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CancelOrderScreen(
          title: 'Return Product',
          productName: widget.productName,
          rating: widget.rating,
          price: widget.price,
          quantity: widget.quantity,
          selectedSize: widget.selectedSize,
          imageAsset: widget.imageAsset,
          imageUrl: widget.imageUrl,
          statusSubtitle: 'Return Product',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar
            _buildTopAppBar(context),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // 1. Center Checkmark Badge & Delivery Success Title
                    _buildDeliveredHeader(),

                    const SizedBox(height: 28),

                    // 2. Product Summary Card
                    _buildProductCard(),

                    const SizedBox(height: 20),

                    // 3. Item Delivered Date Info
                    _buildDeliveredDateSection(),

                    const SizedBox(height: 28),

                    // 4. Bottom "Return Product" Action Button inside scroll view
                    _buildReturnButton(),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Top App Bar with back navigation, title, and forward/share icon
  Widget _buildTopAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button
          GestureDetector(
            onTap: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
                );
              }
            },
            child: Container(
              padding: const EdgeInsets.all(4),
              color: Colors.transparent,
              child: const Icon(
                Icons.chevron_left_rounded,
                size: 34,
                color: _textDark,
              ),
            ),
          ),

          // Title
          const Text(
            'Delivery Details',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _textDark,
              letterSpacing: -0.2,
            ),
          ),

          // Share / Forward Action
          GestureDetector(
            onTap: _handleShare,
            child: Container(
              padding: const EdgeInsets.all(4),
              color: Colors.transparent,
              child: Transform.flip(
                flipX: true,
                child: const Icon(
                  Icons.reply_rounded,
                  size: 26,
                  color: _textDark,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Delivered Status Checkmark and Header Text
  Widget _buildDeliveredHeader() {
    return Center(
      child: Column(
        children: [
          // Green Square with Checkmark
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                color: _deliveredGreen,
                width: 3.5,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Center(
              child: Icon(
                Icons.check,
                color: _deliveredGreen,
                size: 36,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Delivered Confirmation Text
          const Text(
            'Item Delivered, Thank You!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _textDark,
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }

  /// White Product Card containing Thumbnail, Title, Price, Quantity, and Sizes
  Widget _buildProductCard() {
    final formattedQty = widget.quantity < 10
        ? '0${widget.quantity}'
        : '${widget.quantity}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Product Thumbnail Container
          Container(
            width: 108,
            height: 108,
            decoration: BoxDecoration(
              color: _imageBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: widget.imageAsset != null
                  ? Image.asset(
                      widget.imageAsset!,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildNetworkImage(),
                    )
                  : _buildNetworkImage(),
            ),
          ),
          const SizedBox(width: 14),

          // Product Details Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  widget.productName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
                const SizedBox(height: 2),

                // Rating
                Text(
                  widget.rating,
                  style: const TextStyle(
                    fontSize: 12,
                    color: _textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 6),

                // Price
                Text(
                  '₹ ${widget.price.toInt()}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: _textDark,
                  ),
                ),
                const SizedBox(height: 8),

                // Quantity Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Quantity:',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    Text(
                      formattedQty,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),

                // Sizes Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Sizes:',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    Text(
                      widget.selectedSize,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Network Image helper
  Widget _buildNetworkImage() {
    return Image.network(
      widget.imageUrl ?? '',
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => const Icon(
        Icons.shopping_bag_outlined,
        size: 48,
        color: _textSecondary,
      ),
    );
  }

  /// Item Delivered Date Section
  Widget _buildDeliveredDateSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Item Delivered:',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: _textDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          widget.deliveredDate,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: _deliveredGreen,
          ),
        ),
      ],
    );
  }

  /// Bottom "Return Product" Full Width Action Button
  Widget _buildReturnButton() {
    return GestureDetector(
      onTap: _handleReturnProduct,
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: _primaryDark,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33182232),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              SizedBox(width: 24), // Spacer for centering text
              Text(
                'Return Product',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.white,
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
