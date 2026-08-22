import 'package:flutter/material.dart';
import 'payment_options_screen.dart';

/// Data model representing a saved delivery address
class AddressItem {
  final String id;
  final String title;
  final String name;
  final String line1;
  final String line2;
  final String city;
  final String state;
  final String pincode;

  const AddressItem({
    required this.id,
    this.title = 'Shipping Address:',
    required this.name,
    required this.line1,
    required this.line2,
    required this.city,
    required this.state,
    required this.pincode,
  });

  List<String> get formattedLines => [
        name,
        line1,
        line2,
        city,
        state,
        pincode,
      ];
}

class DeliveryAddressScreen extends StatefulWidget {
  final List<AddressItem>? addresses;
  final VoidCallback? onBackTap;
  final VoidCallback? onCancel;
  final ValueChanged<AddressItem>? onDeliverToAddress;
  final ValueChanged<AddressItem>? onEditAddress;
  final VoidCallback? onAddNewAddress;

  // Checkout order info
  final double? itemsPrice;
  final double? deliveryFee;
  final double? grandTotal;
  final String? productName;
  final int? quantity;
  final String? selectedSize;
  final Color? selectedColor;
  final String? imageAsset;
  final String? imageUrl;

  const DeliveryAddressScreen({
    super.key,
    this.addresses,
    this.onBackTap,
    this.onCancel,
    this.onDeliverToAddress,
    this.onEditAddress,
    this.onAddNewAddress,
    this.itemsPrice,
    this.deliveryFee,
    this.grandTotal,
    this.productName,
    this.quantity,
    this.selectedSize,
    this.selectedColor,
    this.imageAsset,
    this.imageUrl,
  });

  @override
  State<DeliveryAddressScreen> createState() => _DeliveryAddressScreenState();
}

class _DeliveryAddressScreenState extends State<DeliveryAddressScreen> {
  late List<AddressItem> _addressList;
  String? _selectedAddressId;

  // Custom colors matching the design precisely
  static const Color _backgroundColor = Color(0xFFD6EDE7);
  static const Color _cardColor = Color(0xFFCEECE6);
  static const Color _primaryDark = Color(0xFF192231);
  static const Color _textDark = Color(0xFF1E293B);
  static const Color _textSecondary = Color(0xFF334155);

  @override
  void initState() {
    super.initState();
    _addressList = widget.addresses ??
        [
          const AddressItem(
            id: '1',
            title: 'Shipping Address:',
            name: 'Pawan Kumar',
            line1: '8/41 Chitrakoot',
            line2: 'Near SBI Bank Vashali Nagar,',
            city: 'Jaipur,',
            state: 'Rajasthan',
            pincode: '302021',
          ),
        ];

    if (_addressList.isNotEmpty) {
      _selectedAddressId = _addressList.first.id;
    }
  }

