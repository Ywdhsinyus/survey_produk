import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        "title": "Survey Selesai",
        "message": "Survey di Toko Sumber Jaya berhasil dikirim",
        "type": "survey",
        "time": DateTime.now().subtract(const Duration(minutes: 10)),
        "isRead": false,
      },
      {
        "title": "Pengingat",
        "message": "Jangan lupa kunjungi toko hari ini",
        "type": "reminder",
        "time": DateTime.now().subtract(const Duration(hours: 2)),
        "isRead": true,
      },
      {
        "title": "Update Sistem",
        "message": "Aplikasi telah diperbarui ke versi terbaru",
        "type": "update",
        "time": DateTime.now().subtract(const Duration(days: 1)),
        "isRead": false,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifikasi"),
      ),
      body: ListView.builder(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notif = notifications[index];

          return ListTile(
            leading: Icon(
              _getIcon(notif["type"]),
              color: notif["isRead"] ? Colors.grey : Colors.blue,
            ),
            title: Text(
              notif["title"],
              style: TextStyle(
                fontWeight:
                notif["isRead"] ? FontWeight.normal : FontWeight.bold,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notif["message"]),
                Text(
                  _formatTime(notif["time"]),
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            trailing: notif["isRead"]
                ? null
                : const Icon(Icons.circle, size: 10, color: Colors.blue),
          );
        },
      ),
    );
  }

  IconData _getIcon(String type) {
    switch (type) {
      case "survey":
        return Icons.assignment_turned_in;
      case "reminder":
        return Icons.notifications;
      case "update":
        return Icons.system_update;
      default:
        return Icons.notifications_none;
    }
  }

  String _formatTime(DateTime time) {
    final diff = DateTime.now().difference(time);

    if (diff.inMinutes < 60) {
      return "${diff.inMinutes} menit lalu";
    } else if (diff.inHours < 24) {
      return "${diff.inHours} jam lalu";
    } else {
      return "${diff.inDays} hari lalu";
    }
  }
}