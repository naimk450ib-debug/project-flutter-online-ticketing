import 'package:flutter/material.dart';

import 'date_picker_page.dart';
import 'departure_city_page.dart';
import 'destination_city_page.dart';
import 'location_data.dart';
import 'main.dart';
import 'trip_tickets_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedBottomNavIndex = 0;

  // Selected values for the booking form - default values matching Image 1
  String _departureCity = kDepartureCityPlaceholder;
  String _pickupPoint = kPickupPlaceholder;
  String _destinationCity = kDestinationCityPlaceholder;
  String _dropOffPoint = kDropOffPlaceholder;

  bool get _hasDepartureCity => _departureCity != kDepartureCityPlaceholder;
  bool get _hasDestinationCity =>
      _destinationCity != kDestinationCityPlaceholder;
  bool get _hasPickupPoint => _pickupPoint != kPickupPlaceholder;
  bool get _hasDropOffPoint => _dropOffPoint != kDropOffPlaceholder;
  String _departureDate = 'Kamis, 22 Oktober 2026';
  DateTime? _selectedDateTime = DateTime(2026, 10, 22);

  void _swapCities() {
    setState(() {
      final oldDepartureCity = _hasDepartureCity ? _departureCity : null;
      final oldDestinationCity = _hasDestinationCity ? _destinationCity : null;
      final oldPickup = _hasPickupPoint ? _pickupPoint : null;
      final oldDropOff = _hasDropOffPoint ? _dropOffPoint : null;

      _departureCity = oldDestinationCity ?? kDepartureCityPlaceholder;
      _destinationCity = oldDepartureCity ?? kDestinationCityPlaceholder;
      _pickupPoint = oldDropOff ?? kPickupPlaceholder;
      _dropOffPoint = oldPickup ?? kDropOffPlaceholder;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Kota keberangkatan dan tujuan ditukar'),
        duration: Duration(milliseconds: 1500),
      ),
    );
  }

  void _selectDate() async {
    final DateTime? picked = await showCustomDatePicker(
      context: context,
      initialDate: _selectedDateTime ?? DateTime(2026, 10, 22),
      currentDate: DateTime(2026, 10, 19),
    );

    if (picked != null) {
      setState(() {
        _selectedDateTime = picked;
        const dayNames = [
          'Senin',
          'Selasa',
          'Rabu',
          'Kamis',
          'Jumat',
          'Sabtu',
          'Minggu',
        ];
        const monthNames = [
          'Januari',
          'Februari',
          'Maret',
          'April',
          'Mei',
          'Juni',
          'Juli',
          'Agustus',
          'September',
          'Oktober',
          'November',
          'Desember',
        ];
        _departureDate =
            '${dayNames[picked.weekday - 1]}, ${picked.day} ${monthNames[picked.month - 1]} ${picked.year}';
      });
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 1500),
      ),
    );
  }

  void _navigateToTripTickets() {
    if (!_hasDepartureCity) {
      _showMessage('Pilih kota keberangkatan terlebih dahulu');
      return;
    }
    if (!_hasPickupPoint) {
      _showMessage('Pilih pickup point terlebih dahulu');
      return;
    }
    if (!_hasDestinationCity) {
      _showMessage('Pilih kota tujuan terlebih dahulu');
      return;
    }
    if (!_hasDropOffPoint) {
      _showMessage('Pilih drop off point terlebih dahulu');
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TripTicketsPage(
          departureCity: _departureCity,
          destinationCity: _destinationCity,
          pickupPoint: _pickupPoint,
          dropOffPoint: _dropOffPoint,
          departureDate: _departureDate,
          departureDateTime: _selectedDateTime ?? DateTime(2026, 10, 22),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.25, 0.26, 1.0],
            colors: [
              Color(0xFFFFF7F7),
              Color(0xFFFFF7F7),
              Color(0xFFF6F7FB),
              Color(0xFFF6F7FB),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),

                  // Top Bar: Notification Bell, App Title, Profile Button
                  Row(
                    children: [
                      // Bell Notification Icon
                      InkWell(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Tidak ada notifikasi baru'),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFF0F1F5),
                              width: 1.2,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0A000000),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.notifications_none_rounded,
                              color: Color(0xFFFF383C),
                              size: 20,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Brand Title
                      const Expanded(
                        child: Text(
                          'FN Online Ticketing',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF111827),
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // Profile Button
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginPage(),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.account_circle_outlined,
                              color: Color(0xFFFF383C),
                              size: 24,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Profil',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // Headline: Mau ke mana hari ini?
                  const Text(
                    'Mau ke mana hari ini?',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                      letterSpacing: -0.6,
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Subtitle
                  const Text(
                    'Perjalanan nyaman bersama FN Online Ticketing.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF6B7280),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Main White Card: Pesan tiket bus
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0D000000),
                          blurRadius: 24,
                          spreadRadius: 0,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Card Header
                        const Row(
                          children: [
                            Icon(
                              Icons.directions_bus_outlined,
                              color: Color(0xFFFF383C),
                              size: 22,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Pesan tiket bus',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF111827),
                                letterSpacing: -0.2,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Field 1: Kota Keberangkatan
                        _FormFieldCard(
                          icon: const Icon(
                            Icons.radio_button_checked,
                            color: Color(0xFFFF383C),
                            size: 19,
                          ),
                          label: 'Kota Keberangkatan',
                          value: _departureCity,
                          isPlaceholder: !_hasDepartureCity,
                          onTap: () async {
                            final result = await Navigator.push<String>(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DepartureCityPage(
                                  selectedCity: _departureCity,
                                ),
                              ),
                            );
                            if (result != null && mounted) {
                              setState(() {
                                // Ganti kota = reset pickup point
                                if (result != _departureCity) {
                                  _pickupPoint = kPickupPlaceholder;
                                }
                                _departureCity = result;
                              });
                            }
                          },
                        ),

                        const SizedBox(height: 10),

                        // Field 2: Pickup Point
                        _FormFieldCard(
                          icon: const Icon(
                            Icons.location_on_outlined,
                            color: Color(0xFFFF383C),
                            size: 20,
                          ),
                          label: 'Pickup Point',
                          value: _pickupPoint,
                          isPlaceholder: !_hasPickupPoint,
                          onTap: () {
                            if (!_hasDepartureCity) {
                              _showMessage(
                                'Pilih kota keberangkatan terlebih dahulu',
                              );
                              return;
                            }
                            _showLocationPicker(
                              title: 'Pilih Pickup Point',
                              city: _departureCity,
                              selected: _pickupPoint,
                              onSelected: (loc) =>
                                  setState(() => _pickupPoint = loc),
                            );
                          },
                        ),

                        const SizedBox(height: 6),

                        // Swap Button with horizontal divider
                        SizedBox(
                          height: 38,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              const Divider(
                                color: Color(0xFFE5E7EB),
                                thickness: 1,
                              ),
                              GestureDetector(
                                onTap: _swapCities,
                                child: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFF383C),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0x33FF383C),
                                        blurRadius: 6,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.swap_vert_rounded,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Field 3: Kota Tujuan
                        _FormFieldCard(
                          icon: const Icon(
                            Icons.location_on_outlined,
                            color: Color(0xFFFF383C),
                            size: 20,
                          ),
                          label: 'Kota Tujuan',
                          value: _destinationCity,
                          isPlaceholder: !_hasDestinationCity,
                          onTap: () async {
                            final result = await Navigator.push<String>(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DestinationCityPage(
                                  departureCity:
                                      _departureCity ==
                                          'Pilih kota keberangkatan'
                                      ? 'Salatiga'
                                      : _departureCity,
                                  selectedDestination: _destinationCity,
                                ),
                              ),
                            );
                            if (result != null && mounted) {
                              setState(() {
                                // Ganti kota = reset drop off point
                                if (result != _destinationCity) {
                                  _dropOffPoint = kDropOffPlaceholder;
                                }
                                _destinationCity = result;
                              });
                            }
                          },
                        ),

                        const SizedBox(height: 10),

                        // Field 4: Drop Off Point
                        _FormFieldCard(
                          icon: const Icon(
                            Icons.outlined_flag,
                            color: Color(0xFFFF383C),
                            size: 20,
                          ),
                          label: 'Drop Off Point',
                          value: _dropOffPoint,
                          isPlaceholder:
                              _dropOffPoint == 'Pilih drop off point',
                          onTap: () {
                            if (!_hasDestinationCity) {
                              _showMessage('Pilih kota tujuan terlebih dahulu');
                              return;
                            }
                            _showLocationPicker(
                              title: 'Pilih Drop Off Point',
                              city: _destinationCity,
                              selected: _dropOffPoint,
                              onSelected: (loc) =>
                                  setState(() => _dropOffPoint = loc),
                            );
                          },
                        ),

                        const SizedBox(height: 10),

                        // Field 5: Tanggal Keberangkatan
                        _FormFieldCard(
                          icon: const Icon(
                            Icons.calendar_today_outlined,
                            color: Color(0xFFFF383C),
                            size: 19,
                          ),
                          label: 'Tanggal Keberangkatan',
                          value: _departureDate,
                          isPlaceholder:
                              _departureDate == 'Pilih tanggal keberangkatan',
                          onTap: _selectDate,
                        ),

                        const SizedBox(height: 16),

                        // Button "Cari Tiket"
                        Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x59FF383C),
                                blurRadius: 14,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: _navigateToTripTickets,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF2D36),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              padding: EdgeInsets.zero,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 17,
                                  height: 17,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.8,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'Cari Tiket',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Support section: ▪ ▪ Butuh bantuan? Hubungi Support
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Menghubungi Customer Support...'),
                          duration: Duration(milliseconds: 1500),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Container(
                          width: 4,
                          height: 7,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF383C),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          width: 4,
                          height: 7,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF383C),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Butuh bantuan? Hubungi Support',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF6B7280),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFF0F1F5), width: 1.0)),
          boxShadow: [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(
                      index: 0,
                      icon: Icons.home_outlined,
                      label: 'Beranda',
                      isActive: _selectedBottomNavIndex == 0,
                    ),
                    _buildNavItem(
                      index: 1,
                      icon: Icons.confirmation_number_outlined,
                      label: 'Tiket Saya',
                      isActive: _selectedBottomNavIndex == 1,
                    ),
                    _buildNavItem(
                      index: 2,
                      icon: Icons.assignment_outlined,
                      label: 'Booking Saya',
                      isActive: _selectedBottomNavIndex == 2,
                    ),
                    _buildNavItem(
                      index: 3,
                      icon: Icons.account_circle_outlined,
                      label: 'Akun',
                      isActive: _selectedBottomNavIndex == 3,
                    ),
                  ],
                ),
              ),
              Center(
                child: Container(
                  width: 134,
                  height: 4.5,
                  margin: const EdgeInsets.only(bottom: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD1D5DB),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedBottomNavIndex = index;
        });
        if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
          );
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFFFF0F0) : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 22,
              color: isActive
                  ? const Color(0xFFFF383C)
                  : const Color(0xFF9CA3AF),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive
                  ? const Color(0xFFFF383C)
                  : const Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    );
  }

  /// Bottom sheet pilihan titik pickup / drop off.
  /// Daftar titik berbeda untuk setiap kota yang dipilih.
  void _showLocationPicker({
    required String title,
    required String city,
    required String selected,
    required ValueChanged<String> onSelected,
  }) {
    final locations = isPickup
        ? const [
            'Taman Cerdas Salatiga',
            'Terminal Tingkir Salatiga',
            'Pool Salatiga',
            'Terminal Terboyo Semarang',
            'Pool Solo',
          ]
        : const [
            'Pulau Moyo',
            'Terminal Mengwi Denpasar',
            'Pool Denpasar',
            'Bandara Ngurah Rai',
            'Sanur Denpasar',
          ];
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(sheetContext).size.height * 0.7,
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  child: Text(
                    'Titik tersedia di kota $city',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ),
                const Divider(height: 1, color: Color(0xFFF0F1F5)),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    itemCount: locations.length,
                    separatorBuilder: (_, _) => const Divider(
                      height: 1,
                      indent: 20,
                      endIndent: 20,
                      color: Color(0xFFF0F1F5),
                    ),
                    itemBuilder: (context, index) {
                      final loc = locations[index];
                      final isSelected = loc.name == selected;
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 4,
                        ),
                        leading: Container(
                          width: 36,
                          height: 36,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFF0F0),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.location_on_outlined,
                            color: Color(0xFFFF383C),
                            size: 19,
                          ),
                        ),
                        title: Text(
                          loc.name,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? const Color(0xFFFF383C)
                                : const Color(0xFF111827),
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text(
                            loc.address,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6B7280),
                              height: 1.35,
                            ),
                          ),
                        ),
                        trailing: isSelected
                            ? const Icon(
                                Icons.check_circle_rounded,
                                color: Color(0xFFFF383C),
                                size: 22,
                              )
                            : null,
                        onTap: () {
                          onSelected(loc.name);
                          Navigator.pop(sheetContext);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FormFieldCard extends StatelessWidget {
  final Widget icon;
  final String label;
  final String value;
  final bool isPlaceholder;
  final VoidCallback onTap;

  const _FormFieldCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.isPlaceholder,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.0),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Row(
              children: [
                icon,
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: Color(0xFF8C97A8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 13.5,
                          color: isPlaceholder
                              ? const Color(0xFF9CA3AF)
                              : const Color(0xFF1F2937),
                          fontWeight: isPlaceholder
                              ? FontWeight.w400
                              : FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFF9CA3AF),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
