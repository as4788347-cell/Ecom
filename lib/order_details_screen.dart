import 'package:flutter/material.dart';
import 'delivery_date_screen.dart';
import 'home_screen.dart';
import 'order_tracking_screen.dart';

/// Order Details Screen displaying placed order confirmation, product information,
/// shipping/delivery address, and cancel order action.
class OrderDetailsScreen extends StatefulWidget {
  final String productName;
  final String rating;
  final double price;
  final int quantity;
  final String selectedSize;
  final String customerName;
  final String address;
  final String phoneNumber;
  final String deliveryDate;
  final String? imageAsset;
  final String? imageUrl;

  const OrderDetailsScreen({
    super.key,
    this.productName = 'Crated hay t-shirt',
    this.rating = '4.5(Reviews)',
    this.price = 320.0,
    this.quantity = 1,
    this.selectedSize = '2XL',
    this.customerName = 'Pawan kumar',
    this.address = '8/41\nChitrakoot\nNear SBI Bank Vashali Nagar, Jaipur,',
    this.phoneNumber = '1234564321',
    this.deliveryDate = 'Wednesday, 28 December',
    this.imageAsset = 'assets/images/product_tshirt.jpg',
    this.imageUrl =
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?q=80&w=600&auto=format&fit=crop',
  });

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  void _navigateToCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DeliveryDateScreen()),
    );
  }

  void _showCancelOrderDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Cancel Order?',
          style: TextStyle(
            color: Color(0xFF182232),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          'Are you sure you want to cancel this order? This action cannot be undone.',
          style: TextStyle(color: Color(0xFF64748B)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'No, Keep Order',
              style: TextStyle(color: Color(0xFF64748B)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Order has been cancelled successfully.'),
                  backgroundColor: Color(0xFF182232),
                  duration: Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final formattedQuantity = widget.quantity < 10
        ? '0${widget.quantity}'
        : '${widget.quantity}';

    return Scaffold(
      backgroundColor: const Color(0xFFE6F2EF),
      body: SafeArea(
        child: Column(
          children: [
            // Top Custom App Bar
            _buildTopBar(),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    const SizedBox(height: 12),

                    // 1. Order Confirmation Status Card
                    _buildConfirmationCard(),

                    const SizedBox(height: 16),

                    // 2. Product Summary Card
                    _buildProductCard(formattedQuantity),

                    const SizedBox(height: 16),

                    // 3. Shipping & Estimated Delivery Card
                    _buildShippingCard(),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Bottom "Cancel Order" Button
            _buildCancelOrderButton(),
          ],
        ),
      ),
    );
  }

  // --- Top App Bar ---
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Arrow Button
          IconButton(
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              }
            },
            icon: const Icon(
              Icons.chevron_left_rounded,
              size: 36,
              color: Color(0xFF182232),
            ),
            splashRadius: 24,
          ),

          // Title
          const Text(
            'Order Details',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF182232),
            ),
          ),

          // Cart / Bag Icon
          IconButton(
            onPressed: _navigateToCart,
            icon: const Icon(
              Icons.shopping_bag_outlined,
              size: 26,
              color: Color(0xFF182232),
            ),
            splashRadius: 24,
          ),
        ],
      ),
    );
  }

  // --- 1. Order Confirmation Status Card ---
  Widget _buildConfirmationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        color: const Color(0xFFD6EFEA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Green Square Checkmark Box
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: const Color(0xFF2E7D32), width: 2.5),
            ),
            child: const Center(
              child: Icon(Icons.check, color: Color(0xFF2E7D32), size: 30),
            ),
          ),

          const SizedBox(height: 14),

          // "Order Placed, Thank You!"
          const Text(
            'Order Placed, Thank You!',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF182232),
            ),
          ),

          const SizedBox(height: 6),

          // Email confirmation note
          const Text(
            'Confirmation will be send to your email.',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  // --- 2. Product Summary Card ---
  Widget _buildProductCard(String formattedQuantity) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail Image Container
          Container(
            width: 100,
            height: 110,
            decoration: BoxDecoration(
              color: const Color(0xFFBBE5EB),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: widget.imageAsset != null
                  ? Image.asset(
                      widget.imageAsset!,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          Image.network(
                            widget.imageUrl ?? '',
                            fit: BoxFit.contain,
                            errorBuilder: (c, e, s) => const Icon(
                              Icons.image_outlined,
                              size: 40,
                              color: Color(0xFF64748B),
                            ),
                          ),
                    )
                  : Image.network(widget.imageUrl ?? '', fit: BoxFit.contain),
            ),
          ),

          const SizedBox(width: 16),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  widget.productName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF182232),
                  ),
                ),

                const SizedBox(height: 2),

                // Rating
                Text(
                  widget.rating,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 6),

                // Price
                Text(
                  '₹ ${widget.price.toInt()}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF182232),
                  ),
                ),

                const SizedBox(height: 6),

                // Quantity Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Quantity:',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF182232),
                      ),
                    ),
                    Text(
                      formattedQuantity,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF182232),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // Sizes Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Sizes:',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF182232),
                      ),
                    ),
                    Text(
                      widget.selectedSize,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF182232),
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

  // --- 3. Shipping & Estimated Delivery Card ---
  Widget _buildShippingCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFD6EFEA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Shipping Address
          Text(
            'Shipping to ${widget.customerName}, ${widget.address}',
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E293B),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'phone number: ${widget.phoneNumber}',
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E293B),
            ),
          ),

          const SizedBox(height: 16),

          // Estimated Delivery Row
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OrderTrackingScreen(),
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.deliveryDate,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF182232),
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Estimated delivery',
                      style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF182232),
                  size: 26,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Bottom "Cancel Order" Button ---
  Widget _buildCancelOrderButton() {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _showCancelOrderDialog,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF182232),
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x2A182232),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'Cancel Order',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
