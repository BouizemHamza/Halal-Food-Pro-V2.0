// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get verse =>
      'Wahai orang-orang yang beriman! Makanlah dari rezeki yang baik yang Kami berikan kepada kamu dan bersyukurlah kepada Allah, jika kamu hanya menyembah kepada-Nya';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Pindai barcode produk';

  @override
  String get step2 => 'Periksa status produk';

  @override
  String get step3 => 'Cari aditif makanan untuk memeriksa statusnya';

  @override
  String get isItHalal => 'Halal?';

  @override
  String get isItMushbooh => 'Syubhat?';

  @override
  String get isItHaram => 'Haram?';

  @override
  String get start => 'Mulai';

  @override
  String get scanBarcode => 'Pindai barcode';

  @override
  String get enterBarcode => 'Masukkan barcode';

  @override
  String get orElse => 'Atau masukkan barcode secara manual';

  @override
  String get barcodeScanning => 'Pemindaian barcode';

  @override
  String get scanning => 'Memindai...';

  @override
  String get noResult => 'Tidak ada hasil';

  @override
  String get sorry => 'Mohon maaf';

  @override
  String get productNotFound => 'Kami tidak dapat menemukan produk';

  @override
  String get ingredientsNotFound =>
      'Produk ini tidak memiliki data komposisi bahan';

  @override
  String get reason => 'Penyebabnya mungkin:';

  @override
  String get reason1 =>
      '1. Terjadi kesalahan saat memindai atau mengetik barcode.';

  @override
  String get reason2 => '2. Produk tidak tersedia dalam basis data.';

  @override
  String get reason3 =>
      '3. Mungkin ada gangguan sementara pada server basis data.';

  @override
  String get reason4 => '4. Mungkin ada masalah pada koneksi internet Anda.';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get or => 'Atau';

  @override
  String get takeIngredientsPicture => 'Ambil foto komposisi bahan';

  @override
  String get ingredientsImagePreview => 'Pratinjau gambar komposisi bahan';

  @override
  String get ingredientsLang => 'Bahasa komposisi bahan:';

  @override
  String get enterProductName => 'Masukkan nama produk';

  @override
  String get productNameError => 'Nama produk tidak boleh kosong!';

  @override
  String get cropImage => 'Potong gambar';

  @override
  String get uploadIngredientsImage => 'Unggah gambar komposisi bahan';

  @override
  String get error => 'Kesalahan';

  @override
  String get errorOccurred =>
      'Terjadi kesalahan saat mengunggah gambar, silakan coba lagi nanti.';

  @override
  String get confirmIngredients => 'Konfirmasi komposisi bahan';

  @override
  String get save => 'Simpan';

  @override
  String get ingredientsTextError => 'Komposisi bahan tidak boleh kosong!';

  @override
  String get searchAdditives => 'Cari aditif berdasarkan Nomor E...';

  @override
  String get additiveNotFound => 'Aditif tidak ditemukan';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Syubhat';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Aditif Produk';

  @override
  String get productIngredients => 'Komposisi Produk';

  @override
  String get productFetchError => 'Terjadi kesalahan, silakan coba lagi nanti.';

  @override
  String get aboutApp => 'Tentang aplikasi';

  @override
  String get explanation => 'Penjelasan istilah';

  @override
  String get howToUse => 'Cara penggunaan';

  @override
  String get usagePolicy => 'Kebijakan Penggunaan';

  @override
  String get donate => 'Dukung kami';

  @override
  String get thanksForSupporting => 'Terima kasih telah mendukung kami';

  @override
  String get donateWithPaypal => 'Donasi melalui PayPal';

  @override
  String get share => 'Bagikan “Halal Food Pro” kepada orang lain';
}
