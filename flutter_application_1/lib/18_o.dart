import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: OGridPage(),
    );
  }
}

class OGridPage extends StatelessWidget {
  const OGridPage({super.key});

  static const int total = 18;

  // Màu của 18 ô
  static const List<Color> colors = [
    Color(0xFF7E57C2),
    Color(0xFF26A69A),
    Color(0xFFEC407A),
    Color(0xFF42A5F5),
    Color(0xFF66BB6A),
    Color(0xFFAB47BC),
    Color(0xFF5C6BC0),
    Color(0xFF29B6F6),
    Color(0xFF9CCC65),
    Color(0xFFFF7043),
    Color(0xFFDCE356),
    Color(0xFFE0F050),
    Color(0xFFE6B84D),
    Color(0xFFEBA45E),
    Color(0xFFE9725F),
    Color(0xFFA98577),
    Color(0xFF93A3C0),
    Color(0xFFF07B77),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F8F0),
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Demo'),
        backgroundColor: const Color(0xFF3F97FF),
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: total,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: colors[index % colors.length],
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: Text(
              'Ô số ${index + 1}',
              style: const TextStyle(fontSize: 16, color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}