  void _showAddEditAddressDialog({AddressItem? existingAddress}) {
    final nameCtrl = TextEditingController(text: existingAddress?.name ?? 'Pawan Kumar');
    final line1Ctrl = TextEditingController(text: existingAddress?.line1 ?? '');
    final line2Ctrl = TextEditingController(text: existingAddress?.line2 ?? '');
    final cityCtrl = TextEditingController(text: existingAddress?.city ?? 'Jaipur');
    final stateCtrl = TextEditingController(text: existingAddress?.state ?? 'Rajasthan');
    final pinCtrl = TextEditingController(text: existingAddress?.pincode ?? '302021');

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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                existingAddress == null ? 'Add New Address' : 'Edit Address',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: line1Ctrl,
                decoration: const InputDecoration(
                  labelText: 'House / Flat / Street',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: line2Ctrl,
                decoration: const InputDecoration(
                  labelText: 'Landmark / Area',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: cityCtrl,
                      decoration: const InputDecoration(
                        labelText: 'City',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: pinCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Pincode',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: stateCtrl,
                decoration: const InputDecoration(
                  labelText: 'State',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primaryDark,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    final newAddress = AddressItem(
                      id: existingAddress?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                      title: 'Shipping Address:',
                      name: nameCtrl.text.trim().isEmpty ? 'Pawan Kumar' : nameCtrl.text.trim(),
                      line1: line1Ctrl.text.trim().isEmpty ? '8/41 Chitrakoot' : line1Ctrl.text.trim(),
                      line2: line2Ctrl.text.trim().isEmpty ? 'Near SBI Bank' : line2Ctrl.text.trim(),
                      city: cityCtrl.text.trim().isEmpty ? 'Jaipur' : cityCtrl.text.trim(),
                      state: stateCtrl.text.trim().isEmpty ? 'Rajasthan' : stateCtrl.text.trim(),
                      pincode: pinCtrl.text.trim().isEmpty ? '302021' : pinCtrl.text.trim(),
                    );
                    Navigator.pop(ctx);
                    setState(() {
                      if (existingAddress == null) {
                        _addressList.add(newAddress);
                        _selectedAddressId = newAddress.id;
                      } else {
                        final idx = _addressList.indexWhere((a) => a.id == existingAddress.id);
                        if (idx != -1) {
                          _addressList[idx] = newAddress;
                        }
                      }
                    });
                  },
                  child: Text(existingAddress == null ? 'Save Address' : 'Update Address'),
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
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top App Bar / Header
              _buildHeader(context),
              const SizedBox(height: 24.0),

              // 2. Section Sub-heading
              const Text(
                'Select a Delivery Address',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w700,
                  color: _textDark,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 20.0),

              // 3. Saved Addresses List
              ..._addressList.map((address) => Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: _buildAddressCard(address),
                  )),

              const SizedBox(height: 12.0),

              // 4. Action Buttons Stack
              // Button 1: Cancel
              _buildSolidDarkButton(
                title: 'Cancel',
                onTap: widget.onCancel ?? () => Navigator.maybePop(context),
              ),
              const SizedBox(height: 12.0),

              // Button 2: Delivery to this Address
              _buildSolidDarkButton(
                title: 'Delivery to this Address',
                onTap: () {
                  final selected = _addressList.firstWhere(
                    (a) => a.id == _selectedAddressId,
                    orElse: () => _addressList.first,
                  );
                  if (widget.onDeliverToAddress != null) {
                    widget.onDeliverToAddress!(selected);
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PaymentOptionsScreen(
                          selectedAddress: selected,
                          itemsPrice: widget.itemsPrice,
                          deliveryFee: widget.deliveryFee,
                          grandTotal: widget.grandTotal,
                          productName: widget.productName,
                          quantity: widget.quantity,
                          selectedSize: widget.selectedSize,
                          imageAsset: widget.imageAsset,
                          imageUrl: widget.imageUrl,
                        ),
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 12.0),

              // Button 3: Edit Address (Outlined)
              _buildOutlinedButton(
                title: 'Edit Address',
                onTap: () {
                  final selected = _addressList.firstWhere(
                    (a) => a.id == _selectedAddressId,
                    orElse: () => _addressList.first,
                  );
                  if (widget.onEditAddress != null) {
                    widget.onEditAddress!(selected);
                  } else {
                    _showAddEditAddressDialog(existingAddress: selected);
                  }
                },
              ),
              const SizedBox(height: 12.0),

              // Button 4: Add a New Address (Outlined)
              _buildOutlinedButton(
                title: 'Add a New Address',
                onTap: () {
                  if (widget.onAddNewAddress != null) {
                    widget.onAddNewAddress!();
                  } else {
                    _showAddEditAddressDialog();
                  }
                },
              ),
              const SizedBox(height: 20.0),
            ],
          ),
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
        ),
        const SizedBox(width: 14.0),
        const Text(
          'Delivery Address',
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

  /// Selectable Address Card matching the design
  Widget _buildAddressCard(AddressItem address) {
    final isSelected = _selectedAddressId == address.id;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedAddressId = address.id;
        });
      },
      borderRadius: BorderRadius.circular(8.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: _cardColor,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title & Selection Checkbox Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  address.title,
                  style: const TextStyle(
                    fontSize: 15.0,
                    fontWeight: FontWeight.w700,
                    color: _textDark,
                  ),
                ),
                // Rounded Checkbox Box
                Container(
                  width: 20.0,
                  height: 20.0,
                  decoration: BoxDecoration(
                    color: isSelected ? _primaryDark : Colors.transparent,
                    borderRadius: BorderRadius.circular(4.0),
                    border: Border.all(
                      color: _primaryDark,
                      width: 1.5,
                    ),
                  ),
                  child: isSelected
                      ? const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 14.0,
                        )
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 10.0),

            // Formatted Address Lines
            ...address.formattedLines.map(
              (line) => Padding(
                padding: const EdgeInsets.only(bottom: 2.0),
                child: Text(
                  line,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                    color: _textSecondary,
                    height: 1.35,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Solid Dark Navy Button (For "Cancel" & "Delivery to this Address")
  Widget _buildSolidDarkButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48.0,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryDark,
          foregroundColor: Colors.white,
          elevation: 3.0,
          shadowColor: _primaryDark.withValues(alpha: 0.25),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        onPressed: onTap,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }

  /// Outlined Button (For "Edit Address" & "Add a New Address")
  Widget _buildOutlinedButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48.0,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: _primaryDark,
          side: const BorderSide(color: _primaryDark, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        onPressed: onTap,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 15.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
