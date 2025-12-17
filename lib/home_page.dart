import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'diary.dart';
import 'add_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Diary> diaries = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    diaries = await DBHelper.getDiaries();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyDairy')),
      body: ListView.builder(
        itemCount: diaries.length,
        itemBuilder: (context, index) {
          final d = diaries[index];
          return ListTile(
            title: Text(d.title),
            subtitle: Text(d.date),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailPage(diary: d)),
              );
              loadData();
            },
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                await DBHelper.deleteDiary(d.id!);
                loadData();
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPage()),
          );
          loadData();
        },
      ),
    );
  }
}
