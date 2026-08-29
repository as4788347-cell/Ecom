import 'package:flutter/material.dart';

/// Model representing a comprehensive legal policy document
class PolicyDocument {
  final String title;
  final String category;
  final IconData icon;
  final String summary;
  final String lastUpdated;
  final List<Map<String, String>> sections;

  const PolicyDocument({
    required this.title,
    required this.category,
    required this.icon,
    required this.summary,
    required this.lastUpdated,
    required this.sections,
  });
}

/// Comprehensive Legal & Policies Screen for both Buyers and Sellers
class LegalPoliciesScreen extends StatefulWidget {
  const LegalPoliciesScreen({super.key});

  @override
  State<LegalPoliciesScreen> createState() => _LegalPoliciesScreenState();
}

class _LegalPoliciesScreenState extends State<LegalPoliciesScreen> {
  static const Color _backgroundColor = Color(0xFFE6F2EF);
  static const Color _primaryDark = Color(0xFF182232);
  static const Color _accentTeal = Color(0xFF0096A5);

  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _searchQuery = '';

  final List<String> _categories = const [
    'All',
    'Consumer',
    'Seller',
    'Security',
  ];

  final List<PolicyDocument> _policies = const [
    PolicyDocument(
      title: 'Terms of Service & User Agreement',
      category: 'Consumer',
      icon: Icons.gavel_rounded,
      summary: 'Governs the terms of using our e-commerce platform, user obligations, account registration, and dispute resolution.',
      lastUpdated: 'August 2026',
      sections: [
        {
          'heading': '1. Acceptance of Terms',
          'content': 'By accessing or using the Mini Meesho application and related services, you agree to be bound by these Terms of Service. If you do not agree with any part of these terms, you may discontinue use immediately.'
        },
        {
          'heading': '2. User Accounts & Security',
          'content': 'Users are responsible for maintaining the confidentiality of their credentials and OTPs. Any actions performed through your authenticated account are deemed to be authorized by you.'
        },
        {
          'heading': '3. Order Placement & Acceptance',
          'content': 'Placement of an order constitutes an offer to purchase. We reserve the right to verify details, pincode serviceability, and inventory before accepting any order.'
        },
      ],
    ),
    PolicyDocument(
      title: 'Privacy Policy & Personal Data Protection',
      category: 'Security',
      icon: Icons.privacy_tip_outlined,
      summary: 'Explains how your personal data, delivery addresses, and payment information are collected, processed, and safeguarded.',
      lastUpdated: 'August 2026',
      sections: [
        {
          'heading': '1. Information We Collect',
          'content': 'We collect your name, phone number, shipping address, and transaction logs strictly to fulfill orders, prevent fraud, and enhance customer support experiences.'
        },
        {
          'heading': '2. Data Protection Standards',
          'content': 'All communications and payment credentials are encrypted using industry-standard SSL/TLS protocols. We never sell your personal information to third-party advertisers.'
        },
        {
          'heading': '3. User Rights & Deletion',
          'content': 'You have the right to inspect, update, or request the deletion of your account and personal data by contacting our Privacy Desk.'
        },
      ],
    ),
    PolicyDocument(
      title: 'Return, Refund & Cancellation Policy',
      category: 'Consumer',
      icon: Icons.assignment_return_outlined,
      summary: 'Guidelines on 7-day hassle-free returns, eligible product conditions, instant refunds, and reverse courier pickups.',
      lastUpdated: 'July 2026',
      sections: [
        {
          'heading': '1. Return Window',
          'content': 'Customers may initiate a return or exchange request within 7 calendar days of confirmed item delivery, provided the item is unworn, unwashed, and retains original tags.'
        },
        {
          'heading': '2. Reverse Pickup',
          'content': 'Our logistics partner will attempt reverse pickup from your registered address within 48 to 72 hours of return acceptance.'
        },
        {
          'heading': '3. Refund Timeline',
          'content': 'Refunds are automatically initiated once the seller receives and inspects the return parcel. Funds reflect in your original payment mode or UPI ID within 24-48 business hours.'
        },
      ],
    ),
    PolicyDocument(
      title: 'Shipping, Tracking & Delivery Policy',
      category: 'Consumer',
      icon: Icons.local_shipping_outlined,
      summary: 'Timelines, courier partners, shipping charges, pincode serviceability, and doorstep delivery protocols.',
      lastUpdated: 'August 2026',
      sections: [
        {
          'heading': '1. Delivery Estimates',
          'content': 'Orders are typically dispatched within 24 hours of confirmation. Standard delivery takes 3 to 5 business days depending on customer pincode and region.'
        },
        {
          'heading': '2. Order Tracking',
          'content': 'Live tracking numbers (AWB) and delivery milestones are shared via SMS, WhatsApp notifications, and within the app under the Order Tracking tab.'
        },
        {
          'heading': '3. Undelivered Shipments',
          'content': 'If the delivery partner is unable to contact you after 3 attempts, the shipment will be marked Return to Origin (RTO) and a full refund will be processed.'
        },
      ],
    ),
    PolicyDocument(
      title: 'Anti-Phishing & Fraud Prevention Guidelines',
      category: 'Security',
      icon: Icons.security_rounded,
      summary: 'Official security advice to identify fraudulent callers, unverified lottery links, and phishing attempts claiming to represent our brand.',
      lastUpdated: 'August 2026',
      sections: [
        {
          'heading': '1. Zero Tolerance for Fraud',
          'content': 'Mini Meesho representatives will NEVER ask you for your UPI PIN, banking passwords, OTP, or CVV numbers over call, email, or WhatsApp.'
        },
        {
          'heading': '2. Verified Channels Only',
          'content': 'Official communications are only transmitted via verified WhatsApp business accounts (green tick) and official email domains (@minimeesho.com).'
        },
        {
          'heading': '3. Reporting Suspicious Activity',
          'content': 'If you receive suspicious communication regarding prizes or lottery cash, report it immediately to phishing-report@minimeesho.com.'
        },
      ],
    ),
    PolicyDocument(
      title: 'Intellectual Property & Brand Protection',
      category: 'Seller',
      icon: Icons.copyright_rounded,
      summary: 'Prohibition of counterfeit goods, unauthorized trademark usage, design plagiarism, and copyright infringement reporting.',
      lastUpdated: 'June 2026',
      sections: [
        {
          'heading': '1. Genuine Merchandise Rule',
          'content': 'All sellers must upload original product photographs and authentic goods. Selling replicas, first copies, or counterfeit products results in immediate merchant suspension.'
        },
        {
          'heading': '2. Trademark Compliance',
          'content': 'Suppliers may not use registered brand names in product titles or descriptions without valid brand authorization certificates.'
        },
        {
          'heading': '3. Takedown Requests',
          'content': 'Brand owners may submit notice and takedown requests under our IP Protection program with proof of copyright/trademark ownership.'
        },
      ],
    ),
    PolicyDocument(
      title: 'Supplier Marketplace Code of Conduct',
      category: 'Seller',
      icon: Icons.storefront_outlined,
      summary: 'Operational obligations, SLA dispatch times, packaging guidelines, payout schedules, and seller penalties.',
      lastUpdated: 'August 2026',
      sections: [
        {
          'heading': '1. Dispatch SLA',
          'content': 'Sellers must pack and mark orders "Ready to Ship" within 24 hours of order receipt. Dispatch delays incur fulfillment score deductions.'
        },
        {
          'heading': '2. Packaging Standards',
          'content': 'Merchants are required to use tamper-evident packaging and attach verified shipping labels with readable barcodes.'
        },
        {
          'heading': '3. Payments & Settlements',
          'content': 'Weekly payment cycles settle dues on every Friday directly to the verified bank account or IFSC registered during onboarding.'
        },
      ],
    ),
    PolicyDocument(
      title: 'Grievance Redressal & Nodal Officer Details',
      category: 'Security',
      icon: Icons.contact_support_outlined,
      summary: 'Statutory compliance details for escalating unresolved consumer disputes to the designated grievance officer.',
      lastUpdated: 'August 2026',
      sections: [
        {
          'heading': '1. Grievance Officer',
          'content': 'Name: Rajesh V. Sharma\nDesignation: Nodal Grievance Redressal Officer\nEmail: grievance-officer@minimeesho.com\nAddress: ATS Global Tech Tower, Bengaluru, Karnataka, India - 560103'
        },
        {
          'heading': '2. Escalation Mechanism',
          'content': 'Grievances raised through our official portal are acknowledged within 48 hours and resolved within 15 business days as per Information Technology Rules.'
        },
      ],
    ),
  ];

