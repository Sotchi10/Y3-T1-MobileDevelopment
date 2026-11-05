import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: Container(
            width: 240,
            height: 450,
            child: Column(
              children: [
                // White section
                Container(height: 44, color: Colors.white),

                // Blue section
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          color: Colors.blue,
                          child: Center(child: Text('Remaining')),
                        ),
                      ),
                      Container(width: 64, color: Colors.blue),
                    ],
                  ),
                ),

                // Green + pink section
                Container(
                  height: 56,
                  child: Row(
                    children: [
                      Expanded(child: Container(color: Colors.green)),
                      Container(width: 64, color: Colors.pink),
                    ],
                  ),
                ),

                // Yellow section
                Container(
                  height: 50,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          color: Colors.amber,
                          child: Center(child: Text('Same')),
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Container(
                          color: Colors.amber,
                          child: Center(child: Text('Same')),
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Container(
                          color: Colors.amber,
                          child: Center(child: Text('Same')),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16),

                // Pink section
                Expanded(child: Container(color: Colors.pink)),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
