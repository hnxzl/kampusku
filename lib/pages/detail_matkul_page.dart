import 'package:material_ui/material_ui.dart';
import '../app_routes.dart';
import '../data/matkul.dart';

class DetailMatkulPage extends StatefulWidget {
  const DetailMatkulPage({super.key, required this.matkul});

  final Matkul matkul;

  @override
  State<DetailMatkulPage> createState() => _DetailMatkulPageState();
}

class _DetailMatkulPageState extends State<DetailMatkulPage> {
  final List<String> _tugas = [];

  Future<void> _tambahTugas() async {
    final judul = await Navigator.pushNamed<String>(
      context,
      AppRoutes.formTugas,
      arguments: widget.matkul,
    );
    if (judul == null || !mounted) return;
    setState(() => _tugas.add(judul));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Tugas "$judul" ditambahkan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mk = widget.matkul;
    return Scaffold(
      appBar: AppBar(title: Text(mk.kode)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tambahTugas,
        icon: const Icon(Icons.add),
        label: const Text('Tugas'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(mk.nama, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 4),
          Text('${mk.dosen} · ${mk.sks} SKS'),
          const Divider(height: 32),
          Text('Tugas', style: Theme.of(context).textTheme.titleMedium),
          if (_tugas.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('Belum ada tugas untuk mata kuliah ini.'),
            ),
          for (final t in _tugas)
            ListTile(
              leading: const Icon(Icons.assignment_outlined),
              title: Text(t),
            ),
        ],
      ),
    );
  }
}
