import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'delivery_date_screen.dart';
import 'home_screen.dart';

/// Product Detail Screen showcasing product images, rating, quantity stepper,
/// color/size variation selectors, industry attributes, delivery check option,
/// and sticky add-to-cart bottom bar.
class ProductDetailScreen extends StatefulWidget {
  final String productName;
  final String rating;
  final double price;
  final String? imageAsset;
  final String? imageUrl;

  const ProductDetailScreen({
    super.key,
    this.productName = 'Crated hay t-shirt',
    this.rating = '4.5(Reviews)',
    this.price = 320.0,
    this.imageAsset = 'assets/images/product_tshirt.jpg',
    this.imageUrl =
        'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?q=80&w=600&auto=format&fit=crop',
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _currentImageIndex = 0;
  int _quantity = 1;
  int _selectedColorIndex = 0;
  int _selectedSizeIndex = 5; // Default "2XL" matching mockup
  bool _isFavorite = false;

  final PageController _pageController = PageController();

  final List<Color> _colors = const [
    Color(0xFFA89F68), // Khaki / Olive
    Color(0xFF008D9B), // Teal
    Color(0xFF5E2B38), // Burgundy / Maroon
    Color(0xFFB3E0E5), // Light Sky Blue
    Color(0xFFF19E92), // Coral / Salmon
    Color(0xFF111111), // Black
  ];

  final List<String> _sizes = const ['XS', 'S', 'M', 'L', 'XL', '2XL'];

  final List<String> _galleryImages = [
    'assets/images/product_tshirt.jpg',
    'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?q=80&w=600&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?q=80&w=600&auto=format&fit=crop',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  void _navigateToDelivery() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DeliveryDateScreen(
          productName: widget.productName,
          price: widget.price,
          quantity: _quantity,
          selectedSize: _sizes[_selectedSizeIndex],
          selectedColor: _colors[_selectedColorIndex],
          imageAsset: widget.imageAsset,
          imageUrl: widget.imageUrl,
        ),
      ),
    );
  }

  void _navigateToCart() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartScreen(
          productName: widget.productName,
          productPrice: widget.price,
          quantity: _quantity,
          selectedSize: _sizes[_selectedSizeIndex],
          selectedColor: _colors[_selectedColorIndex],
          imageAsset: widget.imageAsset,
          imageUrl: widget.imageUrl,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6F2EF),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top Navigation Bar
            _buildTopBar(),

            // Scrollable Body Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),

                    // Product Image Slider with "1/3" Indicator
                    _buildImageGallery(),

                    const SizedBox(height: 20),

                    // Title, Rating and Stepper [- 1 +]
                    _buildTitleAndStepper(),

                    const SizedBox(height: 16),

                    // Subtle Divider
                    const Divider(
                      color: Color(0xFFD5E4E1),
                      thickness: 1.2,
                      height: 1,
                    ),

                    const SizedBox(height: 16),

                    // Variations Section (Colors & Sizes)
                    _buildVariationsSection(),

                    const SizedBox(height: 24),

                    // Product Attributes Section
                    _buildProductAttributesSection(),

                    const SizedBox(height: 20),

