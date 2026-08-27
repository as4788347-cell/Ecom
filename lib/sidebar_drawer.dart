import 'package:flutter/material.dart';
import 'complet_account_detail.dart';
import 'login_option_screen.dart';
import 'supplier_home_screen.dart';

/// App Sidebar Drawer matching the exact visual design.
/// Contains top shopping illustration, custom styled menu items:
/// (About App, Rate Us, Contact Us, Share with Friends, Supplier),
/// and a dark Log Out button at the bottom.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  // Drawer Theme Colors
  static const Color _drawerBackground = Color(0xFFD6EDE7);
  static const Color _cardBackground = Color(0xFFCEECE6);
  static const Color _cardBorder = Color(0xFF0096A5);
  static const Color _primaryDark = Color(0xFF182232);
  static const Color _textDark = Color(0xFF182232);

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: const [
            Icon(Icons.info_outline, color: Color(0xFF0096A5)),
            SizedBox(width: 8),
            Text(
              'About Mini Meesho',
              style: TextStyle(
                color: _textDark,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Mini Meesho - Fashion & Lifestyle',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: _textDark),
            ),
            SizedBox(height: 6),
            Text(
              'Version 1.0.0\n\nYour one-stop destination for trending fashion, apparel, and lifestyle products at unbeatable prices.',
              style: TextStyle(color: Color(0xFF64748B), fontSize: 13, height: 1.4),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close', style: TextStyle(color: Color(0xFF0096A5), fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showRateUsDialog(BuildContext context) {
    int rating = 5;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text(
            'Rate Us',
            style: TextStyle(
              color: _textDark,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'How is your shopping experience?',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      index < rating ? Icons.star_rounded : Icons.star_outline_rounded,
                      color: const Color(0xFFF59E0B),
                      size: 32,
                    ),
                    onPressed: () {
                      setDialogState(() {
                        rating = index + 1;
                      });
                    },
                  );
                }),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Color(0xFF64748B))),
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
                  const SnackBar(
                    content: Text('Thank you for your valuable feedback!'),
                    backgroundColor: Color(0xFF0096A5),
                    behavior: SnackBarBehavior.floating,
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  void _showContactUsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: const [
            Icon(Icons.phone_in_talk_outlined, color: Color(0xFF0096A5)),
            SizedBox(width: 8),
            Text(
              'Contact Us',
              style: TextStyle(
                color: _textDark,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Customer Support:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: _textDark),
            ),
            SizedBox(height: 6),
            Text('• Email: support@minimeesho.com', style: TextStyle(color: Color(0xFF64748B), fontSize: 13)),
            SizedBox(height: 4),
            Text('• Helpline: +91 1800-123-4567', style: TextStyle(color: Color(0xFF64748B), fontSize: 13)),
            SizedBox(height: 4),
            Text('• Available: Mon - Sat (9:00 AM - 7:00 PM)', style: TextStyle(color: Color(0xFF64748B), fontSize: 13)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close', style: TextStyle(color: Color(0xFF0096A5), fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _handleShare(BuildContext context) {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('App share link copied to clipboard!'),
        backgroundColor: Color(0xFF0096A5),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showSupplierDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: const [
            Icon(Icons.storefront_outlined, color: Color(0xFF0096A5)),
            SizedBox(width: 8),
            Text(
              'Become a Supplier',
              style: TextStyle(
                color: _textDark,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        content: const Text(
          'Sell your products to millions of customers across India with 0% commission.\n\nGrow your business with Mini Meesho Supplier Hub.',
          style: TextStyle(color: Color(0xFF64748B), fontSize: 13.5, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CompleteAccountDetailsScreen(),
                ),
              );
            },
            child: const Text('Register New', style: TextStyle(color: Color(0xFF64748B))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryDark,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SupplierHomeScreen(),
                ),
              );
            },
            child: const Text('Seller Dashboard'),
          ),
        ],
      ),
    );
  }

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Log Out',
          style: TextStyle(
            color: _textDark,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        content: const Text(
          'Are you sure you want to log out of your account?',
          style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Color(0xFF64748B))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryDark,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginOptionScreen()),
                (route) => false,
              );
            },
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final drawerWidth = MediaQuery.of(context).size.width * 0.72;

    return Drawer(
      width: drawerWidth.clamp(260.0, 320.0),
      backgroundColor: _drawerBackground,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Illustration Header
              _buildTopIllustration(),

              const SizedBox(height: 20),

              // 2. Navigation Menu Items List
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      _buildDrawerItem(
                        icon: Icons.info_outline_rounded,
                        title: 'About App',
                        onTap: () => _showAboutDialog(context),
                      ),
                      const SizedBox(height: 12),
                      _buildDrawerItem(
                        icon: Icons.rate_review_outlined,
                        title: 'Rate Us',
                        onTap: () => _showRateUsDialog(context),
                      ),
                      const SizedBox(height: 12),
                      _buildDrawerItem(
                        icon: Icons.phone_in_talk_outlined,
                        title: 'Contact Us',
                        onTap: () => _showContactUsDialog(context),
                      ),
                      const SizedBox(height: 12),
                      _buildDrawerItem(
                        icon: Icons.reply_rounded,
                        title: 'Share with Friends',
                        isFlipIcon: true,
                        onTap: () => _handleShare(context),
                      ),
                      const SizedBox(height: 12),
                      _buildDrawerItem(
                        icon: Icons.storefront_outlined,
                        title: 'Supplier',
                        onTap: () => _showSupplierDialog(context),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 3. Dark Navy "Log Out" Button
              _buildLogoutButton(context),
            ],
          ),
        ),
      ),
    );
  }

  /// Top Shopping Illustration Header
  Widget _buildTopIllustration() {
    return Center(
      child: Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            'assets/images/sidebar_illustration.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => _buildFallbackIllustration(),
          ),
        ),
      ),
    );
  }

  /// Fallback graphic illustration if offline
  Widget _buildFallbackIllustration() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFCEECE6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_bag_rounded,
                size: 38,
                color: Color(0xFF0096A5),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Mini Meesho',
              style: TextStyle(
                color: _textDark,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable Navigation Item matching the light blue outlined card design
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isFlipIcon = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        decoration: BoxDecoration(
          color: _cardBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _cardBorder.withValues(alpha: 0.5),
            width: 1.2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            if (isFlipIcon)
              Transform.flip(
                flipX: true,
                child: Icon(icon, size: 22, color: _textDark),
              )
            else
              Icon(icon, size: 22, color: _textDark),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                  letterSpacing: 0.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Dark Navy Log Out Button
  Widget _buildLogoutButton(BuildContext context) {
    return GestureDetector(
      onTap: () => _handleLogout(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10.0),
        decoration: BoxDecoration(
          color: _primaryDark,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33182232),
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(
              Icons.logout_rounded,
              color: Colors.white,
              size: 20,
            ),
            SizedBox(width: 10),
            Text(
              'Log Out',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
