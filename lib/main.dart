import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row and Column',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Row and Column'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakBiruJempol(color: Colors.blue),
                  SizedBox(width: 20), 
                  KotakBiruJempol(color: Colors.green),
                ],
              ),
              SizedBox(height: 20), 
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  KotakBiruJempol(color: Colors.red),
                  SizedBox(width: 20), 
                  KotakBiruJempol(color: Colors.purple),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KotakBiruJempol extends StatelessWidget {
  final Color color;

  KotakBiruJempol({required this.color}); 

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 150, 
      decoration: BoxDecoration(
        color: color, 
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite, 
            color: Colors.red, 
            size: 40,
          ),
          SizedBox(height: 10), 
          Text(
            'Favorite', 
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
