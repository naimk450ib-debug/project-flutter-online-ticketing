import 'package:flutter/material.dart';

import 'location_data.dart';
import 'seat_selection_page.dart';
import 'user_session.dart';

const Color _kRed = Color(0xFFFF383C);
const Color _kDark = Color(0xFF111827);
const Color _kGrey = Color(0xFF6B7280);
const Color _kLightGrey = Color(0xFF8C97A8);
const Color _kBorder = Color(0xFFE5E7EB);
const Color _kPink = Color(0xFFFFF0F0);
const Color _kGreen = Color(0xFF16A34A);

/// Halaman Fasilitas / "Detail & Pembayaran".
class FacilityPage extends StatefulWidget {
  final String departureCity;
  final String destinationCity;
  final String pickupPoint;
  final String dropOffPoint;
  final String departureDate;
  final DateTime departureDateTime;

  const FacilityPage({
    super.key,
    required this.departureCity,
    required this.destinationCity,
    required this.pickupPoint,
    required this.dropOffPoint,
    required this.departureDate,
    required this.departureDateTime,
  });

  @override
  State<FacilityPage> createState() => _FacilityPageState();
}

class _FacilityPageState extends State<FacilityPage> {
  List<String> _selectedSeats = [];

  String get _routeLabel =>
      '${widget.departureCity.toUpperCase()} - ${widget.destinationCity.toUpperCase()}';

  int get _totalPrice =>
      _selectedSeats.isEmpty ? kSeatPrice : kSeatPrice * _selectedSeats.length;

  Future<void> _openSeatSelection() async {
    final result = await Navigator.push<List<String>>(
      context,
      MaterialPageRoute(
        builder: (_) => SeatSelectionPage(
          departureCity: widget.departureCity,
          destinationCity: widget.destinationCity,
          departureDateTime: widget.departureDateTime,
          initialSelectedSeats: _selectedSeats,
        ),
      ),
    );
    if (result != null && mounted) {
      setState(() => _selectedSeats = List.of(result));
    }
  }

