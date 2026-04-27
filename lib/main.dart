import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:io' show Platform, exit;

void main() {
  runApp(const StudentApp());
}

class StudentApp extends StatelessWidget {
  const StudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Manajemen Data Mahasiswa',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
      ),
      home: const StudentManagerPage(),
    );
  }
}

class Student {
  Student({required this.nim, required this.nama, required this.jurusan});

  final String nim;
  final String nama;
  final String jurusan;
}

class StudentManagerPage extends StatefulWidget {
  const StudentManagerPage({super.key});

  @override
  State<StudentManagerPage> createState() => _StudentManagerPageState();
}

class _StudentManagerPageState extends State<StudentManagerPage> {
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _jurusanController = TextEditingController();

  final List<Student> _students = <Student>[];

  bool _showData = true;

  @override
  void dispose() {
    _nimController.dispose();
    _namaController.dispose();
    _jurusanController.dispose();
    super.dispose();
  }

  void _showMessage(String message, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color ?? Theme.of(context).colorScheme.inversePrimary,
      ),
    );
  }

  bool _isEmpty(String value) => value.trim().isEmpty;

  void _saveStudent() {
    final nim = _nimController.text.trim();
    final nama = _namaController.text.trim();
    final jurusan = _jurusanController.text.trim();

    if (_isEmpty(nim) || _isEmpty(nama) || _isEmpty(jurusan)) {
      _showMessage('Semua field harus diisi.', color: Colors.redAccent);
      return;
    }

    final hasDuplicate = _students.any((student) => student.nim == nim);
    if (hasDuplicate) {
      _showMessage('NIM sudah terdaftar.', color: Colors.redAccent);
      return;
    }

    setState(() {
      _students.add(
        Student(nim: nim, nama: nama, jurusan: jurusan),
      );
      _showData = true;
    });

    _nimController.clear();
    _namaController.clear();
    _jurusanController.clear();

    _showMessage('Data mahasiswa berhasil disimpan.');
  }

  void _deleteStudent() {
    final nim = _nimController.text.trim();

    if (_isEmpty(nim)) {
      _showMessage('Masukkan NIM yang ingin dihapus.', color: Colors.redAccent);
      return;
    }

    final removedCount = _students.where((student) => student.nim == nim).length;
    if (removedCount == 0) {
      _showMessage('Data dengan NIM $nim tidak ditemukan.', color: Colors.redAccent);
      return;
    }

    setState(() {
      _students.removeWhere((student) => student.nim == nim);
      _showData = true;
    });

    _nimController.clear();
    _showMessage('Data mahasiswa berhasil dihapus.');
  }

  void _showStudents() {
    setState(() {
      _showData = true;
    });

    if (_students.isEmpty) {
      _showMessage('Belum ada data mahasiswa.', color: Colors.orangeAccent);
      return;
    }

    _showMessage('Seluruh data mahasiswa ditampilkan.');
  }

  void _exitApp() {
    if (Platform.isAndroid) {
      SystemNavigator.pop();
    } else {
      // On desktop (Windows, macOS, Linux) and other platforms,
      // use exit(0) to terminate the process.
      exit(0);
    }
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required VoidCallback onPressed,
    required Color backgroundColor,
    required IconData icon,
  }) {
    return FilledButton.icon(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      icon: Icon(icon),
      label: Text(label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF0F766E), Color(0xFFF4F7FB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 0.35, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  'Manajemen Data Mahasiswa',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Input, simpan, hapus, dan tampilkan data tanpa database.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                      ),
                ),
                const SizedBox(height: 24),
                Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildInputField(
                          controller: _nimController,
                          label: 'NIM',
                          icon: Icons.badge_outlined,
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 16),
                        _buildInputField(
                          controller: _namaController,
                          label: 'Nama',
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 16),
                        _buildInputField(
                          controller: _jurusanController,
                          label: 'Jurusan',
                          icon: Icons.school_outlined,
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            _buildActionButton(
                              label: 'Simpan',
                              onPressed: _saveStudent,
                              backgroundColor: const Color(0xFF0F766E),
                              icon: Icons.save_outlined,
                            ),
                            _buildActionButton(
                              label: 'Hapus',
                              onPressed: _deleteStudent,
                              backgroundColor: const Color(0xFFB91C1C),
                              icon: Icons.delete_outline,
                            ),
                            _buildActionButton(
                              label: 'Tampil',
                              onPressed: _showStudents,
                              backgroundColor: const Color(0xFF1D4ED8),
                              icon: Icons.list_alt_outlined,
                            ),
                            _buildActionButton(
                              label: 'Keluar',
                              onPressed: _exitApp,
                              backgroundColor: const Color(0xFF334155),
                              icon: Icons.logout,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.table_chart_outlined, color: Theme.of(context).colorScheme.primary),
                            const SizedBox(width: 8),
                            Text(
                              'Data Mahasiswa',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (!_showData)
                          const Text('Tekan tombol Tampil untuk melihat data.')
                        else if (_students.isEmpty)
                          const Text('Belum ada data mahasiswa yang disimpan.')
                        else
                          ListView.builder(
                            itemCount: _students.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final student = _students[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(color: const Color(0xFFE2E8F0)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      student.nama,
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text('NIM: ${student.nim}'),
                                    Text('Jurusan: ${student.jurusan}'),
                                  ],
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
