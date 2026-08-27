import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_return_issues_screen.dart';

/// Supplier Support Screen matching Screenshot 3.
/// Features Help and My Tickets tabs, search field, and 7 selectable issue categories.
class SupplierSupportScreen extends StatefulWidget {
  const SupplierSupportScreen({super.key});

  @override
  State<SupplierSupportScreen> createState() => _SupplierSupportScreenState();
}

class _SupplierSupportScreenState extends State<SupplierSupportScreen> {
  int _selectedTabIndex = 0; // 0: Help, 1: My Tickets
  final TextEditingController _searchController = TextEditingController();
  int? _selectedCategoryIndex;

  final List<String> _categories = const [
    'Return/RTO & Exchange',
    'Cataloging & Pricing',
    'Orders & Delivery',
    'Payments',
    'Inventory',
    'Account',
    'Others',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openTicketCreationModal(String category) {
    final ticketController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.headset_mic_outlined,
                  color: Color(0xFF00A499),
                  size: 24,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Raise Ticket: $category',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E2530),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Describe your issue and our supplier support representative will resolve it within 4 working hours.',
              style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 14),
            Container(
              height: 100,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFCBD5E1)),
              ),
              child: TextField(
                controller: ticketController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Enter details about your issue...',
                  hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Ticket #TKT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)} created under "$category"!',
                      ),
                      backgroundColor: const Color(0xFF00A499),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF182232),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Submit Ticket'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFC7EBE3),
              Color(0xFFDCF2EC),
              Color(0xFFEEF8F5),
              Color(0xFFF7FCFA),
            ],
            stops: [0.0, 0.3, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Bar with back arrow and Title
              _buildTopBar(),

              const SizedBox(height: 12),

              // Two Top Tabs: Help | My Tickets
              _buildTopTabs(),

              const SizedBox(height: 14),

              // Dynamic Tab Content: Help (index 0) or My Tickets (index 1)
              Expanded(
                child: _selectedTabIndex == 0
                    ? _buildHelpTabContent()
                    : _buildMyTicketsEmptyState(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Help Tab Content with search and categories
  Widget _buildHelpTabContent() {
    return Column(
      children: [
        // Search Bar with teal border
        _buildSearchBar(),

        const SizedBox(height: 18),

        // Section Heading: "Select issues category"
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Select issues category',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1E2530),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Category Cards List with right checkboxes
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            physics: const BouncingScrollPhysics(),
            itemCount: _categories.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isChecked = _selectedCategoryIndex == index;

              return _buildCategoryCard(
                title: category,
                isChecked: isChecked,
                onTap: () {
                  setState(() {
                    _selectedCategoryIndex = index;
                  });

                  if (index == 0) {
                    // Navigate to Return/RTO & Exchange (Screenshot 1)
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const SupplierReturnIssuesScreen(),
                      ),
                    );
                  } else {
                    _openTicketCreationModal(category);
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }

  /// "My Tickets" Tab Empty State matching Screenshot 3
  Widget _buildMyTicketsEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Tickets Outline Graphic
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.6),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF1E2530),
                width: 1.6,
              ),
            ),
            child: const Icon(
              Icons.confirmation_number_outlined,
              size: 46,
              color: Color(0xFF1E2530),
            ),
          ),

          const SizedBox(height: 20),

          // "No Tickets!"
          const Text(
            'No Tickets!',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E2530),
            ),
          ),

          const SizedBox(height: 8),

          // Subtitle notice
          const Text(
            'We are glad that you do not have a complain',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF4A5568),
            ),
          ),

          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20,
              color: Color(0xFF1E2530),
            ),
          ),
          const SizedBox(width: 4),
          const Text(
            'Support',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E2530),
            ),
          ),
        ],
      ),
    );
  }

  /// Two Top Tabs: Help | My Tickets
  Widget _buildTopTabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Help Tab
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTabIndex = 0;
                });
              },
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: _selectedTabIndex == 0
                      ? const Color(0xFFD6F3EE)
                      : Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _selectedTabIndex == 0
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                    width: _selectedTabIndex == 0 ? 1.8 : 1.2,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Help',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: _selectedTabIndex == 0
                          ? const Color(0xFF00A499)
                          : const Color(0xFF1E2530),
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 14),

          // My Tickets Tab
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTabIndex = 1;
                });
              },
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: _selectedTabIndex == 1
                      ? const Color(0xFFD6F3EE)
                      : Colors.white.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _selectedTabIndex == 1
                        ? const Color(0xFF00A499)
                        : const Color(0xFF1E2530),
                    width: _selectedTabIndex == 1 ? 1.8 : 1.2,
                  ),
                ),
                child: Center(
                  child: Text(
                    'My Tickets',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: _selectedTabIndex == 1
                          ? const Color(0xFF00A499)
                          : const Color(0xFF1E2530),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Search Bar with teal border
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF00A499),
            width: 1.6,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(
              Icons.search_rounded,
              color: Color(0xFF1E2530),
              size: 22,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _searchController,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1E2530),
                ),
                decoration: const InputDecoration(
                  hintText: 'Search for issues or questions',
                  hintStyle: TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF64748B),
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Category Card matching Screenshot 3
  Widget _buildCategoryCard({
    required String title,
    required bool isChecked,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: const Color(0xFF1E2530),
            width: 1.2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2530),
                ),
              ),
            ),

            // Right-aligned rounded checkbox
            SizedBox(
              width: 22,
              height: 22,
              child: Checkbox(
                value: isChecked,
                onChanged: (val) => onTap(),
                activeColor: const Color(0xFF00A499),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                side: const BorderSide(
                  color: Color(0x991E2530),
                  width: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
