import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('First Project'),
          backgroundColor: Colors.blue.shade900,
        ),
        body: Column(
          children: [
            Text(
              "Awesome! this is our first project",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            Icon(Icons.add, size: 100, color: Colors.blue),
            ElevatedButton(
              onPressed: () {
                print('button clicked');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade400,
                foregroundColor:
                    Colors.white, //set the text color off the button
                elevation: 1,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 5, 1),
                child: Text("click me"),
              ),
            ),
            TextButton(
              onPressed: () {
                print('text button button clicked');
              },

              child: Text(" click me"),
            ),
            IconButton(
              onPressed: () {
                print("icon button clicked");
              },
              icon: Icon(Icons.android, color: Colors.blue),
            ),
          ],
        ),
      ),
    ),
  );
}
