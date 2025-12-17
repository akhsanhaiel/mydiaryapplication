import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'db_helper.dart';
import 'diary.dart';

class EditPage extends StatefulWidget {
  final Diary diary;

  const EditPage({super.key, required this.diary});

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  late TextEditingController title;
  late TextEditingController content;
  File? image;

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.diary.title);
    content = TextEditingController(text: widget.diary.content);
    if (widget.diary.imagePath != null) {
      image = File(widget.diary.imagePath!);
    }
  }

  void update() async {
    if (title.text.isEmpty || content.text.isEmpty) return;

    await DBHelper.updateDiary(
      Diary(
        id: widget.diary.id,
        title: title.text,
        content: content.text,
        date: widget.diary.date,
        imagePath: image?.path,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Diary')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (image != null) Image.file(image!, height: 150),

            ElevatedButton(
              onPressed: () async {
                final picked = await ImagePicker().pickImage(
                  source: ImageSource.gallery,
                );
                if (picked != null) {
                  setState(() => image = File(picked.path));
                }
              },
              child: const Text('Change Image'),
            ),

            TextField(
              controller: title,
              decoration: const InputDecoration(labelText: 'Title'),
            ),

            TextField(
              controller: content,
              decoration: const InputDecoration(labelText: 'Content'),
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: update, child: const Text('Update')),
          ],
        ),
      ),
    );
  }
}
