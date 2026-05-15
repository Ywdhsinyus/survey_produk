import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {

  // CONTROLLER SEARCH
  final TextEditingController _searchCtrl = TextEditingController();

  // DUMMY DATA
  final List<Map<String, dynamic>> dummyData = [
    {
      "namaToko": "Toko Makmur",
      "tanggal": "12 Mei 2026",
      "status": "Selesai",
    },
    {
      "namaToko": "Toko Sentosa",
      "tanggal": "11 Mei 2026",
      "status": "Pending",
    },
    {
      "namaToko": "Toko Jaya",
      "tanggal": "10 Mei 2026",
      "status": "Selesai",
    },
    {
      "namaToko": "Toko Barokah",
      "tanggal": "09 Mei 2026",
      "status": "Selesai",
    },
    {
      "namaToko": "Toko Sumber Rejeki",
      "tanggal": "08 Mei 2026",
      "status": "Pending",
    },
    {
      "namaToko": "Toko Maju Jaya",
      "tanggal": "07 Mei 2026",
      "status": "Selesai",
    },
    {
      "namaToko": "Toko Berkah",
      "tanggal": "06 Mei 2026",
      "status": "Selesai",
    },
    {
      "namaToko": "Toko Sejahtera",
      "tanggal": "05 Mei 2026",
      "status": "Pending",
    },
  ];

  // FILTERED DATA
  List<Map<String, dynamic>> filteredData = [];

  @override
  void initState() {
    super.initState();

    // SET DATA AWAL
    filteredData = List.from(dummyData);

    // LISTENER SEARCH
    _searchCtrl.addListener(() {
      filterSearch();
    });
  }

  // FILTER FUNCTION
  void filterSearch() {
    final query = _searchCtrl.text.toLowerCase();

    setState(() {
      filteredData = dummyData.where((item) {

        final namaToko =
        item['namaToko'].toString().toLowerCase();

        return namaToko.contains(query);

      }).toList();
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Survei'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // SEARCH FIELD
            TextField(
              controller: _searchCtrl,

              decoration: InputDecoration(
                hintText: 'Cari nama toko...',
                prefixIcon: const Icon(Icons.search),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // LIST DATA
            Expanded(
              child: filteredData.isEmpty

              // EMPTY STATE
                  ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Icon(
                      Icons.search_off,
                      size: 80,
                      color: Colors.grey,
                    ),

                    SizedBox(height: 12),

                    Text(
                      'Data tidak ditemukan',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              )

              // LIST VIEW
                  : ListView.builder(
                itemCount: filteredData.length,

                itemBuilder: (context, index) {

                  final data = filteredData[index];

                  return SurveyCard(
                    namaToko: data['namaToko'],
                    tanggal: data['tanggal'],
                    status: data['status'],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// WIDGET SURVEY CARD
class SurveyCard extends StatelessWidget {

  final String namaToko;
  final String tanggal;
  final String status;

  const SurveyCard({
    super.key,
    required this.namaToko,
    required this.tanggal,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: ListTile(

        leading: CircleAvatar(
          child: Text(
            namaToko[0],
          ),
        ),

        title: Text(namaToko),

        subtitle: Text(tanggal),

        trailing: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),

          decoration: BoxDecoration(
            color: status == 'Selesai'
                ? Colors.green
                : Colors.orange,

            borderRadius: BorderRadius.circular(20),
          ),

          child: Text(
            status,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}