                    // Delivery Option Banner
                    GestureDetector(
                      onTap: _navigateToDelivery,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD3EBE7),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFF94A3B8).withValues(alpha: 0.5),
                          ),
                        ),
                        child: Row(
                          children: const [
                            Icon(
                              Icons.local_shipping_outlined,
                              color: Color(0xFF182232),
                              size: 22,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Check Delivery Date & Pincode',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF182232),
                                ),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: Color(0xFF182232),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Bottom Sticky Bar (Price & Add to Cart)
            _buildBottomBar(),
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
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(),
                  ),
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
                      content: Text('Product link copied to share!'),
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

  // --- Product Image Gallery with Badge Indicator ---
  Widget _buildImageGallery() {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        color: const Color(0xFFBBE5EB),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          // Swipeable Image Carousel
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: PageView.builder(
              controller: _pageController,
              itemCount: _galleryImages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentImageIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final imagePath = _galleryImages[index];
                if (imagePath.startsWith('assets/')) {
                  return Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.network(
                        widget.imageUrl ?? '',
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(
                          child: Icon(
                            Icons.image_outlined,
                            size: 64,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      );
                    },
                  );
                } else {
                  return Image.network(
                    imagePath,
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        size: 64,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  );
                }
              },
            ),
          ),

          // "1/3" Badge Indicator
          Positioned(
            bottom: 14,
            right: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF5B9DA0).withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${_currentImageIndex + 1}/${_galleryImages.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Title, Rating & Stepper Row ---
  Widget _buildTitleAndStepper() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Title & Rating
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.productName,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF182232),
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.rating,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),

        // Stepper Quantity Selector [- 1 +]
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Minus Button
            InkWell(
              onTap: _decrementQuantity,
              borderRadius: BorderRadius.circular(6),
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFF0096A5),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Icon(Icons.remove, size: 18, color: Colors.white),
                ),
              ),
            ),

            // Quantity Counter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                '$_quantity',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF182232),
                ),
              ),
            ),

            // Plus Button
            InkWell(
              onTap: _incrementQuantity,
              borderRadius: BorderRadius.circular(6),
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFF0096A5),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Center(
                  child: Icon(Icons.add, size: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // --- Variations Section (Colors & Sizes) ---
  Widget _buildVariationsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Variations',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF182232),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Total options: 6 color, 6 size.',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 14),

        // Color Row
        Row(
          children: [
            const SizedBox(
              width: 54,
              child: Text(
                'Color:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF182232),
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: List.generate(_colors.length, (index) {
                  final isSelected = _selectedColorIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedColorIndex = index;
                      });
                    },
                    child: Container(
                      width: 28,
                      height: 28,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: _colors[index],
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF182232)
                              : Colors.transparent,
                          width: isSelected ? 2.0 : 0,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: _colors[index].withValues(alpha: 0.4),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      child: isSelected
                          ? Icon(
                              Icons.check,
                              size: 16,
                              color: _colors[index].computeLuminance() > 0.5
                                  ? Colors.black
                                  : Colors.white,
                            )
                          : null,
                    ),
                  );
                }),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Size Row
        Row(
          children: [
            const SizedBox(
              width: 54,
              child: Text(
                'Size:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF182232),
                ),
              ),
            ),
            Expanded(
              child: Row(
                children: List.generate(_sizes.length, (index) {
                  final isSelected = _selectedSizeIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedSizeIndex = index;
                      });
                    },
                    child: Container(
                      width: 32,
                      height: 28,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFBCEAE7)
                            : const Color(0xFFD4ECE8).withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF0096A5)
                              : const Color(0xFFBEDBD7),
                          width: isSelected ? 1.5 : 1.0,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          _sizes[index],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? const Color(0xFF006D77)
                                : const Color(0xFF182232),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // --- Product Attributes Section ---
  Widget _buildProductAttributesSection() {
    final formattedQuantity = _quantity < 10 ? '0$_quantity' : '$_quantity';
    final selectedSizeName = _sizes[_selectedSizeIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Product Attributes',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF182232),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Industry-specific attributes:',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 12),

        // Attribute 1: Material
        _buildAttributeTile(label: 'Material:', value: 'Polyester / Cotton'),
        const SizedBox(height: 8),

        // Attribute 2: Quantity
        _buildAttributeTile(label: 'Quantity:', value: formattedQuantity),
        const SizedBox(height: 8),

        // Attribute 3: Sizes
        _buildAttributeTile(label: 'Sizes:', value: selectedSizeName),
      ],
    );
  }

  Widget _buildAttributeTile({required String label, required String value}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE4F0EE),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: const Color(0xFF94A3B8).withValues(alpha: 0.8),
          width: 1.2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.bold,
              color: Color(0xFF182232),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.bold,
              color: Color(0xFF182232),
            ),
          ),
        ],
      ),
    );
  }

  // --- Bottom Sticky Bar (Price & Add to Cart) ---
  Widget _buildBottomBar() {
    final totalPrice = (widget.price * _quantity).toInt();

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
                          'Added to cart!',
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
