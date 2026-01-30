import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/professional_theme.dart';

class HotelSearchFilter extends StatefulWidget {
  final TextEditingController? locationController;
  final TextEditingController? checkInController;
  final TextEditingController? checkOutController;
  final VoidCallback onSearch;
  final int guests;
  final ValueChanged<int>? onGuestsChanged;

  const HotelSearchFilter({
    Key? key,
    this.locationController,
    this.checkInController,
    this.checkOutController,
    required this.onSearch,
    this.guests = 1,
    this.onGuestsChanged,
  }) : super(key: key);

  @override
  State<HotelSearchFilter> createState() => _HotelSearchFilterState();
}

class _HotelSearchFilterState extends State<HotelSearchFilter> {
  late TextEditingController _locationController;
  late TextEditingController _checkInController;
  late TextEditingController _checkOutController;
  late int _guests;

  @override
  void initState() {
    super.initState();
    _locationController = widget.locationController ?? TextEditingController();
    _checkInController = widget.checkInController ?? TextEditingController();
    _checkOutController = widget.checkOutController ?? TextEditingController();
    _guests = widget.guests;
  }

  @override
  void dispose() {
    if (widget.locationController == null) _locationController.dispose();
    if (widget.checkInController == null) _checkInController.dispose();
    if (widget.checkOutController == null) _checkOutController.dispose();
    super.dispose();
  }

  void _selectDate(TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: ProfessionalTheme.primaryBlue,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        controller.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    return Container(
      padding: const EdgeInsets.all(ProfessionalTheme.spacingLarge),
      color: ProfessionalTheme.white,
      child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildTextField(
          _locationController,
          'Where are you going?',
          Icons.location_on_outlined,
        ),
        const SizedBox(height: ProfessionalTheme.spacingMedium),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () => _selectDate(_checkInController),
                child: _buildTextField(
                  _checkInController,
                  'Check-in',
                  Icons.calendar_today_outlined,
                  readOnly: true,
                ),
              ),
            ),
            const SizedBox(width: ProfessionalTheme.spacingSmall),
            Expanded(
              child: GestureDetector(
                onTap: () => _selectDate(_checkOutController),
                child: _buildTextField(
                  _checkOutController,
                  'Check-out',
                  Icons.calendar_today_outlined,
                  readOnly: true,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: ProfessionalTheme.spacingMedium),
        Row(
          children: [
            Expanded(
              child: _buildGuestSelector(),
            ),
          ],
        ),
        const SizedBox(height: ProfessionalTheme.spacingMedium),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: widget.onSearch,
            style: ElevatedButton.styleFrom(
              backgroundColor: ProfessionalTheme.primaryBlue,
            ),
            child: const Text('Search', style: TextStyle(fontSize: 16)),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: _buildTextField(
            _locationController,
            'Where are you going?',
            Icons.location_on_outlined,
          ),
        ),
        const SizedBox(width: ProfessionalTheme.spacingLarge),
        Expanded(
          child: GestureDetector(
            onTap: () => _selectDate(_checkInController),
            child: _buildTextField(
              _checkInController,
              'Check-in',
              Icons.calendar_today_outlined,
              readOnly: true,
            ),
          ),
        ),
        const SizedBox(width: ProfessionalTheme.spacingLarge),
        Expanded(
          child: GestureDetector(
            onTap: () => _selectDate(_checkOutController),
            child: _buildTextField(
              _checkOutController,
              'Check-out',
              Icons.calendar_today_outlined,
              readOnly: true,
            ),
          ),
        ),
        const SizedBox(width: ProfessionalTheme.spacingLarge),
        Expanded(
          child: _buildGuestSelector(),
        ),
        const SizedBox(width: ProfessionalTheme.spacingLarge),
        SizedBox(
          height: 56,
          width: 140,
          child: ElevatedButton(
            onPressed: widget.onSearch,
            style: ElevatedButton.styleFrom(
              backgroundColor: ProfessionalTheme.primaryBlue,
            ),
            child: const Text('Search'),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool readOnly = false,
  }) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      decoration: InputDecoration(
        hintText: label,
        filled: true,
        fillColor: ProfessionalTheme.lightGray,
        prefixIcon: Icon(icon, color: ProfessionalTheme.mediumGray),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ProfessionalTheme.radiusMedium),
          borderSide: const BorderSide(color: ProfessionalTheme.dividerGray),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ProfessionalTheme.radiusMedium),
          borderSide: const BorderSide(color: ProfessionalTheme.dividerGray),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ProfessionalTheme.radiusMedium),
          borderSide: const BorderSide(
            color: ProfessionalTheme.primaryBlue,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: ProfessionalTheme.spacingMedium,
          vertical: ProfessionalTheme.spacingMedium,
        ),
      ),
      style: GoogleFonts.poppins(color: ProfessionalTheme.textPrimary),
    );
  }

  Widget _buildGuestSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: ProfessionalTheme.spacingMedium,
        vertical: ProfessionalTheme.spacingSmall,
      ),
      decoration: BoxDecoration(
        color: ProfessionalTheme.lightGray,
        borderRadius: BorderRadius.circular(ProfessionalTheme.radiusMedium),
        border: Border.all(color: ProfessionalTheme.dividerGray),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Guests',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: ProfessionalTheme.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$_guests',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: ProfessionalTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                color: ProfessionalTheme.mediumGray,
                iconSize: 20,
                onPressed: _guests > 1
                    ? () {
                        setState(() => _guests--);
                        widget.onGuestsChanged?.call(_guests);
                      }
                    : null,
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                color: ProfessionalTheme.primaryBlue,
                iconSize: 20,
                onPressed: _guests < 20
                    ? () {
                        setState(() => _guests++);
                        widget.onGuestsChanged?.call(_guests);
                      }
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