  void _completePayment() {
    if (_selectedSeats.isEmpty) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan pilih tempat duduk terlebih dahulu'),
          duration: Duration(milliseconds: 1500),
        ),
      );
      return;
    }

    showDialog<void>(
      context: context,
      // Pop up hanya bisa ditutup lewat tombol X
      barrierDismissible: false,
      barrierColor: const Color(0x99000000),
      builder: (dialogContext) => PopScope(
        canPop: false,
        child: _PaymentSuccessDialog(
          departureCity: widget.departureCity,
          destinationCity: widget.destinationCity,
          pickupPoint: widget.pickupPoint,
          dropOffPoint: widget.dropOffPoint,
          departureDate: widget.departureDate,
          seats: _selectedSeats,
          onClose: () {
            // Tutup pop up lalu kembali ke dashboard
            Navigator.of(dialogContext).popUntil((route) => route.isFirst);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pickup = findPoint(widget.departureCity, widget.pickupPoint);
    final dropOff = findPoint(widget.destinationCity, widget.dropOffPoint);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.12, 0.13, 1.0],
            colors: [
              Color(0xFFFFF7F7),
              Color(0xFFFFF7F7),
              Color(0xFFF6F7FB),
              Color(0xFFF6F7FB),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                child: Row(
                  children: [
                    _CircleBackButton(onTap: () => Navigator.pop(context)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Detail & Pembayaran',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: _kDark,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTripSummaryCard(),
                      if (UserSession.showPassengerInfo) ...[
                        const SizedBox(height: 14),
                        _buildPassengerCard(),
                      ],
                      const SizedBox(height: 14),
                      _buildFacilitiesCard(),
                      const SizedBox(height: 14),
                      _buildRouteCard(),
                      const SizedBox(height: 22),

                      // Titik keberangkatan
                      const _SectionTitle('Titik keberangkatan'),
                      const SizedBox(height: 4),
                      const _SectionSubtitle(
                        'Pilih titik keberangkatan yang terdekat dengan lokasi Anda.',
                      ),
                      const SizedBox(height: 12),
                      _buildDepartureCard(pickup),
                      const SizedBox(height: 22),

                      // Titik kedatangan
                      const _SectionTitle('Titik kedatangan'),
                      const SizedBox(height: 4),
                      const _SectionSubtitle(
                        'Waktu yang tertera adalah estimasi waktu kedatangan.',
                      ),
                      const SizedBox(height: 12),
                      _buildArrivalCard(dropOff),
                      const SizedBox(height: 14),

                      _buildSeatCard(),
                      const SizedBox(height: 14),
                      _buildPaymentSummaryCard(),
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

  // ---------------------------------------------------------------------------
  // Sections
  // ---------------------------------------------------------------------------

  Widget _buildTripSummaryCard() {
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _CodeBadge(),
              const SizedBox(width: 8),
              const Text(
                kBusClassName,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: _kDark,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Flexible(
                child: Text(
                  widget.departureCity,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: _kDark,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: _kDark,
                  size: 22,
                ),
              ),
              Flexible(
                child: Text(
                  widget.destinationCity,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: _kDark,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.calendar_month_outlined, color: _kRed, size: 16),
              const SizedBox(width: 6),
              Text(
                widget.departureDate,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: _kGrey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _routeLabel,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: _kLightGrey,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPassengerCard() {
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle('Informasi Penumpang'),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _kBorder),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.person_outline_rounded,
                  color: _kRed,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Nama Pengguna',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: _kLightGrey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        UserSession.userName,
                        style: const TextStyle(
                          fontSize: 14.5,
                          color: _kDark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.verified_rounded, color: _kGreen, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFacilitiesCard() {
    const facilities = <(IconData, String)>[
      (Icons.ac_unit_rounded, 'AC'),
      (Icons.bed_outlined, 'Bantal (Pillow)'),
      (Icons.videocam_outlined, 'CCTV'),
      (Icons.local_cafe_outlined, 'Cup Holder'),
      (Icons.water_drop_outlined, 'Dispenser'),
    ];

    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle('Kelebihan Fasilitas'),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = (constraints.maxWidth - 12) / 2;
              return Wrap(
                spacing: 12,
                runSpacing: 14,
                children: [
                  for (final f in facilities)
                    SizedBox(
                      width: itemWidth,
                      child: Row(
                        children: [
                          Icon(f.$1, color: _kGrey, size: 19),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              f.$2,
                              style: const TextStyle(
                                fontSize: 13,
                                color: _kDark,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRouteCard() {
    return _WhiteCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: _kPink,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.alt_route_rounded, color: _kRed, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Rute perjalanan',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: _kLightGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _routeLabel,
                  style: const TextStyle(
                    fontSize: 14,
                    color: _kDark,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDepartureCard(LocationPoint point) {
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: _kPink,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFFFD5D6)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.access_time_rounded, color: _kRed, size: 14),
                    SizedBox(width: 5),
                    Text(
                      kDepartureTime,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: _kRed,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                formatRupiah(kSeatPrice),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _kDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  point.name,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: _kDark,
                  ),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: _kLightGrey),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            point.address,
            style: const TextStyle(fontSize: 12, color: _kGrey, height: 1.45),
          ),
        ],
      ),
    );
  }

  Widget _buildArrivalCard(LocationPoint point) {
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.access_time_filled_rounded, color: _kDark, size: 16),
              SizedBox(width: 6),
              Text(
                kArrivalTime,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: _kDark,
                ),
              ),
              SizedBox(width: 8),
              Text(
                'Estimasi tiba',
                style: TextStyle(fontSize: 11.5, color: _kLightGrey),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            point.name,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: _kDark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            point.address,
            style: const TextStyle(fontSize: 12, color: _kGrey, height: 1.45),
          ),
        ],
      ),
    );
  }

  Widget _buildSeatCard() {
    final hasSeat = _selectedSeats.isNotEmpty;
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle('Pilih tempat duduk'),
          const SizedBox(height: 6),
          if (!hasSeat)
            const Text(
              'Anda belum pilih tempat duduk.',
              style: TextStyle(fontSize: 12.5, color: _kGrey),
            )
          else ...[
            Text(
              '${_selectedSeats.length} kursi dipilih',
              style: const TextStyle(fontSize: 12.5, color: _kGrey),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final seat in _selectedSeats) _SeatChip(label: seat),
              ],
            ),
          ],
          const SizedBox(height: 14),
          _PrimaryButton(
            label: hasSeat ? 'Ubah Tempat Duduk' : 'Pilih Tempat Duduk',
            onTap: _openSeatSelection,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSummaryCard() {
    final hasSeat = _selectedSeats.isNotEmpty;
    return _WhiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle('Ringkasan Pembayaran'),
          const SizedBox(height: 12),
          _SummaryRow(
            label: 'Tempat duduk',
            value: hasSeat ? _selectedSeats.join(', ') : 'Belum dipilih',
            valueColor: hasSeat ? _kDark : _kLightGrey,
          ),
          const SizedBox(height: 8),
          _SummaryRow(
            label: 'Harga per kursi',
            value: formatRupiah(kSeatPrice),
          ),
          if (hasSeat) ...[
            const SizedBox(height: 8),
            _SummaryRow(
              label: 'Jumlah kursi',
              value: '${_selectedSeats.length} kursi',
            ),
          ],
          const SizedBox(height: 10),
          const Divider(height: 1, color: Color(0xFFF0F1F5)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Total tagihan',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _kDark,
                  ),
                ),
              ),
              Text(
                formatRupiah(_totalPrice),
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: _kDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          hasSeat
              ? _PrimaryButton(
                  label: 'Selesaikan Pembayaran',
                  onTap: _completePayment,
                )
              : _OutlinedRedButton(
                  label: 'Selesaikan Pembayaran',
                  onTap: _completePayment,
                ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Pop up pembayaran berhasil
// -----------------------------------------------------------------------------

class _PaymentSuccessDialog extends StatelessWidget {
  final String departureCity;
  final String destinationCity;
  final String pickupPoint;
  final String dropOffPoint;
  final String departureDate;
  final List<String> seats;
  final VoidCallback onClose;

  const _PaymentSuccessDialog({
    required this.departureCity,
    required this.destinationCity,
    required this.pickupPoint,
    required this.dropOffPoint,
    required this.departureDate,
    required this.seats,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final total = kSeatPrice * seats.length;

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8F8EE),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle_rounded,
                      color: _kGreen,
                      size: 38,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: Text(
                    'Pembayaran Berhasil',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: _kDark,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Center(
                  child: Text(
                    'Tiket Anda sudah terbit. Selamat menikmati perjalanan!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.5, color: _kGrey),
                  ),
                ),
                const SizedBox(height: 18),

                // Ringkasan perjalanan
                const _DialogLabel('Ringkasan Perjalanan'),
                const SizedBox(height: 8),
                _DialogBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          _CodeBadge(),
                          SizedBox(width: 8),
                          Text(
                            kBusClassName,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: _kDark,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$departureCity → $destinationCity',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: _kDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$departureDate · $kDepartureTime',
                        style: const TextStyle(fontSize: 12, color: _kGrey),
                      ),
                      const SizedBox(height: 12),
                      _PointLine(
                        icon: Icons.radio_button_checked,
                        title: 'Berangkat · $kDepartureTime',
                        value: pickupPoint,
                      ),
                      const SizedBox(height: 8),
                      _PointLine(
                        icon: Icons.location_on_rounded,
                        title: 'Tiba · $kArrivalTime (estimasi)',
                        value: dropOffPoint,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // Tempat duduk
                const _DialogLabel('Tempat Duduk'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final s in seats) _SeatChip(label: s)],
                ),
                const SizedBox(height: 14),

                // Ringkasan pembayaran
                const _DialogLabel('Ringkasan Pembayaran'),
                const SizedBox(height: 8),
                _DialogBox(
                  child: Column(
                    children: [
                      _SummaryRow(
                        label: 'Harga per kursi',
                        value: formatRupiah(kSeatPrice),
                      ),
                      const SizedBox(height: 8),
                      _SummaryRow(
                        label: 'Jumlah kursi',
                        value: '${seats.length} kursi',
                      ),
                      const SizedBox(height: 10),
                      const Divider(height: 1, color: _kBorder),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Total dibayar',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: _kDark,
                              ),
                            ),
                          ),
                          Text(
                            formatRupiah(total),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: _kRed,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Tanda LUNAS
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F8EE),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _kGreen, width: 1.6),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified_rounded, color: _kGreen, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'LUNAS',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: _kGreen,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Tombol X (satu-satunya cara menutup pop up)
          Positioned(
            top: 6,
            right: 6,
            child: IconButton(
              tooltip: 'Tutup',
              onPressed: onClose,
              icon: const Icon(Icons.close_rounded, color: _kDark, size: 24),
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Reusable widgets
// -----------------------------------------------------------------------------

class _WhiteCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const _WhiteCard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _CircleBackButton extends StatelessWidget {
  final VoidCallback onTap;

  const _CircleBackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFF0F1F5), width: 1.2),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(Icons.arrow_back, color: _kDark, size: 20),
      ),
    );
  }
}

class _CodeBadge extends StatelessWidget {
  const _CodeBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: _kRed,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Text(
        'SMG',
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15.5,
        fontWeight: FontWeight.w800,
        color: _kDark,
        letterSpacing: -0.2,
      ),
    );
  }
}

class _SectionSubtitle extends StatelessWidget {
  final String text;

  const _SectionSubtitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(fontSize: 12.5, color: _kGrey, height: 1.4),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor = _kDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: _kGrey)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ),
      ],
    );
  }
}

class _SeatChip extends StatelessWidget {
  final String label;

  const _SeatChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _kPink,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFFC9CB)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.event_seat_rounded, color: _kRed, size: 15),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: _kRed,
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _PrimaryButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40FF383C),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF2D36),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _OutlinedRedButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _OutlinedRedButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: const Color(0xFFFFF5F5),
          foregroundColor: _kRed,
          side: const BorderSide(color: Color(0xFFFF8A8C), width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _DialogLabel extends StatelessWidget {
  final String text;

  const _DialogLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w800,
        color: _kDark,
      ),
    );
  }
}

class _DialogBox extends StatelessWidget {
  final Widget child;

  const _DialogBox({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _kBorder),
      ),
      child: child,
    );
  }
}

class _PointLine extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _PointLine({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, color: _kRed, size: 16),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 11, color: _kLightGrey),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: _kDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
