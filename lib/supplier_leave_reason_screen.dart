import 'package:flutter/material.dart';

/// Supplier Leave Reason Screen matching Screenshot 2.
/// Allows sellers to select a reason for optional leave and submit their holiday request.
class SupplierLeaveReasonScreen extends StatefulWidget {
  final String startDate;
  final String endDate;

  const SupplierLeaveReasonScreen({
    super.key,
    this.startDate = '',
    this.endDate = '',
  });

  @override
  State<SupplierLeaveReasonScreen> createState() =>
      _SupplierLeaveReasonScreenState();
}

class _SupplierLeaveReasonScreenState extends State<SupplierLeaveReasonScreen> {
  int? _selectedReasonIndex = 0; // Default first item selected

  final List<String> _reasons = const [
    'Manpower Issue',
    'Product Issue',
    'Local Strike',
    'Manpower Issue',
    'Product Issue',
    'Local Strike',
    'Product Issue',
    'Local Strike',
  ];

  void _submitLeaveRequest() {
    if (_selectedReasonIndex == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a reason for your leave request'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final reason = _reasons[_selectedReasonIndex!];
    final dateRangeText = (widget.startDate.isNotEmpty && widget.endDate.isNotEmpty)
        ? 'from ${widget.startDate} to ${widget.endDate}'
        : 'for upcoming dates';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Color(0xFF00A499), size: 28),
            SizedBox(width: 10),
            Text(
              'Leave Request Submitted',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
          ],
        ),
        content: Text(
          'Your request for leave $dateRangeText due to "$reason" has been submitted. During this period, your product listings will be temporarily paused to prevent SLA breach.',
          style: const TextStyle(fontSize: 14, color: Color(0xFF64748B), height: 1.4),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx); // Close dialog
              Navigator.pop(context); // Go back to Notice Board
              Navigator.pop(context); // Go back to Menu
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF182232),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Back to Dashboard'),
          ),
        ],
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

              const SizedBox(height: 16),

              // "Reason for Optional Leave" Header Box
              _buildReasonHeaderBox(),

              const SizedBox(height: 16),

              // Scrollable Reasons List with Right Checkboxes
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  physics: const BouncingScrollPhysics(),
                  itemCount: _reasons.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final reason = _reasons[index];
                    final isChecked = _selectedReasonIndex == index;

                    return _buildReasonCard(
                      title: reason,
                      isChecked: isChecked,
                      onTap: () {
                        setState(() {
                          _selectedReasonIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),

              // Bottom "Request for Leave" Button
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _submitLeaveRequest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF182232),
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Request for Leave',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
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
            'Notice Board',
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

  /// "Reason for Optional Leave" Header Box with teal border
  Widget _buildReasonHeaderBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFF00A499),
            width: 1.6,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Reason for Optional Leave',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E2530),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Color(0xFF1E2530),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  /// Reason card with title on left and checkbox on right
  Widget _buildReasonCard({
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
