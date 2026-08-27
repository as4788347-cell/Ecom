import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Supplier Raise Ticket Form Screen matching Screenshot 4.
/// Allows sellers to file a dispute / escalation ticket with order and logistics details.
class SupplierRaiseTicketScreen extends StatefulWidget {
  const SupplierRaiseTicketScreen({super.key});

  @override
  State<SupplierRaiseTicketScreen> createState() =>
      _SupplierRaiseTicketScreenState();
}

class _SupplierRaiseTicketScreenState extends State<SupplierRaiseTicketScreen> {
  String _selectedIssue = 'Return/RTO item missing';
  final TextEditingController _subOrderController = TextEditingController();
  final TextEditingController _awbController = TextEditingController();
  String _selectedLogistics = 'Delhivery Logistics';
  final TextEditingController _callbackController =
      TextEditingController(text: '9876543210');

  final List<String> _issues = const [
    'Return/RTO item missing',
    'Received damaged return item',
    'Received wrong customer return',
    'RTO marked delivered but not received',
    'Courier partner refused pickup',
  ];

  final List<String> _logisticsPartners = const [
    'Delhivery Logistics',
    'Shadowfax E-Commerce',
    'XpressBees Courier',
    'Ecom Express',
    'BlueDart Express',
  ];

  @override
  void dispose() {
    _subOrderController.dispose();
    _awbController.dispose();
    _callbackController.dispose();
    super.dispose();
  }

  void _onSubmitTicket() {
    final subOrder = _subOrderController.text.trim();
    final awb = _awbController.text.trim();
    final callback = _callbackController.text.trim();

    if (subOrder.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter Sub Order Number*'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (awb.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter AWB Number*'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (callback.isEmpty || callback.length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid 10-digit Callback Number*'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final ticketId = 'TKT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Color(0xFF00A499), size: 28),
            SizedBox(width: 10),
            Text(
              'Ticket Submitted',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E2530),
              ),
            ),
          ],
        ),
        content: Text(
          'Your support ticket #$ticketId has been registered under $_selectedIssue for Sub Order "$subOrder". A support manager will call on +91 $callback within 24 hours.',
          style: const TextStyle(fontSize: 14, color: Color(0xFF64748B), height: 1.4),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context); // Go back to tracking
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF182232),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('OK'),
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
              // Top Bar
              _buildTopBar(),

              const SizedBox(height: 16),

              // Form Fields
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      // Field 1: Issues* (Teal Border Dropdown)
                      _buildIssuesDropdown(),

                      const SizedBox(height: 14),

                      // Field 2: Sub Order Number*
                      _buildInputField(
                        controller: _subOrderController,
                        hintText: 'Sub Order Number*',
                      ),

                      const SizedBox(height: 14),

                      // Field 3: AWB Number*
                      _buildInputField(
                        controller: _awbController,
                        hintText: 'AWB Number*',
                      ),

                      const SizedBox(height: 14),

                      // Field 4: Logistics Partner Name*
                      _buildLogisticsDropdown(),

                      const SizedBox(height: 14),

                      // Field 5: Callback Number*
                      _buildInputField(
                        controller: _callbackController,
                        hintText: 'Callback Number*',
                        keyboardType: TextInputType.phone,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        maxLength: 10,
                      ),

                      const SizedBox(height: 24),

                      // Action Buttons: [Cancel]  [Submit]
                      Row(
                        children: [
                          // Cancel Button
                          Expanded(
                            child: SizedBox(
                              height: 48,
                              child: OutlinedButton(
                                onPressed: () => Navigator.maybePop(context),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: const Color(0xFF1E2530),
                                  side: const BorderSide(
                                    color: Color(0xFF1E2530),
                                    width: 1.3,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          // Submit Button
                          Expanded(
                            child: SizedBox(
                              height: 48,
                              child: ElevatedButton(
                                onPressed: _onSubmitTicket,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF182232),
                                  foregroundColor: Colors.white,
                                  elevation: 2,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Submit',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),
                    ],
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

  /// Field 1: Issues* (Teal Border Dropdown)
  Widget _buildIssuesDropdown() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFF00A499),
          width: 1.6,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedIssue,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF1E2530),
            size: 22,
          ),
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E2530),
          ),
          items: _issues.map((issue) {
            return DropdownMenuItem<String>(
              value: issue,
              child: Text(issue, overflow: TextOverflow.ellipsis),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) {
              setState(() {
                _selectedIssue = val;
              });
            }
          },
        ),
      ),
    );
  }

  /// Field 4: Logistics Partner Dropdown
  Widget _buildLogisticsDropdown() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFF1E2530),
          width: 1.2,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedLogistics,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Color(0xFF1E2530),
            size: 22,
          ),
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E2530),
          ),
          items: _logisticsPartners.map((partner) {
            return DropdownMenuItem<String>(
              value: partner,
              child: Text(partner, overflow: TextOverflow.ellipsis),
            );
          }).toList(),
          onChanged: (val) {
            if (val != null) {
              setState(() {
                _selectedLogistics = val;
              });
            }
          },
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    int? maxLength,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFF1E2530),
          width: 1.2,
        ),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        maxLength: maxLength,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: Color(0xFF1E2530),
        ),
        decoration: InputDecoration(
          counterText: '',
          hintText: hintText,
          hintStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF64748B),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
        ),
      ),
    );
  }
}
