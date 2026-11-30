import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Demo"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListViewDemo(),
    );
  }
}

// 1. Hoàn thiện class
class DataModel {
  Icon icon;
  String title;

  DataModel({required this.icon, required this.title});
}

// 2. Hoàn thiện danh sách dataList
var dataList = [
  DataModel(icon: const Icon(Icons.map), title: 'Map'),
  DataModel(icon: const Icon(Icons.photo_album), title: 'Album'),
  DataModel(icon: const Icon(Icons.phone), title: 'Phone'),
];

class ListViewDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 3. Đổ danh sách dữ liệu vào ListView
    return ListView(
      children: dataList
          .map((item) => ListTile(leading: item.icon, title: Text(item.title)))
          .toList(),
    );
  }
}
