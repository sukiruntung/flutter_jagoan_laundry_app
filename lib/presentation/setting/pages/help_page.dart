import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/components/custom_appbar.dart';
import 'package:flutter_jagoan_laundry_app/presentation/setting/pages/guide_detail_page.dart';

class HelpPage extends StatefulWidget {
  const HelpPage({super.key});

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<FAQItem> _faqItems = [
    FAQItem(
      category: 'Umum',
      question: 'Bagaimana cara menambah outlet baru?',
      answer:
          'Untuk menambah outlet baru, masuk ke menu Setting > Outlet, lalu tekan tombol "+" di pojok kanan atas. Isi informasi outlet seperti nama, alamat, dan nomor telepon.',
    ),
    FAQItem(
      category: 'Umum',
      question: 'Bagaimana cara mengubah data profil?',
      answer:
          'Masuk ke menu Setting > Profil, lalu tekan tombol "Edit" di pojok kanan atas. Ubah data yang diperlukan dan tekan "Simpan".',
    ),
    FAQItem(
      category: 'Order',
      question: 'Bagaimana cara membuat pesanan baru?',
      answer:
          'Di halaman Home, tekan tombol "Buat Pesanan" atau ikon "+" di pojok kanan atas. Pilih layanan, masukkan detail pelanggan, dan konfirmasi pesanan.',
    ),
    FAQItem(
      category: 'Order',
      question: 'Bagaimana cara mengubah status pesanan?',
      answer:
          'Buka detail pesanan dengan menekan kartu pesanan di halaman Home. Pilih status baru dari dropdown dan tekan "Update Status".',
    ),
    FAQItem(
      category: 'Order',
      question: 'Bagaimana cara mencari pesanan?',
      answer:
          'Gunakan fitur pencarian di halaman Home dengan memasukkan nama pelanggan atau nomor pesanan. Anda juga bisa scan QR code pesanan.',
    ),
    FAQItem(
      category: 'Keuangan',
      question: 'Bagaimana cara mencatat pengeluaran?',
      answer:
          'Masuk ke menu Keuangan > Pengeluaran, tekan tombol "+", pilih kategori pengeluaran, masukkan jumlah dan keterangan.',
    ),
    FAQItem(
      category: 'Keuangan',
      question: 'Bagaimana cara melihat laporan keuangan?',
      answer:
          'Di menu Keuangan, pilih tab "Laporan". Anda dapat melihat laporan harian, mingguan, atau bulanan dengan grafik dan detail transaksi.',
    ),
    FAQItem(
      category: 'Printer',
      question: 'Printer tidak terdeteksi, apa yang harus dilakukan?',
      answer:
          'Pastikan printer sudah terhubung ke jaringan yang sama. Cek pengaturan printer di Setting > Printer dan lakukan "Scan Ulang".',
    ),
    FAQItem(
      category: 'Printer',
      question: 'Bagaimana cara mengatur template struk?',
      answer:
          'Masuk ke Setting > Printer > Template Struk. Pilih template yang diinginkan atau buat template kustom sesuai kebutuhan.',
    ),
    FAQItem(
      category: 'Akun',
      question: 'Lupa kata sandi, bagaimana cara reset?',
      answer:
          'Di halaman login, tekan "Lupa Kata Sandi". Masukkan email terdaftar, kami akan mengirim instruksi reset melalui email.',
    ),
    FAQItem(
      category: 'Akun',
      question: 'Bagaimana cara mengaktifkan autentikasi biometrik?',
      answer:
          'Masuk ke Setting > Keamanan > Autentikasi Biometrik. Aktifkan toggle dan ikuti instruksi untuk setup sidik jari atau Face ID.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<FAQItem> get _filteredFAQs {
    if (_searchQuery.isEmpty) return _faqItems;
    return _faqItems
        .where(
          (faq) =>
              faq.question.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              faq.answer.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              faq.category.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  Map<String, List<FAQItem>> get _groupedFAQs {
    final grouped = <String, List<FAQItem>>{};
    for (final faq in _filteredFAQs) {
      if (!grouped.containsKey(faq.category)) {
        grouped[faq.category] = [];
      }
      grouped[faq.category]!.add(faq);
    }
    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: const CustomAppBar(title: 'Bantuan'),
      body: Column(
        children: [
          // Search Bar
          Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari bantuan...',
                prefixIcon: Icon(Icons.search, color: AppColors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
            ),
          ),

          // Tab Bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorColor: AppColors.primary,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.grey,
              labelStyle: const TextStyle(fontWeight: FontWeight.w600),
              tabs: const [
                Tab(text: 'FAQ'),
                Tab(text: 'Panduan'),
                Tab(text: 'Kontak'),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildFAQTab(), _buildGuideTab(), _buildContactTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQTab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        if (_groupedFAQs.isEmpty)
          Container(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                Icon(Icons.search_off, size: 64, color: AppColors.grey),
                const SizedBox(height: 16),
                Text(
                  'Tidak ada hasil yang ditemukan',
                  style: TextStyle(fontSize: 16, color: AppColors.grey),
                ),
              ],
            ),
          )
        else
          ..._groupedFAQs.entries.map(
            (entry) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    entry.key,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
                ...entry.value.map((faq) => _buildFAQItem(faq)),
                const SizedBox(height: 16),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildFAQItem(FAQItem faq) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ExpansionTile(
        title: Text(
          faq.question,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              faq.answer,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.grey,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuideTab() {
    final guides = [
      {
        'title': 'Panduan Memulai',
        'subtitle': 'Langkah awal menggunakan aplikasi',
        'icon': Icons.play_circle_outline,
      },
      {
        'title': 'Mengelola Pesanan',
        'subtitle': 'Cara membuat dan memproses pesanan',
        'icon': Icons.assignment_outlined,
      },
      {
        'title': 'Mengatur Outlet',
        'subtitle': 'Mengelola cabang dan lokasi usaha',
        'icon': Icons.store_outlined,
      },
      {
        'title': 'Laporan Keuangan',
        'subtitle': 'Memahami laporan dan analisis',
        'icon': Icons.analytics_outlined,
      },
      {
        'title': 'Pengaturan Printer',
        'subtitle': 'Konfigurasi dan troubleshooting printer',
        'icon': Icons.print_outlined,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: guides.length,
      itemBuilder: (context, index) {
        final guide = guides[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.1),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                guide['icon'] as IconData,
                color: AppColors.primary,
                size: 24,
              ),
            ),
            title: Text(
              guide['title'] as String,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            subtitle: Text(
              guide['subtitle'] as String,
              style: TextStyle(fontSize: 12, color: AppColors.grey),
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.grey,
            ),
            onTap: () => _openGuideDetail(guide['title'] as String),
          ),
        );
      },
    );
  }

  void _openGuideDetail(String title) {
    // Build sections per guide title
    final List<GuideSection> sections;
    switch (title) {
      case 'Panduan Memulai':
        sections = const [
          GuideSection(
            title: 'Persiapan Akun',
            description:
                'Pastikan Anda memiliki akun yang terdaftar. Jika belum, hubungi admin untuk pembuatan akun atau gunakan alur registrasi yang tersedia.',
            steps: [
              'Buka aplikasi dan pastikan koneksi internet stabil.',
              'Masuk ke halaman Login.',
              'Masukkan email dan kata sandi yang terdaftar.',
              'Tekan tombol Masuk untuk melanjutkan.',
            ],
            tips: ['Aktifkan biometrik di menu Keamanan untuk login cepat.'],
          ),
          GuideSection(
            title: 'Buat Pesanan Pertama',
            steps: [
              'Dari halaman Home, tekan tombol “Buat Pesanan” atau ikon +.',
              'Pilih layanan (satuan/paket) dan isi detail pesanan.',
              'Tambahkan data pelanggan baru atau pilih pelanggan yang sudah ada.',
              'Cek ringkasan lalu simpan pesanan.',
            ],
          ),
          GuideSection(
            title: 'Konfigurasi Printer',
            description:
                'Siapkan printer Bluetooth/WiFi Anda untuk mencetak struk pesanan.',
            steps: [
              'Masuk ke Setting > Printer.',
              'Pilih jenis koneksi (Bluetooth/WiFi) lalu “Scan”.',
              'Pilih perangkat printer dan lakukan “Test Print”.',
              'Atur template struk sesuai kebutuhan.',
            ],
          ),
        ];
        break;
      case 'Mengelola Pesanan':
        sections = const [
          GuideSection(
            title: 'Membuat Pesanan',
            steps: [
              'Tekan “Buat Pesanan” dari Home.',
              'Pilih layanan, masukkan berat/jumlah item, dan parfum/opsi tambahan.',
              'Tambahkan catatan khusus jika diperlukan.',
              'Simpan untuk membuat pesanan.',
            ],
          ),
          GuideSection(
            title: 'Mengubah Status',
            steps: [
              'Buka detail pesanan dari daftar pesanan.',
              'Ubah status (Proses, Selesai, Diantar, dll.).',
              'Simpan perubahan status.',
            ],
            tips: ['Gunakan filter status di halaman pesanan untuk monitoring cepat.'],
          ),
          GuideSection(
            title: 'Pembayaran & Cetak Struk',
            steps: [
              'Buka detail pesanan dan tekan “Bayar”.',
              'Pilih metode pembayaran (Tunai/Non-tunai).',
              'Konfirmasi pembayaran dan cetak struk jika diperlukan.',
            ],
          ),
        ];
        break;
      case 'Mengatur Outlet':
        sections = const [
          GuideSection(
            title: 'Menambah Outlet',
            steps: [
              'Masuk ke Setting > Outlet.',
              'Tekan ikon + di kanan atas.',
              'Lengkapi nama, alamat, dan kontak outlet.',
              'Simpan untuk menambahkan outlet baru.',
            ],
          ),
          GuideSection(
            title: 'Mengubah Data Outlet',
            steps: [
              'Pilih outlet pada daftar.',
              'Tekan tombol Edit.',
              'Ubah informasi yang diperlukan, lalu Simpan.',
            ],
          ),
          GuideSection(
            title: 'Kelola Staf',
            steps: [
              'Masuk ke menu Staf.',
              'Tambahkan staf baru dan atur perizinan.',
              'Simpan untuk menerapkan perubahan.',
            ],
          ),
        ];
        break;
      case 'Laporan Keuangan':
        sections = const [
          GuideSection(
            title: 'Melihat Omset',
            steps: [
              'Masuk ke menu Keuangan > Omset.',
              'Atur rentang tanggal sesuai kebutuhan.',
              'Analisis grafik dan ringkasan angka.',
            ],
          ),
          GuideSection(
            title: 'Laba Rugi',
            steps: [
              'Buka Keuangan > Laba Rugi.',
              'Periksa pendapatan, HPP/biaya, dan laba bersih.',
              'Gunakan filter untuk periode tertentu.',
            ],
          ),
          GuideSection(
            title: 'Ekspor/Bagikan',
            steps: [
              'Dari halaman laporan, tekan menu opsi (⋮).',
              'Pilih Ekspor PDF/CSV atau Bagikan.',
            ],
          ),
        ];
        break;
      case 'Pengaturan Printer':
        sections = const [
          GuideSection(
            title: 'Sambungkan Printer',
            steps: [
              'Masuk ke Setting > Printer.',
              'Pilih Bluetooth atau WiFi lalu lakukan “Scan”.',
              'Pilih perangkat dan lakukan “Test Print”.',
            ],
          ),
          GuideSection(
            title: 'Atur Template Struk',
            steps: [
              'Buka Setting > Printer > Template Struk.',
              'Pilih template yang tersedia atau buat kustom.',
              'Simpan perubahan dan uji cetak.',
            ],
          ),
          GuideSection(
            title: 'Troubleshooting',
            tips: [
              'Pastikan printer dan perangkat pada jaringan yang sama (untuk WiFi).',
              'Pastikan Bluetooth aktif dan telah diberi izin aplikasi.',
              'Coba “Scan Ulang” jika perangkat tidak muncul.',
            ],
          ),
        ];
        break;
      default:
        sections = const [];
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GuideDetailPage(title: title, sections: sections),
      ),
    );
  }

  Widget _buildContactTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Contact Cards
        _buildContactCard(
          icon: Icons.phone,
          title: 'Telepon',
          subtitle: 'Hubungi customer service',
          value: '+62 21 1234 5678',
          color: Colors.green,
          onTap: () => _showContactDialog('Telepon', '+62 21 1234 5678'),
        ),
        const SizedBox(height: 12),

        _buildContactCard(
          icon: Icons.email,
          title: 'Email',
          subtitle: 'Kirim email untuk bantuan',
          value: 'support@jagoanlaundry.com',
          color: Colors.blue,
          onTap: () => _showContactDialog('Email', 'support@jagoanlaundry.com'),
        ),
        const SizedBox(height: 12),

        _buildContactCard(
          icon: Icons.chat,
          title: 'WhatsApp',
          subtitle: 'Chat langsung via WhatsApp',
          value: '+62 812 3456 7890',
          color: Colors.green[600]!,
          onTap: () => _showContactDialog('WhatsApp', '+62 812 3456 7890'),
        ),
        const SizedBox(height: 24),

        // FAQ Quick Links
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.1),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pertanyaan Umum',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
              ),
              const SizedBox(height: 12),
              _buildQuickLink('Cara reset kata sandi', query: 'reset kata sandi'),
              _buildQuickLink('Mengatur printer', query: 'Printer'),
              _buildQuickLink('Mengelola pesanan', query: 'Order'),
              _buildQuickLink('Laporan keuangan', query: 'Keuangan'),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Operating Hours
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(Icons.access_time, color: AppColors.primary, size: 32),
              const SizedBox(height: 8),
              Text(
                'Jam Operasional Support',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Senin - Jumat: 08:00 - 17:00 WIB\nSabtu: 08:00 - 12:00 WIB',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: AppColors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subtitle,
              style: TextStyle(fontSize: 12, color: AppColors.grey),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppColors.grey,
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildQuickLink(String text, {String? query}) {
    return InkWell(
      onTap: () {
        // Pindah ke tab FAQ dan filter sesuai quick link
        if (query != null) {
          setState(() {
            _tabController.index = 0;
            _searchQuery = query;
            _searchController.text = query;
          });
        } else {
          _tabController.index = 0;
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(Icons.help_outline, size: 16, color: AppColors.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: TextStyle(fontSize: 12, color: AppColors.grey),
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 12, color: AppColors.grey),
          ],
        ),
      ),
    );
  }

  void _showContactDialog(String method, String contact) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hubungi via $method'),
        content: Text('Menghubungi: $contact'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Membuka $method: $contact')),
              );
            },
            child: const Text('Hubungi'),
          ),
        ],
      ),
    );
  }
}

class FAQItem {
  final String category;
  final String question;
  final String answer;

  FAQItem({
    required this.category,
    required this.question,
    required this.answer,
  });
}
