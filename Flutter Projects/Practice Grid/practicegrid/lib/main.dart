import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: Alphabets()));

class Alphabets extends StatelessWidget {
  Alphabets({super.key});

  List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.teal,
    Colors.purple,
    Colors.amber,
    Colors.pink,
    Colors.cyan,
    Colors.lime,
    Colors.indigo,
    Colors.lightGreen,
    Colors.lightBlue,
    Colors.purple,
    Colors.amber,
    Colors.pink,
    Colors.cyan,
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.teal,
    Colors.lime,
    Colors.indigo,
    Colors.lightGreen,
    Colors.lightBlue,
  ];
  List<String> alphabets = [
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("My Blocks"),
          centerTitle: true,
          backgroundColor: Colors.black12,
        ),
        body: GridView.count(
            crossAxisCount: 4,
            mainAxisSpacing: 11.0,
            crossAxisSpacing: 11.0,
            children: List.generate(alphabets.length, (i) {
              return GestureDetector(
                onTap: () {
                  Popup(context, alphabets[i], colors[i]);
                },
                child: Container(
                  color: colors[i],
                  child: Center(
                    child: Text(
                      alphabets[i],
                      style:
                          const TextStyle(fontSize: 16.0, color: Colors.black),
                    ),
                  ),
                ),
              );
            })));
  }
}

void Popup(context, String a, Color c) {
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return GestureDetector(
          onTap: () {
            Navigator.of(context).pop(); // Close the popup when tapped outside
          },
          child: AlertDialog(
            content: Container(
              width: 200.0,
              height: 200.0,
              alignment: Alignment.topCenter,
              child: Text(
                "Tapped Block $a",
                style: TextStyle(
                    color: c, fontSize: 24.0, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      });
}
