import 'package:flutter/material.dart';

// App Navigation Screens
import 'supplier_raise_ticket_screen.dart';

/// Supplier Return Tracking & Help Screen matching Screenshot 2.
/// Allows sellers to check return shipment status or raise an escalation ticket.
class SupplierReturnTrackingScreen extends StatefulWidget {
  final String issueTitle;

  const SupplierReturnTrackingScreen({
    super.key,
    this.issueTitle = 'I have not receive my Return/RTO shipment',
  });

  @override
  State<SupplierReturnTrackingScreen> createState() =>
      _SupplierReturnTrackingScreenState();
}

class _SupplierReturnTrackingScreenState
    extends State<SupplierReturnTrackingScreen> {
  final TextEditingController _trackingInputController =
      TextEditingController(text: 'Vinodkumar1062@gmail.com');
  bool? _wasHelpful;

  @override
  void dispose() {
    _trackingInputController.dispose();
    super.dispose();
  }

  void _onSubmitTrackingQuery() {
    final query = _trackingInputController.text.trim();
    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter an Order ID, AWB Number, or SKU ID'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Return status fetched for: $query. Shipment in transit.'),
        backgroundColor: const Color(0xFF00A499),
        behavior: SnackBarBehavior.floating,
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

              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Heading
                      Text(
                        widget.issueTitle,
                        style: const TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2530),
                          height: 1.3,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Instructions
                      const Text(
                        'To check for Return/RTO shipment, please provided the Order Id /Sub Order ID/ AWB Number/ SKU ID below:',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: Color(0xFF4A5568),
                          height: 1.35,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Input Box
                      Container(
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
                          controller: _trackingInputController,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E2530),
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Enter ID or Email',
                            hintStyle: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF94A3B8),
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Submit Button
                      Center(
                        child: SizedBox(
                          width: 120,
                          height: 42,
                          child: ElevatedButton(
                            onPressed: _onSubmitTrackingQuery,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF182232),
                              foregroundColor: Colors.white,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Submit',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 36),

                      // Section 2: "Issue still not resolved?"
                      Center(
                        child: Column(
                          children: [
                            const Text(
                              'Issue still not resolved?',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E2530),
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Expected reponse time is 1 day',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF64748B),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 14),

                            // "Raise a Ticket" Button
                            SizedBox(
                              width: 160,
                              height: 44,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const SupplierRaiseTicketScreen(),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF182232),
                                  foregroundColor: Colors.white,
                                  elevation: 2,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Raise a Ticket',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 36),

                      // Section 3: "Was this information helpful?"
                      Center(
                        child: Column(
                          children: [
                            const Text(
                              'Was this information helpful?',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1E2530),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Yes Button
                                SizedBox(
                                  width: 86,
                                  height: 38,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() {
                                        _wasHelpful = true;
                                      });
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Thank you for your feedback!'),
                                          backgroundColor: Color(0xFF00A499),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: _wasHelpful == true
                                          ? const Color(0xFFD6F3EE)
                                          : Colors.white,
                                      foregroundColor: const Color(0xFF1E2530),
                                      side: BorderSide(
                                        color: _wasHelpful == true
                                            ? const Color(0xFF00A499)
                                            : const Color(0xFF1E2530),
                                        width: 1.2,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text(
                                      'Yes',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),

                                // No Button
                                SizedBox(
                                  width: 86,
                                  height: 38,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() {
                                        _wasHelpful = false;
                                      });
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Please click "Raise a Ticket" so we can help you.'),
                                          backgroundColor: Color(0xFF182232),
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: _wasHelpful == false
                                          ? const Color(0xFFFDE8E8)
                                          : Colors.white,
                                      foregroundColor: const Color(0xFF1E2530),
                                      side: BorderSide(
                                        color: _wasHelpful == false
                                            ? Colors.redAccent
                                            : const Color(0xFF1E2530),
                                        width: 1.2,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text(
                                      'No',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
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
}
