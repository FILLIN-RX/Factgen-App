import 'package:flutter/material.dart';

class TextfieldWidget extends StatefulWidget {
  const TextfieldWidget({super.key});

  @override
  State<TextfieldWidget> createState() => _TextfieldState();
}

class _TextfieldState extends State<TextfieldWidget> {
  var textedittingControlleur = TextEditingController();
  String text = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Textfield widget"),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(controller: textedittingControlleur,maxLength: 25,textAlign: TextAlign.center,autofocus: true,),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    text = textedittingControlleur.text;
                  });
                },
                child: Text("get"),
              ),
              Text(text),

              TextField(
                decoration: InputDecoration(
                  hintText: "Enter username",
                  hintStyle: TextStyle(color: Colors.black.withValues())
                ),
              ),
              SizedBox(height: 10,),
              TextField(
                decoration: InputDecoration(
                  hintText: "Enter username",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide(color: Colors.black.withValues())
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide(color: const Color.fromARGB(255, 203, 75, 75).withBlue(70))
                  ),
            
                ),
                keyboardType: TextInputType.number,
              )
            ],
          ),
        ),
      ),
    );
  }
}
