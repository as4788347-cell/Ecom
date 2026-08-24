import 'package:flutter/material.dart';
import 'home_screen.dart';

/// Cancel / Return Order Screen matching the exact visual design.
/// Displays product summary, reason categories, selectable reason options,
/// and a final cancel/return action button.
class CancelOrderScreen extends StatefulWidget {
  final String title;
  final String productName;
  final String rating;
  final double price;
  final int quantity;
  final String selectedSize;
  final String? imageAsset;
  final String? imageUrl;
  final String statusSubtitle;

  const CancelOrderScreen({
    super.key,
    this.title = 'Cancel Order',
    this.productName = 'Crated hay t-shirt',
    this.rating = '4.5(Reviews)',
    this.price = 320.0,
    this.quantity = 1,
    this.selectedSize = '2XL',
    this.imageAsset = 'assets/images/product_tshirt.jpg',
    this.imageUrl =
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?q=80&w=600&auto=format&fit=crop',
    this.statusSubtitle = 'Cancel Order',
  });

  @override
  State<CancelOrderScreen> createState() => _CancelOrderScreenState();
}

class _CancelOrderScreenState extends State<CancelOrderScreen> {
  // Theme Colors
  static const Color _backgroundColor = Color(0xFFE5F4F1);
  static const Color _primaryDark = Color(0xFF182232);
  static const Color _textDark = Color(0xFF182232);
  static const Color _textSecondary = Color(0xFF64748B);
  static const Color _imageBackground = Color(0xFFBBE5EB);
  static const Color _maroonText = Color(0xFF7A2030);

  // List of cancellation / return reasons
  final List<String> _reasons = [
    'Order Place by Mistake',
    'Incorrect size or color ordered',
    'Found a better price elsewhere',
    'Delivery delay / arrived too late',
    'Changed my mind / Not needed',
  ];

  int _selectedReasonIndex = 0;
  bool _isReasonsExpanded = true;

  void _handleShare() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Order cancellation details shared!'),
        backgroundColor: const Color(0xFF0096A5),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleCancelOrder() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Confirm Cancellation',
          style: TextStyle(
            color: _textDark,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        content: Text(
          'Are you sure you want to cancel ${widget.productName} for reason:\n"${_reasons[_selectedReasonIndex]}"?',
          style: const TextStyle(color: _textSecondary, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('No, Keep Order', style: TextStyle(color: _textSecondary)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryDark,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${widget.productName} order cancelled successfully!'),
                  backgroundColor: _primaryDark,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  duration: const Duration(seconds: 3),
                ),
              );
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
                (route) => false,
              );
            },
            child: const Text('Confirm', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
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
            // 1. Top App Bar
            _buildTopAppBar(context),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

                    // 2. Product Summary Card
                    _buildProductCard(),

                    const SizedBox(height: 18),

                    // 3. Item: Cancel Order Section Title
                    _buildItemStatusHeader(),

                    const SizedBox(height: 14),

                    // 4. "Cancel Reasons" Header Bar
                    _buildReasonsHeaderBar(),

                    const SizedBox(height: 12),

                    // 5. Selectable Reason Options List
                    if (_isReasonsExpanded) _buildReasonsList(),

                    const SizedBox(height: 24),

                    // 6. Bottom "Cancel Order" Action Button inside scroll view
                    _buildCancelOrderButton(),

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

  /// Top App Bar
  Widget _buildTopAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Chevron Button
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
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _textDark,
              letterSpacing: -0.2,
            ),
          ),

          // Share / Forward Curved Icon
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

  /// White Product Card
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
          // Product Thumbnail
          Container(
            width: 104,
            height: 104,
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

          // Product Details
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
                const SizedBox(height: 4),

                // Price
                Text(
                  '₹ ${widget.price.toInt()}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: _textDark,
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
                const SizedBox(height: 2),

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

  /// Item: Cancel Order Header
  Widget _buildItemStatusHeader() {
    return Row(
      children: [
        const Text(
          'Item : ',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: _textDark,
          ),
        ),
        Text(
          widget.statusSubtitle,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: _maroonText,
          ),
        ),
      ],
    );
  }

  /// Dark Navy "Cancel Reasons" Header Bar with toggle chevron
  Widget _buildReasonsHeaderBar() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isReasonsExpanded = !_isReasonsExpanded;
        });
      },
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          color: _primaryDark,
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1F182232),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(width: 24), // Spacer for centering
            const Text(
              'Cancel Reasons',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.2,
              ),
            ),
            Icon(
              _isReasonsExpanded
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
              color: Colors.white,
              size: 26,
            ),
          ],
        ),
      ),
    );
  }

  /// Selectable Reason Option Cards
  Widget _buildReasonsList() {
    return Column(
      children: List.generate(_reasons.length, (index) {
        final reason = _reasons[index];
        final isSelected = _selectedReasonIndex == index;

        return Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedReasonIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: double.infinity,
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFD4EFE8) : const Color(0xFFF1F8F6),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? _primaryDark : const Color(0xFF1E293B),
                  width: isSelected ? 1.8 : 1.2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      reason,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                        color: _textDark,
                      ),
                    ),
                  ),
                  if (isSelected)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: _primaryDark,
                      size: 18,
                    ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  /// Bottom "Cancel Order" Full Width Button
  Widget _buildCancelOrderButton() {
    return GestureDetector(
      onTap: _handleCancelOrder,
      child: Container(
        width: double.infinity,
        height: 52,
        decoration: BoxDecoration(
          color: _primaryDark,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33182232),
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
    );
  }
}
