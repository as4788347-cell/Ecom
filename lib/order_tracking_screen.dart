import 'package:flutter/material.dart';
import 'delivery_details_screen.dart';

/// Data model representing a delivery tracking stage.
class TrackingStep {
  final String title;
  final bool isCompleted;

  const TrackingStep({
    required this.title,
    required this.isCompleted,
  });
}

/// Order Tracking Screen displaying the delivery progress timeline.
class OrderTrackingScreen extends StatefulWidget {
  final String estimatedDeliveryTitle;
  final List<TrackingStep>? steps;
  final VoidCallback? onBackTap;

  const OrderTrackingScreen({
    super.key,
    this.estimatedDeliveryTitle = 'Estimated Delivery',
    this.steps,
    this.onBackTap,
  });

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  int _selectedBottomNavIndex = 0;

  // Custom colors matching the design precisely
  static const Color _backgroundColor = Color(0xFFD6EDE7);
  static const Color _textDark = Color(0xFF1E293B);
  static const Color _primaryDark = Color(0xFF182232);
  static const Color _lineColor = Color(0xFF64748B);

  List<TrackingStep> get _defaultSteps => [
        const TrackingStep(
          title: "Order Confirmed Mon, 26th Dec '22",
          isCompleted: true,
        ),
        const TrackingStep(
          title: "Shipped Fri, 26th Dec '22",
          isCompleted: false,
        ),
        const TrackingStep(
          title: "Out For Delivery Fri, 26th Dec '22",
          isCompleted: false,
        ),
        const TrackingStep(
          title: "Delivered Fri, 26th Dec '22",
          isCompleted: false,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final trackingSteps = widget.steps ?? _defaultSteps;

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top Header & Timeline Content
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Top Header
                    _buildHeader(context),
                    const SizedBox(height: 28.0),

                    // 2. Sub-heading
                    Text(
                      widget.estimatedDeliveryTitle,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.w700,
                        color: _textDark,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 36.0),

                    // 3. Vertical Delivery Stepper Timeline
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            _buildTimeline(trackingSteps),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _primaryDark,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const DeliveryDetailsScreen(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'View Delivery Details',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 4. Dark Bottom Navigation Bar
            _buildBottomNavigationBar(),
          ],
        ),
      ),
    );
  }

  /// Top app bar with back navigation and screen title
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
          tooltip: 'Back',
        ),
        const SizedBox(width: 14.0),
        const Text(
          'Order Details',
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

  /// Vertical timeline builder
  Widget _buildTimeline(List<TrackingStep> steps) {
    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isLast = index == steps.length - 1;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Indicator & Vertical Line
              SizedBox(
                width: 32.0,
                child: Column(
                  children: [
                    // Status Checkbox Node Box
                    _buildStatusIcon(step.isCompleted),

                    // Connecting Vertical Line
                    if (!isLast)
                      Expanded(
                        child: Container(
                          width: 1.5,
                          color: _lineColor,
                          margin: const EdgeInsets.symmetric(vertical: 4.0),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 16.0),

              // Step Title Description
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 2.0,
                    bottom: isLast ? 0.0 : 44.0,
                  ),
                  child: Text(
                    step.title,
                    style: const TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                      color: _textDark,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  /// Node indicator box (Filled checkmark if completed, hollow rounded square if pending)
  Widget _buildStatusIcon(bool isCompleted) {
    if (isCompleted) {
      return Container(
        width: 22.0,
        height: 22.0,
        decoration: BoxDecoration(
          color: _primaryDark,
          borderRadius: BorderRadius.circular(6.0),
        ),
        child: const Icon(
          Icons.check,
          color: Colors.white,
          size: 16.0,
        ),
      );
    }

    return Container(
      width: 22.0,
      height: 22.0,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(6.0),
        border: Border.all(
          color: _textDark,
          width: 1.8,
        ),
      ),
    );
  }

  /// Bottom Dark Navigation Bar matching the app theme
  Widget _buildBottomNavigationBar() {
    return Container(
      width: double.infinity,
      height: 68.0,
      color: _primaryDark,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 1. Home Tab (Active)
            _buildNavItem(
              index: 0,
              icon: Icons.home_outlined,
              label: 'Home',
              isActive: _selectedBottomNavIndex == 0,
            ),

            // 2. Search
            _buildNavIconOnly(index: 1, icon: Icons.search_rounded),

            // 3. Messages / Chat
            _buildNavIconOnly(index: 2, icon: Icons.chat_bubble_outline_rounded),

            // 4. Wishlist
            _buildNavIconOnly(index: 3, icon: Icons.favorite_border_rounded),

            // 5. Profile
            _buildNavIconOnly(index: 4, icon: Icons.person_outline_rounded),
          ],
        ),
      ),
    );
  }

  /// Nav item with pill background when selected
  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedBottomNavIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(20.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: isActive ? const Color(0x14FFFFFF) : Colors.transparent,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 22.0),
            if (isActive) ...[
              const SizedBox(width: 6.0),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13.0,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Nav item icon-only
  Widget _buildNavIconOnly({required int index, required IconData icon}) {
    final isSelected = _selectedBottomNavIndex == index;
    return IconButton(
      icon: Icon(
        icon,
        color: isSelected ? Colors.white : const Color(0xFF94A3B8),
        size: 24.0,
      ),
      onPressed: () {
        setState(() {
          _selectedBottomNavIndex = index;
        });
      },
    );
  }
}
