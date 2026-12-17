import 'package:material_ui/material_ui.dart';
import 'data/matkul.dart';
import 'pages/detail_matkul_page.dart';
import 'pages/form_tugas_page.dart';
import 'pages/home_page.dart';

class AppRoutes {
  static const home = '/';
  static const detail = '/matkul';
  static const formTugas = '/matkul/tugas-baru';

  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const HomePage(),
        );
      case detail:
        final args = settings.arguments;
        if (args is Matkul) {
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => DetailMatkulPage(matkul: args),
          );
        }
        return _halamanError('Argumen untuk ${settings.name} harus Matkul');
      case formTugas:
        final mk = settings.arguments as Matkul;
        return MaterialPageRoute<String>(
          settings: settings,
          builder: (_) => FormTugasPage(matkul: mk),
        );
      default:
        return _halamanError('Halaman ${settings.name} tidak ditemukan');
    }
  }

  static Route<dynamic> _halamanError(String pesan) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Terjadi kesalahan')),
        body: Center(child: Text(pesan)),
      ),
    );
  }
}
