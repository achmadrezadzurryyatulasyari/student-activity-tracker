import 'package:flutter/material.dart';
import 'model/activity_model.dart';

class ActivityDetailPage extends StatelessWidget {
  final Activity activity;
  final int index;

  const ActivityDetailPage({
    super.key,
    required this.activity,
    required this.index,
  });

  IconData _iconForCategory(String cat) {
    switch (cat) {
      case 'Belajar':
        return Icons.school;
      case 'Ibadah':
        return Icons.self_improvement;
      case 'Olahraga':
        return Icons.sports_gymnastics;
      case 'Hiburan':
        return Icons.movie;
      case 'Lainnya':
      default:
        return Icons.category;
    }
  }

  Color _statusColor(bool done) {
    return done ? Colors.green : Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Aktivitas"),
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              shadowColor: Colors.black12,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(_iconForCategory(activity.category), size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            activity.name,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    /// Kategori
                    Row(
                      children: [
                        const Icon(Icons.layers, size: 20),
                        const SizedBox(width: 6),
                        Text(
                          activity.category,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    /// Durasi
                    Row(
                      children: [
                        const Icon(Icons.timer, size: 20),
                        const SizedBox(width: 6),
                        Text(
                          "${activity.duration} jam",
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    /// Status
                    Row(
                      children: [
                        const Icon(Icons.check_circle_outline, size: 20),
                        const SizedBox(width: 6),
                        Chip(
                          label: Text(
                            activity.isDone ? "Selesai" : "Belum",
                            style: const TextStyle(color: Colors.white),
                          ),
                          backgroundColor: _statusColor(activity.isDone),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    /// Catatan
                    const Text(
                      "Catatan:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      activity.notes.isEmpty ? "- tidak ada -" : activity.notes,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            /// Tombol hapus
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context, 'delete'),
                icon: const Icon(Icons.delete),
                label: const Text("Hapus Aktivitas"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
