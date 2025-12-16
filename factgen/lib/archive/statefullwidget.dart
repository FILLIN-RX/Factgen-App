import 'package:flutter/material.dart';

class Statefullwidget extends StatefulWidget {
  const Statefullwidget({super.key});

  @override
  State<Statefullwidget> createState() => _StatefullwidgetState();
}

class _StatefullwidgetState extends State<Statefullwidget> {
  int counter = 0;

  void increment() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Statefull widget'),
        actions: [
          IconButton(
            onPressed: () {
              print("button clicked");
            },
            icon: Icon(Icons.menu),
          ),
          IconButton(
            onPressed: () {
              print("button add clicked");
            },
            icon: Icon(Icons.add),
          ),
        ],
        centerTitle: false,
        elevation: 10,
        backgroundColor: Colors.redAccent,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Floating action button clicked");
        },
        elevation: 2,
        backgroundColor: Colors.blue,
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(counter.toString(), style: TextStyle(fontSize: 30)),
            ElevatedButton(onPressed: increment, child: Text('increment')),
            TextField()
          ],
        ),
      ),
    );
  }
}
