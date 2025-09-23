import 'dart:math';
import 'package:flutter/material.dart';
import 'detail_page.dart';

String getRandomString(int length) {
  const chars = 'abcdefghijklmnopqrstuvwxyz';
  Random rnd = Random();
  return String.fromCharCodes(
    Iterable.generate(
      length,
      (_) => chars.codeUnitAt(rnd.nextInt(chars.length)),
    ),
  );
}

int getRandomNumber() {
  return Random().nextInt(100);
}

class StatefulPage extends StatefulWidget {
  const StatefulPage({super.key});

  @override
  State<StatefulPage> createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  late String randomStr;
  late int randomNum;

  @override
  void initState() {
    super.initState();
    generateData();
  }

  void generateData() {
    setState(() {
      randomStr = getRandomString(5);
      randomNum = getRandomNumber();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stateful Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Random String: $randomStr"),
            Text("Random Number: $randomNum"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: generateData,
              child: const Text("Generate Ulang"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      data: "String: $randomStr, Number: $randomNum",
                    ),
                  ),
                );
              },
              child: const Text("Ke Halaman Detail"),
            ),
          ],
        ),
      ),
    );
  }
}
