import 'package:flutter/material.dart';

class EditAddressScreen extends StatefulWidget {
  final VoidCallback? onBackTap;
  final ValueChanged<Map<String, dynamic>>? onUseAddress;

  const EditAddressScreen({
    super.key,
    this.onBackTap,
    this.onUseAddress,
  });

  @override
  State<EditAddressScreen> createState() => _EditAddressScreenState();
}

class _EditAddressScreenState extends State<EditAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _pincodeController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _landmarkController = TextEditingController();

  // Dropdown values
  String? _selectedCity;
  String? _selectedState;

  // Checkbox state
  bool _isDefaultAddress = false;

  // Colors matching the design precisely
  static const Color _backgroundColor = Color(0xFFD6EDE7);
  static const Color _cardColor = Color(0xFFE5F3F0);
  static const Color _borderColor = Color(0xFF90C2B9);
  static const Color _primaryDark = Color(0xFF192231);
  static const Color _textDark = Color(0xFF1E293B);
  static const Color _hintColor = Color(0xFF7A8B99);

  final List<String> _cities = [
    'Jaipur',
    'Delhi',
    'Mumbai',
    'Bengaluru',
    'Kolkata',
    'Hyderabad',
    'Pune',
    'Ahmedabad',
  ];

  final List<String> _states = [
    'Rajasthan',
    'Delhi NCR',
    'Maharashtra',
    'Karnataka',
    'West Bengal',
    'Telangana',
    'Gujarat',
    'Uttar Pradesh',
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _mobileController.dispose();
    _pincodeController.dispose();
    _addressController.dispose();
    _landmarkController.dispose();
    super.dispose();
  }

  void _onUseCurrentLocation() {
    setState(() {
      _pincodeController.text = '302021';
      _addressController.text = '8/41 Chitrakoot, Vaishali Nagar';
      _landmarkController.text = 'Near SBI Bank';
      _selectedCity = 'Jaipur';
      _selectedState = 'Rajasthan';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Location fetched successfully!'),
        backgroundColor: _primaryDark,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _submitAddress() {
    if (_formKey.currentState?.validate() ?? false) {
      final addressData = {
        'fullName': _fullNameController.text.trim(),
        'mobile': _mobileController.text.trim(),
        'pincode': _pincodeController.text.trim(),
        'address': _addressController.text.trim(),
        'landmark': _landmarkController.text.trim(),
        'city': _selectedCity ?? '',
        'state': _selectedState ?? '',
        'isDefault': _isDefaultAddress,
      };

      if (widget.onUseAddress != null) {
        widget.onUseAddress!(addressData);
      } else {
        Navigator.maybePop(context, addressData);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // 1. Top App Bar
            _buildHeader(context),

            // 2. Scrollable Form Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // "Use Current Location" Button
                      _buildCurrentLocationButton(),
                      const SizedBox(height: 18.0),

                      // Input Fields
                      _buildInputField(
                        controller: _fullNameController,
                        hintText: 'Full Name*',
                      ),
                      const SizedBox(height: 14.0),

                      _buildInputField(
                        controller: _mobileController,
                        hintText: 'Mobile Number*',
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 14.0),

                      _buildInputField(
                        controller: _pincodeController,
                        hintText: 'Pincode*',
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 14.0),

                      _buildInputField(
                        controller: _addressController,
                        hintText: 'Address*',
                      ),
                      const SizedBox(height: 14.0),

                      _buildInputField(
                        controller: _landmarkController,
                        hintText: 'Landmark*',
                      ),
                      const SizedBox(height: 14.0),

                      // City Dropdown
                      _buildDropdownField(
                        hintText: 'City*',
                        value: _selectedCity,
                        items: _cities,
                        onChanged: (val) => setState(() => _selectedCity = val),
                      ),
                      const SizedBox(height: 14.0),

                      // State Dropdown
                      _buildDropdownField(
                        hintText: 'State*',
                        value: _selectedState,
                        items: _states,
                        onChanged: (val) => setState(() => _selectedState = val),
                      ),
                      const SizedBox(height: 16.0),

                      // Checkbox: "Make this my default address"
                      _buildDefaultAddressCheckbox(),
                      const SizedBox(height: 20.0),

                      // Bottom "Use this Address" Button
                      _buildSubmitButton(),
                      const SizedBox(height: 16.0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Top App Bar Header
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
      child: Row(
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
            'Edit Address',
            style: TextStyle(
              fontSize: 20.0,
              fontWeight: FontWeight.w700,
              color: _textDark,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  /// "Use Current Location" Solid Dark Button
  Widget _buildCurrentLocationButton() {
    return SizedBox(
      width: double.infinity,
      height: 48.0,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryDark,
          foregroundColor: Colors.white,
          elevation: 2.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        onPressed: _onUseCurrentLocation,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Use Current Location',
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
            SizedBox(width: 10.0),
            Icon(
              Icons.gps_fixed_rounded,
              size: 18.0,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable Input Field
  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      height: 50.0,
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: _borderColor, width: 1.2),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: _textDark,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w500,
            color: _hintColor,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
          isDense: true,
        ),
      ),
    );
  }

  /// Reusable Dropdown Field
  Widget _buildDropdownField({
    required String hintText,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 50.0,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: _borderColor, width: 1.2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(
            hintText,
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
              color: _hintColor,
            ),
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: _hintColor,
            size: 24.0,
          ),
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: _textDark,
          ),
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  /// Checkbox Row for "Make this my default address"
  Widget _buildDefaultAddressCheckbox() {
    return InkWell(
      onTap: () {
        setState(() {
          _isDefaultAddress = !_isDefaultAddress;
        });
      },
      borderRadius: BorderRadius.circular(6.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            Container(
              width: 20.0,
              height: 20.0,
              decoration: BoxDecoration(
                color: _isDefaultAddress ? _primaryDark : Colors.transparent,
                borderRadius: BorderRadius.circular(4.0),
                border: Border.all(
                  color: _primaryDark,
                  width: 1.5,
                ),
              ),
              child: _isDefaultAddress
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 14.0,
                    )
                  : null,
            ),
            const SizedBox(width: 12.0),
            const Text(
              'Make this my default address',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: _textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Bottom "Use this Address" Button
  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      height: 52.0,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryDark,
          foregroundColor: Colors.white,
          elevation: 3.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        onPressed: _submitAddress,
        child: const Text(
          'Use this Address',
          style: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
