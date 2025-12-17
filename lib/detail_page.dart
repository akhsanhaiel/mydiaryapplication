import 'dart:io';
import 'package:flutter/material.dart';
import 'diary.dart';
import 'edit_page.dart';

class DetailPage extends StatelessWidget {
  final Diary diary;

  const DetailPage({super.key, required this.diary});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diary Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EditPage(diary: diary)),
              );
              Navigator.pop(context); // refresh home after edit
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (diary.imagePath != null)
              Image.file(File(diary.imagePath!), height: 200),

            const SizedBox(height: 16),

            Text(
              diary.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(diary.date, style: const TextStyle(color: Colors.grey)),

            const SizedBox(height: 16),

            Text(diary.content, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
