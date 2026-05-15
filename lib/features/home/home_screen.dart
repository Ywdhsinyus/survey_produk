import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../data/repositories/store_repository.dart';
import '../../data/repositories/survey_repository.dart';
import '../../widgets/network_status_chip.dart';
import '../about/about_screen.dart';
import '../stores/daftar_toko_screen.dart';
import '../stores/form_toko_screen.dart';
import '../notification/notification_screen.dart';
import '../history/history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _storeRepo = StoreRepository();
  final _surveyRepo = SurveyRepository();

  String _namaPetugas = '';
  int _totalToko = 0;
  int _totalKunjunganBulanIni = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final prefs = await SharedPreferences.getInstance();
    final totalToko = await _storeRepo.count();
    final totalKunjungan = await _surveyRepo.countThisMonth();
    if (!mounted) return;
    setState(() {
      _namaPetugas = prefs.getString(AppConstants.keyLoggedInNama) ?? '';
      _totalToko = totalToko;
      _totalKunjunganBulanIni = totalKunjungan;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Survey Produk'),
        actions: [
          const NetworkStatusChip(),

          // NOTIFIKASI
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationScreen(),
                    ),
                  );
                },
              ),

              // BADGE
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
            ],
          ),

          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Tentang',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutScreen()),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                ),
                children: [
                  TextSpan(
                    text: 'Selamat Datang,\n',
                  ),
                  TextSpan(
                    text: 'Budi Santoso',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            Text(
              DateFormatter.toLongDisplay(DateFormatter.todayDb()),
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
              ),
            ),

            const SizedBox(height: 24),

            // 2 CARD STATISTIK
            Row(
              children: [

                Expanded(
                  child: _StatCard(
                    icon: Icons.assignment,
                    label: 'Survei Hari Ini',
                    value: '12',
                    color: AppTheme.primary,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _StatCard(
                    icon: Icons.analytics,
                    label: 'Total Bulan Ini',
                    value: '87',
                    color: AppTheme.accent,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // SURVEI TERBARU
            const Text(
              'Survei Terbaru',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: ListTile(
                leading: const Icon(Icons.store),
                title: const Text('Survey Toko Makmur'),
                subtitle: const Text('Hari ini'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 8),

            Card(
              child: ListTile(
                leading: const Icon(Icons.store),
                title: const Text('Survey Toko Sentosa'),
                subtitle: const Text('Kemarin'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 8),

            Card(
              child: ListTile(
                leading: const Icon(Icons.store),
                title: const Text('Survey Toko Jaya'),
                subtitle: const Text('2 hari lalu'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),

            const SizedBox(height: 30),

            // BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.add),

                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    'Mulai Survei Baru',
                    style: TextStyle(fontSize: 16),
                  ),
                ),

                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Mulai Survei Baru'),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            // AKSI CEPAT (FITUR LAMA)
            const Text(
              'Aksi Cepat',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),

            const SizedBox(height: 12),

            _ActionButton(
              icon: Icons.store_mall_directory_outlined,
              label: 'Lihat Daftar Toko',
              subtitle: 'Cari & kelola data toko klien',
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DaftarTokoScreen(),
                  ),
                );
                _loadData();
              },
            ),

            const SizedBox(height: 10),

            _ActionButton(
              icon: Icons.add_business_outlined,
              label: 'Tambah Toko Baru',
              subtitle: 'Daftarkan toko klien baru',
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FormTokoScreen(),
                  ),
                );
                _loadData();
              },
            ),

            const SizedBox(height: 10),

            _ActionButton(
              icon: Icons.history,
              label: 'Riwayat Survei',
              subtitle: 'Lihat data survei sebelumnya',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HistoryScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
                fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          Text(label,
              style: const TextStyle(fontSize: 12, color: Colors.white70)),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
          child: Icon(icon, color: AppTheme.primary),
        ),
        title: Text(label,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        subtitle: Text(subtitle,
            style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary)),
        trailing: const Icon(Icons.chevron_right, color: AppTheme.textSecondary),
        onTap: onTap,
      ),
    );
  }
}
