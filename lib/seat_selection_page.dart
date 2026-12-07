import 'package:flutter/material.dart';

import 'location_data.dart';

const Color _kRed = Color(0xFFFF383C);
const Color _kDark = Color(0xFF111827);
const Color _kGrey = Color(0xFF6B7280);
const Color _kLightGrey = Color(0xFF9CA3AF);
const Color _kBorder = Color(0xFFE5E7EB);

/// Data satu kursi.
class SeatInfo {
  final String name;
  final bool occupied;

  const SeatInfo(this.name, {this.occupied = false});
}

/// 10 kursi di lantai bawah.
const List<SeatInfo> kLowerDeckSeats = [
  SeatInfo('KARTAMARMA', occupied: true),
  SeatInfo('BURISRAWA'),
  SeatInfo('DURSASANA'),
  SeatInfo('SRIKANDI', occupied: true),
  SeatInfo('DURYUDANA'),
  SeatInfo('DORNA'),
  SeatInfo('SENGKUNI'),
  SeatInfo('KARNA', occupied: true),
  SeatInfo('SALYA'),
  SeatInfo('JAYADRATA'),
];

/// 10 kursi di lantai atas.
const List<SeatInfo> kUpperDeckSeats = [
  SeatInfo('ARJUNA'),
  SeatInfo('BIMA', occupied: true),
  SeatInfo('NAKULA'),
  SeatInfo('SADEWA'),
  SeatInfo('YUDHISTIRA', occupied: true),
  SeatInfo('GATOTKACA'),
  SeatInfo('ABIMANYU'),
  SeatInfo('ANTAREJA'),
  SeatInfo('WISANGGENI', occupied: true),
  SeatInfo('KRESNA'),
];

enum _SeatState { available, occupied, selected }

/// Halaman Pilih Tempat Duduk (lantai bawah & atas, masing-masing 10 kursi).
/// Mengembalikan `List<String>` berisi nama kursi yang dipilih
/// ketika tombol "Lanjut ke Pembayaran" ditekan.
class SeatSelectionPage extends StatefulWidget {
  final String departureCity;
  final String destinationCity;
  final DateTime departureDateTime;
  final List<String> initialSelectedSeats;

  const SeatSelectionPage({
    super.key,
    required this.departureCity,
    required this.destinationCity,
    required this.departureDateTime,
    this.initialSelectedSeats = const [],
  });

  @override
  State<SeatSelectionPage> createState() => _SeatSelectionPageState();
}

class _SeatSelectionPageState extends State<SeatSelectionPage> {
  bool _isUpperDeck = false;
  late final Set<String> _selectedSeats = {...widget.initialSelectedSeats};

  List<SeatInfo> get _currentSeats =>
      _isUpperDeck ? kUpperDeckSeats : kLowerDeckSeats;

