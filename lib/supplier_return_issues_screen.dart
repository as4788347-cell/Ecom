import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_return_tracking_screen.dart';

/// Supplier Return/RTO & Exchange Issues Screen matching Screenshot 1.
/// Displays list of selectable return-related issues with right checkboxes.
class SupplierReturnIssuesScreen extends StatefulWidget {
  const SupplierReturnIssuesScreen({super.key});

  @override
  State<SupplierReturnIssuesScreen> createState() =>
      _SupplierReturnIssuesScreenState();
}

class _SupplierReturnIssuesScreenState
    extends State<SupplierReturnIssuesScreen> {
  int? _selectedIssueIndex = 0;

  final List<String> _issues = const [
    'I have not receive my Return/RTO shipment',
    'I have receive wrong return',
    'Received damaged return item',
    'Return package was empty / item missing',
    'Received used or defective item in return',
    'Customer return period expired but return accepted',
    'RTO marked delivered but not physically received',
    'Customer sent back different brand/item',
    'Excessive return courier charges deducted',
    'Courier partner refused return pickup',
  ];

  void _onSelectIssue(int index) {
    setState(() {
      _selectedIssueIndex = index;
    });
  }

  void _onNext() {
    final selectedIndex = _selectedIssueIndex ?? 0;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SupplierReturnTrackingScreen(
          issueTitle: _issues[selectedIndex],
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
              // Top Bar
              _buildTopBar(),

              const SizedBox(height: 12),

              // Section Heading: "Select your issues"
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Select your issues',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1E2530),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Scrollable Issues List
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  physics: const BouncingScrollPhysics(),
                  itemCount: _issues.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final isChecked = _selectedIssueIndex == index;
                    return _buildIssueCard(
                      title: _issues[index],
                      isChecked: isChecked,
                      onTap: () => _onSelectIssue(index),
                    );
                  },
                ),
              ),

              // Bottom "Next" Button
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _onNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF182232),
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Next',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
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
            'Return/RTO & Exchange',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E2530),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIssueCard({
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

            // Right-aligned checkbox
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
