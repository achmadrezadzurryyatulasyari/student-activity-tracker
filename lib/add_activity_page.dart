import 'package:flutter/material.dart';
import 'model/activity_model.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController notesCtrl = TextEditingController();

  String category = "Belajar";
  double duration = 1;
  bool isDone = false;

  void save() {
    if (nameCtrl.text.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Error"),
          content: const Text("Nama aktivitas wajib diisi."),
          actions: [
            TextButton(
              child: const Text("OK"),
              onPressed: () => Navigator.pop(context),
            )
          ],
        ),
      );
      return;
    }

    final newActivity = Activity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameCtrl.text,
      category: category,
      duration: duration.round(),
      isDone: isDone,
      notes: notesCtrl.text,
    );



    Navigator.pop(context, newActivity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Aktivitas")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama Aktivitas'),
            ),
            const SizedBox(height: 10),

            DropdownButtonFormField(
              value: category,
              items: const [
                DropdownMenuItem(value: 'Belajar', child: Text('Belajar')),
                DropdownMenuItem(value: 'Ibadah', child: Text('Ibadah')),
                DropdownMenuItem(value: 'Olahraga', child: Text('Olahraga')),
                DropdownMenuItem(value: 'Hiburan', child: Text('Hiburan')),
                DropdownMenuItem(value: 'Lainnya', child: Text('Lainnya')),
              ],
              onChanged: (v) => setState(() => category = v!),
            ),

            const SizedBox(height: 10),

            Slider(
              value: duration,
              min: 1,
              max: 8,
              divisions: 7,
              label: '${duration.round()} jam',
              onChanged: (v) => setState(() => duration = v),
            ),

            SwitchListTile(
              value: isDone,
              onChanged: (v) => setState(() => isDone = v),
              title: const Text('Status (Selesai / Belum)'),
            ),

            TextField(
              controller: notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Catatan'),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: save,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
