/// Data titik penjemputan (pickup) & titik penurunan (drop off) per kota,
/// serta helper format yang dipakai di beberapa halaman.
class LocationPoint {
  final String name;
  final String address;

  const LocationPoint({required this.name, required this.address});
}

/// Placeholder yang dipakai di dashboard.
const String kDepartureCityPlaceholder = 'Pilih Kota Keberangkatan';
const String kDestinationCityPlaceholder = 'Pilih Kota Tujuan';
const String kPickupPlaceholder = 'Pilih Pickup Point';
const String kDropOffPlaceholder = 'Pilih Drop Off Point';

/// Harga tiket per kursi.
const int kSeatPrice = 600000;

/// Nama kelas bus & jadwal (sesuai desain).
const String kBusClassName = 'STADIUM SLEEPER I';
const String kDepartureTime = '13:43';
const String kArrivalTime = '06:13';

/// Daftar titik (pickup/drop off) untuk tiap kota.
/// Daftar yang sama dipakai untuk pickup (kota keberangkatan) maupun
/// drop off (kota tujuan) sehingga tukar kota tetap valid.
const Map<String, List<LocationPoint>> kCityPoints = {
  'Salatiga': [
    LocationPoint(
      name: 'Taman Cerdas Salatiga',
      address:
          'Old Salatiga bus station, Sidorejo Lor, Kec. Sidorejo, Kota Salatiga, Jawa Tengah, Indonesia',
    ),
    LocationPoint(
      name: 'Terminal Tingkir Salatiga',
      address:
          'Jl. Lingkar Selatan, Tingkir Tengah, Kec. Tingkir, Kota Salatiga, Jawa Tengah 50743',
    ),
    LocationPoint(
      name: 'Pool FN Salatiga',
      address:
          'Jl. Diponegoro No. 88, Sidorejo Lor, Kec. Sidorejo, Kota Salatiga, Jawa Tengah 50714',
    ),
  ],
  'Semarang': [
    LocationPoint(
      name: 'Terminal Terboyo Semarang',
      address:
          'Jl. Kaligawe Raya, Terboyo Kulon, Kec. Genuk, Kota Semarang, Jawa Tengah 50112',
    ),
    LocationPoint(
      name: 'Terminal Mangkang',
      address:
          'Jl. Walisongo KM 9, Mangkang Kulon, Kec. Tugu, Kota Semarang, Jawa Tengah 50155',
    ),
    LocationPoint(
      name: 'Pool FN Banyumanik',
      address:
          'Jl. Setiabudi No. 140, Srondol Wetan, Kec. Banyumanik, Kota Semarang, Jawa Tengah 50263',
    ),
  ],
  'Solo': [
    LocationPoint(
      name: 'Terminal Tirtonadi Solo',
      address:
          'Jl. Ahmad Yani No. 262, Gilingan, Kec. Banjarsari, Kota Surakarta, Jawa Tengah 57134',
    ),
    LocationPoint(
      name: 'Pool FN Kartasura',
      address:
          'Jl. Ahmad Yani No. 1, Pabelan, Kec. Kartasura, Kab. Sukoharjo, Jawa Tengah 57162',
    ),
    LocationPoint(
      name: 'Stasiun Solo Balapan',
      address:
          'Jl. Wolter Monginsidi No. 112, Kestalan, Kec. Banjarsari, Kota Surakarta, Jawa Tengah 57133',
    ),
  ],
  'Malang': [
    LocationPoint(
      name: 'Terminal Arjosari Malang',
      address:
          'Jl. Raden Intan No. 1, Arjosari, Kec. Blimbing, Kota Malang, Jawa Timur 65126',
    ),
    LocationPoint(
      name: 'Pool FN Malang',
      address:
          'Jl. Soekarno Hatta No. 25, Jatimulyo, Kec. Lowokwaru, Kota Malang, Jawa Timur 65141',
    ),
    LocationPoint(
      name: 'Alun-Alun Kota Batu',
      address: 'Jl. Munif, Sisir, Kec. Batu, Kota Batu, Jawa Timur 65314',
    ),
  ],
  'Bekasi': [
    LocationPoint(
      name: 'Terminal Bekasi',
      address:
          'Jl. Cut Meutia, Margahayu, Kec. Bekasi Timur, Kota Bekasi, Jawa Barat 17113',
    ),
    LocationPoint(
      name: 'Pool FN Bekasi Barat',
      address:
          'Jl. Ahmad Yani No. 10, Marga Jaya, Kec. Bekasi Selatan, Kota Bekasi, Jawa Barat 17141',
    ),
    LocationPoint(
      name: 'Summarecon Mall Bekasi',
      address:
          'Jl. Boulevard Ahmad Yani, Marga Mulya, Kec. Bekasi Utara, Kota Bekasi, Jawa Barat 17142',
    ),
  ],
  'Jakarta': [
    LocationPoint(
      name: 'Terminal Kampung Rambutan',
      address:
          'Jl. Lingkar Luar Selatan, Rambutan, Kec. Ciracas, Jakarta Timur, DKI Jakarta 13830',
    ),
    LocationPoint(
      name: 'Terminal Kalideres',
      address:
          'Jl. Daan Mogot, Kalideres, Kec. Kalideres, Jakarta Barat, DKI Jakarta 11840',
    ),
    LocationPoint(
      name: 'Pool FN Cawang',
      address:
          'Jl. Mayjen Sutoyo No. 5, Cawang, Kec. Kramat Jati, Jakarta Timur, DKI Jakarta 13630',
    ),
  ],
  'Tangerang': [
    LocationPoint(
      name: 'Terminal Poris Plawad',
      address:
          'Jl. Benteng Betawi, Poris Plawad, Kec. Cipondoh, Kota Tangerang, Banten 15141',
    ),
    LocationPoint(
      name: 'Pool FN BSD',
      address:
          'Jl. Pahlawan Seribu, Lengkong Gudang, Kec. Serpong, Kota Tangerang Selatan, Banten 15321',
    ),
    LocationPoint(
      name: 'Bandara Soekarno-Hatta',
      address: 'Pajang, Kec. Benda, Kota Tangerang, Banten 15126',
    ),
  ],
  'Blitar': [
    LocationPoint(
      name: 'Terminal Patria Blitar',
      address:
          'Jl. Kalimantan, Bendogerit, Kec. Sananwetan, Kota Blitar, Jawa Timur 66133',
    ),
    LocationPoint(
      name: 'Pool FN Blitar',
      address:
          'Jl. Merdeka No. 50, Kepanjen Kidul, Kec. Kepanjenkidul, Kota Blitar, Jawa Timur 66117',
    ),
    LocationPoint(
      name: 'Makam Bung Karno',
      address:
          'Jl. Ir. Soekarno No. 152, Bendogerit, Kec. Sananwetan, Kota Blitar, Jawa Timur 66133',
    ),
  ],
  'Denpasar': [
    LocationPoint(
      name: 'Pool Bus FN Online Ticketing Pulau Moyo',
      address:
          'Jl. Pulau Moyo No. 99B, Pedungan, Denpasar Selatan, Kota Denpasar, Bali 80223, Indonesia',
    ),
    LocationPoint(
      name: 'Terminal Mengwi',
      address:
          'Jl. Raya Mengwi - Mengwitani, Mengwi, Kec. Mengwi, Kab. Badung, Bali 80351',
    ),
    LocationPoint(
      name: 'Terminal Ubung Denpasar',
      address:
          'Jl. Cokroaminoto, Ubung, Kec. Denpasar Utara, Kota Denpasar, Bali 80116',
    ),
  ],
  'Bekasi Timur': [
    LocationPoint(
      name: 'Terminal Bekasi Timur',
      address:
          'Jl. Ir. H. Juanda, Margahayu, Kec. Bekasi Timur, Kota Bekasi, Jawa Barat 17113',
    ),
    LocationPoint(
      name: 'Bekasi Timur Regency',
      address:
          'Jl. Bekasi Timur Regency Raya, Cimuning, Kec. Mustika Jaya, Kota Bekasi, Jawa Barat 17155',
    ),
    LocationPoint(
      name: 'Stasiun Bekasi Timur',
      address:
          'Jl. Ir. H. Juanda, Duren Jaya, Kec. Bekasi Timur, Kota Bekasi, Jawa Barat 17111',
    ),
  ],
  'Pulogebang': [
    LocationPoint(
      name: 'Terminal Terpadu Pulo Gebang',
      address:
          'Jl. Sentra Primer Baru Timur, Pulo Gebang, Kec. Cakung, Jakarta Timur, DKI Jakarta 13950',
    ),
    LocationPoint(
      name: 'Pool FN Cakung',
      address:
          'Jl. Raya Bekasi KM 22, Cakung Barat, Kec. Cakung, Jakarta Timur, DKI Jakarta 13910',
    ),
    LocationPoint(
      name: 'Mall Pulo Gebang',
      address:
          'Jl. Pulo Gebang Permai, Pulo Gebang, Kec. Cakung, Jakarta Timur, DKI Jakarta 13950',
    ),
  ],
  'Depok': [
    LocationPoint(
      name: 'Terminal Jatijajar Depok',
      address:
          'Jl. Raya Bogor KM 33, Jatijajar, Kec. Tapos, Kota Depok, Jawa Barat 16451',
    ),
    LocationPoint(
      name: 'Margo City Depok',
      address:
          'Jl. Margonda Raya No. 358, Kemiri Muka, Kec. Beji, Kota Depok, Jawa Barat 16423',
    ),
    LocationPoint(
      name: 'Pool FN Cimanggis',
      address:
          'Jl. Raya Jakarta-Bogor KM 30, Mekarsari, Kec. Cimanggis, Kota Depok, Jawa Barat 16952',
    ),
  ],
  'Tasikmalaya': [
    LocationPoint(
      name: 'Terminal Indihiang Tasikmalaya',
      address:
          'Jl. Ir. H. Juanda, Sukamaju Kidul, Kec. Indihiang, Kota Tasikmalaya, Jawa Barat 46151',
    ),
    LocationPoint(
      name: 'Pool FN Tasikmalaya',
      address:
          'Jl. HZ. Mustofa No. 120, Tugujaya, Kec. Cihideung, Kota Tasikmalaya, Jawa Barat 46126',
    ),
    LocationPoint(
      name: 'Masjid Agung Tasikmalaya',
      address:
          'Jl. Otto Iskandardinata, Empangsari, Kec. Tawang, Kota Tasikmalaya, Jawa Barat 46113',
    ),
  ],
  'Bandung': [
    LocationPoint(
      name: 'Terminal Leuwi Panjang',
      address:
          'Jl. Soekarno-Hatta No. 205, Situsaeur, Kec. Bojongloa Kidul, Kota Bandung, Jawa Barat 40233',
    ),
    LocationPoint(
      name: 'Terminal Cicaheum',
      address:
          'Jl. Jenderal Ahmad Yani, Cicaheum, Kec. Kiaracondong, Kota Bandung, Jawa Barat 40282',
    ),
    LocationPoint(
      name: 'Pool FN Pasteur',
      address:
          'Jl. Dr. Djunjunan No. 77, Pasteur, Kec. Sukajadi, Kota Bandung, Jawa Barat 40161',
    ),
  ],
  'Karanganyar': [
    LocationPoint(
      name: 'Terminal Karanganyar',
      address:
          'Jl. Lawu, Bejen, Kec. Karanganyar, Kab. Karanganyar, Jawa Tengah 57716',
    ),
    LocationPoint(
      name: 'Alun-Alun Karanganyar',
      address:
          'Jl. Lawu No. 385, Cangakan, Kec. Karanganyar, Kab. Karanganyar, Jawa Tengah 57712',
    ),
    LocationPoint(
      name: 'Pool FN Palur',
      address:
          'Jl. Raya Palur KM 6, Ngringo, Kec. Jaten, Kab. Karanganyar, Jawa Tengah 57731',
    ),
  ],
  'Kediri': [
    LocationPoint(
      name: 'Terminal Tamanan Kediri',
      address:
          'Jl. Semeru, Tamanan, Kec. Mojoroto, Kota Kediri, Jawa Timur 64116',
    ),
    LocationPoint(
      name: 'Simpang Lima Gumul',
      address: 'Tugurejo, Kec. Ngasem, Kab. Kediri, Jawa Timur 64182',
    ),
    LocationPoint(
      name: 'Pool FN Kediri',
      address:
          'Jl. Hayam Wuruk No. 40, Dandangan, Kec. Kota, Kota Kediri, Jawa Timur 64122',
    ),
  ],
  'Surabaya': [
    LocationPoint(
      name: 'Terminal Purabaya (Bungurasih)',
      address:
          'Jl. Letjen Sutoyo, Bungurasih, Kec. Waru, Kab. Sidoarjo, Jawa Timur 61256',
    ),
    LocationPoint(
      name: 'Terminal Tambak Osowilangun',
      address:
          'Jl. Tambak Osowilangun, Tambak Osowilangon, Kec. Benowo, Kota Surabaya, Jawa Timur 60191',
    ),
    LocationPoint(
      name: 'Pool FN Surabaya',
      address:
          'Jl. Ahmad Yani No. 200, Gayungan, Kec. Gayungan, Kota Surabaya, Jawa Timur 60235',
    ),
  ],
  'Madiun': [
    LocationPoint(
      name: 'Terminal Purboyo Madiun',
      address:
          'Jl. Basuki Rahmat, Manguharjo, Kec. Manguharjo, Kota Madiun, Jawa Timur 63129',
    ),
    LocationPoint(
      name: 'Alun-Alun Kota Madiun',
      address:
          'Jl. Pahlawan, Kartoharjo, Kec. Kartoharjo, Kota Madiun, Jawa Timur 63117',
    ),
    LocationPoint(
      name: 'Pool FN Madiun',
      address:
          'Jl. Panglima Sudirman No. 15, Kejuron, Kec. Taman, Kota Madiun, Jawa Timur 63133',
    ),
  ],
};