  List<PolicyDocument> get _filteredPolicies {
    return _policies.where((policy) {
      final matchesCategory =
          _selectedCategory == 'All' || policy.category == _selectedCategory;
      final matchesQuery = _searchQuery.isEmpty ||
          policy.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          policy.summary.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _openPolicyReader(PolicyDocument policy) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Drag handle
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFCBD5E1),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Title Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: _accentTeal.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(policy.icon, color: _accentTeal, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          policy.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: _primaryDark,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Last Updated: ${policy.lastUpdated} • Compliance Verified',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(ctx),
                    icon: const Icon(Icons.close_rounded, color: Color(0xFF64748B)),
                  ),
                ],
              ),

              const SizedBox(height: 14),
              const Divider(color: Color(0xFFE2E8F0)),

              // Scrollable clauses
              Expanded(
                child: ListView(
                  controller: scrollController,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Text(
                        policy.summary,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: Color(0xFF475569),
                          height: 1.45,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    ...policy.sections.map((sec) => Padding(
                          padding: const EdgeInsets.only(bottom: 18.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                sec['heading'] ?? '',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: _primaryDark,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                sec['content'] ?? '',
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  color: Color(0xFF4A5568),
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        )),

                    const SizedBox(height: 20),
                  ],
                ),
              ),

              // Bottom Action Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryDark,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'I Understand & Acknowledge',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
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
            _buildTopBar(),

            // Search Bar
            _buildSearchBar(),

            // Category Filter Pills
            _buildCategoryTabs(),

            const SizedBox(height: 8),

            // Filtered Policy Cards List
            Expanded(
              child: _filteredPolicies.isEmpty
                  ? _buildEmptySearchState()
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                      physics: const BouncingScrollPhysics(),
                      itemCount: _filteredPolicies.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final policy = _filteredPolicies[index];
                        return _buildPolicyCard(policy);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20,
              color: _primaryDark,
            ),
            splashRadius: 22,
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Text(
              'Legal & Policies',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: _primaryDark,
                letterSpacing: -0.2,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: _accentTeal.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.verified_user_rounded, color: _accentTeal, size: 16),
                SizedBox(width: 4),
                Text(
                  'Verified',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: _accentTeal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFCBD5E1), width: 1),
          boxShadow: const [
            BoxShadow(
              color: Color(0x06000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (val) {
            setState(() {
              _searchQuery = val.trim();
            });
          },
          style: const TextStyle(fontSize: 14, color: _primaryDark),
          decoration: InputDecoration(
            hintText: 'Search policies (e.g. Return, Refund, Privacy)...',
            hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
            prefixIcon: const Icon(Icons.search, color: Color(0xFF94A3B8), size: 20),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, size: 18, color: Color(0xFF94A3B8)),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _searchQuery = '';
                      });
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 11),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        physics: const BouncingScrollPhysics(),
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final isSelected = _selectedCategory == cat;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = cat;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? _primaryDark : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? _primaryDark : const Color(0xFFCBD5E1),
                ),
                boxShadow: isSelected
                    ? const [
                        BoxShadow(
                          color: Color(0x20182232),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: Text(
                  cat,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                    color: isSelected ? Colors.white : const Color(0xFF475569),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPolicyCard(PolicyDocument policy) {
    return GestureDetector(
      onTap: () => _openPolicyReader(policy),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x06000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _accentTeal.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(policy.icon, color: _accentTeal, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    policy.title,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      color: _primaryDark,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    policy.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF64748B),
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          policy.category,
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Updated: ${policy.lastUpdated}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF94A3B8),
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptySearchState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.search_off_rounded,
              size: 48,
              color: Color(0xFF94A3B8),
            ),
            const SizedBox(height: 14),
            const Text(
              'No matching policies found',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _primaryDark,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Try searching with different keywords like Return, Refund, or Terms.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
            ),
          ],
        ),
      ),
    );
  }
}
