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

class StatelessPage extends StatelessWidget {
  const StatelessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final String randomStr = getRandomString(5);
    final int randomNum = getRandomNumber();

    return Scaffold(
      appBar: AppBar(title: const Text("Stateless Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Random String: $randomStr"),
            Text("Random Number: $randomNum"),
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