/// Mengembalikan daftar titik untuk kota tertentu.
/// Jika kota tidak ada di data, dibuatkan titik umum berdasarkan nama kota.
List<LocationPoint> pointsForCity(String city) {
  final points = kCityPoints[city];
  if (points != null) return points;
  return [
    LocationPoint(
      name: 'Terminal $city',
      address: 'Terminal utama Kota $city, Indonesia',
    ),
    LocationPoint(
      name: 'Pool FN $city',
      address: 'Pool Bus FN Online Ticketing, Kota $city, Indonesia',
    ),
  ];
}

/// Mencari detail titik (nama + alamat) dari kota & nama titik yang dipilih.
LocationPoint findPoint(String city, String pointName) {
  for (final p in pointsForCity(city)) {
    if (p.name == pointName) return p;
  }
  return LocationPoint(name: pointName, address: 'Kota $city, Indonesia');
}

/// Format angka ke Rupiah, contoh: 600000 -> Rp600.000
String formatRupiah(int value) {
  final digits = value.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    final remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) buffer.write('.');
  }
  return 'Rp$buffer';
}

const List<String> _shortMonths = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

/// Format tanggal singkat, contoh: 22 Okt 2026
String formatShortDate(DateTime date) =>
    '${date.day} ${_shortMonths[date.month - 1]} ${date.year}';