  void _toggleSeat(SeatInfo seat) {
    if (seat.occupied) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Kursi ${seat.name} sudah terisi'),
          duration: const Duration(milliseconds: 1200),
        ),
      );
      return;
    }
    setState(() {
      if (!_selectedSeats.remove(seat.name)) {
        _selectedSeats.add(seat.name);
      }
    });
  }

  void _continueToPayment() {
    if (_selectedSeats.isEmpty) return;
    Navigator.pop(context, _selectedSeats.toList());
  }

  @override
  Widget build(BuildContext context) {
    final subtitle =
        '${widget.departureCity} → ${widget.destinationCity} · '
        '${formatShortDate(widget.departureDateTime)} · $kDepartureTime';

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.1, 0.11, 1.0],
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 20, 8),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFF0F1F5),
                            width: 1.2,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: _kDark,
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Pilih Tempat Duduk',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: _kDark,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Info bus & perjalanan
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      kBusClassName,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: _kDark,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12.5, color: _kGrey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              // Tab lantai: Bawah / Atas
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _DeckTabs(
                  isUpperDeck: _isUpperDeck,
                  onChanged: (upper) => setState(() => _isUpperDeck = upper),
                ),
              ),

              const SizedBox(height: 14),

              // Legend
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _LegendItem(state: _SeatState.available, label: 'Tersedia'),
                    _LegendItem(state: _SeatState.occupied, label: 'Terisi'),
                    _LegendItem(state: _SeatState.selected, label: 'Dipilih'),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Denah kursi (bisa di-scroll)
              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFF0F1F5)),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 16,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.fromLTRB(16, 14, 16, 10),
                        child: Row(
                          children: [
                            Icon(
                              Icons.arrow_upward_rounded,
                              size: 15,
                              color: _kDark,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'DEPAN',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: _kDark,
                                letterSpacing: 0.5,
                              ),
                            ),
                            Spacer(),
                            Icon(
                              Icons.donut_large_rounded,
                              size: 18,
                              color: _kGrey,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Sopir',
                              style: TextStyle(fontSize: 11, color: _kGrey),
                            ),
                          ],
                        ),
                      ),
                      const Divider(
                        height: 1,
                        indent: 16,
                        endIndent: 16,
                        color: _kBorder,
                      ),
                      Expanded(
                        child: ListView.builder(
                          // key berbeda agar posisi scroll reset saat ganti lantai
                          key: PageStorageKey(_isUpperDeck ? 'upper' : 'lower'),
                          padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
                          itemCount: (_currentSeats.length / 2).ceil(),
                          itemBuilder: (context, row) {
                            final left = _currentSeats[row * 2];
                            final rightIndex = row * 2 + 1;
                            final right = rightIndex < _currentSeats.length
                                ? _currentSeats[rightIndex]
                                : null;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 18),
                              child: Row(
                                children: [
                                  Expanded(child: _buildSeat(left)),
                                  // Lorong
                                  const SizedBox(width: 40),
                                  Expanded(
                                    child: right == null
                                        ? const SizedBox.shrink()
                                        : _buildSeat(right),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12, top: 4),
                        child: Text(
                          _isUpperDeck
                              ? 'LORONG · LANTAI ATAS'
                              : 'LORONG · LANTAI BAWAH',
                          style: const TextStyle(
                            fontSize: 10,
                            color: _kLightGrey,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Pilih kursi tersedia untuk teman perjalanan Anda.',
                  style: TextStyle(fontSize: 12, color: _kGrey),
                ),
              ),
              const SizedBox(height: 12),

              _buildBottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSeat(SeatInfo seat) {
    final state = seat.occupied
        ? _SeatState.occupied
        : _selectedSeats.contains(seat.name)
        ? _SeatState.selected
        : _SeatState.available;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _toggleSeat(seat),
      child: Column(
        children: [
          _SeatIcon(state: state, width: 46, height: 60),
          const SizedBox(height: 8),
          Text(
            seat.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: state == _SeatState.selected ? _kRed : _kDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            state == _SeatState.occupied
                ? '× Terisi'
                : formatRupiah(kSeatPrice),
            style: const TextStyle(fontSize: 10.5, color: _kGrey),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    final count = _selectedSeats.length;
    final hasSeat = count > 0;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF0F1F5))),
        boxShadow: [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hasSeat
                              ? '$count kursi dipilih'
                              : 'Belum ada kursi dipilih',
                          style: const TextStyle(fontSize: 11.5, color: _kGrey),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          hasSeat
                              ? _selectedSeats.join(', ')
                              : 'Pilih kursi favoritmu',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: _kDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    formatRupiah(kSeatPrice * count),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: hasSeat ? _kRed : _kLightGrey,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: hasSeat ? _continueToPayment : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF2D36),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xFFE5E7EB),
                    disabledForegroundColor: _kLightGrey,
                    elevation: hasSeat ? 4 : 0,
                    shadowColor: const Color(0x66FF383C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Lanjut ke Pembayaran',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Widgets
// -----------------------------------------------------------------------------

class _DeckTabs extends StatelessWidget {
  final bool isUpperDeck;
  final ValueChanged<bool> onChanged;

  const _DeckTabs({required this.isUpperDeck, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF0F4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _tab('Bawah', !isUpperDeck, () => onChanged(false)),
          _tab('Atas', isUpperDeck, () => onChanged(true)),
        ],
      ),
    );
  }

  Widget _tab(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            boxShadow: active
                ? const [
                    BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                  color: active ? _kRed : _kGrey,
                ),
              ),
              if (active) ...[
                const SizedBox(width: 4),
                const Icon(Icons.check_rounded, color: _kRed, size: 16),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final _SeatState state;
  final String label;

  const _LegendItem({required this.state, required this.label});

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color border;
    final Widget mark;
    switch (state) {
      case _SeatState.available:
        bg = Colors.white;
        border = _kRed;
        mark = Container(width: 7, height: 1.6, color: _kRed);
        break;
      case _SeatState.occupied:
        bg = const Color(0xFFE5E7EB);
        border = _kLightGrey;
        mark = const Icon(Icons.close_rounded, size: 11, color: _kGrey);
        break;
      case _SeatState.selected:
        bg = _kRed;
        border = _kRed;
        mark = const Icon(Icons.check_rounded, size: 12, color: Colors.white);
        break;
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 17,
          height: 17,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: border, width: 1.3),
          ),
          alignment: Alignment.center,
          child: mark,
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: _kGrey)),
      ],
    );
  }
}

/// Ikon kursi bus: sandaran kepala di atas + tanda di tengah.
class _SeatIcon extends StatelessWidget {
  final _SeatState state;
  final double width;
  final double height;

  const _SeatIcon({
    required this.state,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color border;
    final Color headrest;
    final Widget mark;

    switch (state) {
      case _SeatState.available:
        bg = Colors.white;
        border = _kRed;
        headrest = const Color(0xFFFFE4E5);
        mark = Container(
          width: 12,
          height: 2,
          decoration: BoxDecoration(
            color: _kRed,
            borderRadius: BorderRadius.circular(1),
          ),
        );
        break;
      case _SeatState.occupied:
        bg = const Color(0xFFE5E7EB);
        border = _kLightGrey;
        headrest = const Color(0xFFF3F4F6);
        mark = const Icon(Icons.close_rounded, size: 18, color: _kGrey);
        break;
      case _SeatState.selected:
        bg = _kRed;
        border = _kRed;
        headrest = const Color(0xFFFF7477);
        mark = const Icon(Icons.check_rounded, size: 22, color: Colors.white);
        break;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border, width: 1.6),
        boxShadow: state == _SeatState.selected
            ? const [
                BoxShadow(
                  color: Color(0x40FF383C),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        children: [
          Container(
            height: 9,
            margin: const EdgeInsets.fromLTRB(6, 5, 6, 0),
            decoration: BoxDecoration(
              color: headrest,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Expanded(child: Center(child: mark)),
        ],
      ),
    );
  }
}
