import 'package:flutter/material.dart';
import 'complet_account_detail.dart';
import 'delivery_date_screen.dart';
import 'home_screen.dart';
import 'login_option_screen.dart';
import 'payment_details_screen.dart';
import 'supplier_menu_screen.dart';

/// Account Screen displaying user profile details and settings / management options.
class AccountScreen extends StatefulWidget {
  final String userName;
  final String userEmail;

  const AccountScreen({
    super.key,
    this.userName = 'Aman Singh',
    this.userEmail = 'user1234@gmail.com',
  });

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  void _navigateToCart() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DeliveryDateScreen()),
    );
  }

  void _showHelpCenterSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFE6F2EF),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  '24x7 Help Center',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF182232),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'How can we help you today?',
              style: TextStyle(fontSize: 14, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(
                Icons.chat_outlined,
                color: Color(0xFF0096A5),
              ),
              title: const Text(
                'Chat with Support',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Average response time: 2 mins'),
              onTap: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Connecting to customer support...'),
                    backgroundColor: Color(0xFF0096A5),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.phone_outlined,
                color: Color(0xFF0096A5),
              ),
              title: const Text(
                'Call Us',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Toll Free: 1800-123-4567'),
              onTap: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Calling support: 1800-123-4567'),
                    backgroundColor: Color(0xFF182232),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showRatingDialog() {
    int selectedStars = 5;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('Rate Mini Meesho', textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Enjoying our app? Leave us a quick rating!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    onPressed: () {
                      setDialogState(() {
                        selectedStars = index + 1;
                      });
                    },
                    icon: Icon(
                      index < selectedStars
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: const Color(0xFFF59E0B),
                      size: 32,
                    ),
                  );
                }),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text(
                'Later',
                style: TextStyle(color: Color(0xFF64748B)),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Thank you for giving us $selectedStars stars!',
                    ),
                    backgroundColor: const Color(0xFF0096A5),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF182232),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _showSettingsSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFE6F2EF),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Settings',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF182232),
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(
                Icons.notifications_outlined,
                color: Color(0xFF182232),
              ),
              title: const Text('Push Notifications'),
              trailing: Switch(
                value: true,
                activeTrackColor: const Color(0xFFBCEAE7),
                activeThumbColor: const Color(0xFF0096A5),
                onChanged: (_) {},
              ),
            ),
            ListTile(
              leading: const Icon(Icons.lock_outline, color: Color(0xFF182232)),
              title: const Text('Change Password'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.pushNamed(context, '/create-password');
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Log Out',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginOptionScreen(),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6F2EF),
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar
            _buildTopBar(),

            // Scrollable Menu Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    // User Profile Info Card
                    _buildProfileCard(),

                    const SizedBox(height: 24),

                    // 1. Help Center Button
                    _buildHelpCenterButton(),

                    const SizedBox(height: 12),

                    // 2. Bank & UPI Details
                    _buildMenuButton(
                      title: 'Bank & UPI Details',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const CompleteAccountDetailsScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    // 3. Shared Products
                    _buildMenuButton(
                      title: 'Shared Products',
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                          (route) => false,
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    // 4. View Products
                    _buildMenuButton(
                      title: 'View Products',
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                          (route) => false,
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    // 5. Payments
                    _buildMenuButton(
                      title: 'Payments',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PaymentDetailsScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    // 6. Become a Supplier
                    _buildMenuButton(
                      title: 'Become a Supplier',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const CompleteAccountDetailsScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    // 6b. Supplier Dashboard (ATS Global Tech)
                    _buildMenuButton(
                      title: 'Supplier Panel (ATS Global Tech)',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SupplierMenuScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    // 7. Rate Us
                    _buildMenuButton(
                      title: 'Rate Us',
                      onTap: _showRatingDialog,
                    ),

                    const SizedBox(height: 12),

                    // 8. Settings
                    _buildMenuButton(
                      title: 'Settings',
                      onTap: _showSettingsSheet,
                    ),

                    const SizedBox(height: 12),

                    // 9. Legal and Policies
                    _buildMenuButton(
                      title: 'Legal and Policies',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Terms & Privacy Policy opened'),
                            backgroundColor: Color(0xFF182232),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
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
          // Back Button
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
            'Account',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF182232),
            ),
          ),

          // Cart Icon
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

  // --- Profile Card ---
  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFFD6EFEA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // ID Card Icon Avatar
          Container(
            width: 58,
            height: 52,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF182232), width: 1.8),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.person_outline_rounded,
                  size: 22,
                  color: Color(0xFF182232),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 3,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFF182232),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 3,
                        width: 14,
                        decoration: BoxDecoration(
                          color: const Color(0xFF182232),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // User Name & Email
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Name: ${widget.userName}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF182232),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.userEmail,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- 1. Help Center Button with Headphone Icon ---
  Widget _buildHelpCenterButton() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: _showHelpCenterSheet,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFE4F3F1).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF0096A5), width: 1.4),
          ),
          child: Row(
            children: const [
              Icon(
                Icons.headphones_outlined,
                color: Color(0xFF008D9B),
                size: 22,
              ),
              SizedBox(width: 14),
              Text(
                'Help Center',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF008D9B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- Generic Menu Button with Chevron Right ---
  Widget _buildMenuButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFE4F3F1).withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF0096A5), width: 1.4),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF008D9B),
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF008D9B),
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
