import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('GeeksForGeeks'),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        body: Column(
          children: [
            // 📌 First text (with border + background)
            Container(
              width: 200.0,
              height: 140.0,
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.yellow[100],
                border: Border.all(color: Colors.red, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: AutoSizeText(
                'Hello Geeks! We will break this line into 3 lines !!',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                maxLines: 3,
              ),
            ),

            // 📌 Second text (centered with width/height)
            Expanded(
              child: Center(
                child: Container(
                  width: 200.0,
                  height: 140.0,
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    border: Border.all(color: Colors.blue, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: AutoSizeText(
                    'Hello Geeks! We will break this line into 2 lines !!',
                    style: TextStyle(fontSize: 28, color: Colors.blue),
                    maxLines: 2,
                  ),
                ),
              ),
            ),

            // 📌 Third text (bottom with width/height + border)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: 200.0,
                height: 140.0,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green[50], // background color
                  border: Border.all(color: Colors.green, width: 2), // border
                  borderRadius: BorderRadius.circular(8), // rounded corners
                ),
                child: AutoSizeText(
                  'Hello Geeks! We will break this line into 1 line !!',
                  style: TextStyle(fontSize: 26, color: Colors.green),
                  maxLines: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
