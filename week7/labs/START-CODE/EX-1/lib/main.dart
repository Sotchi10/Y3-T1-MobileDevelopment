import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Custom buttons')),
        body: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SelectableButton(),
              SizedBox(height: 16),
              SelectableButton(),
              SizedBox(height: 16),
              SelectableButton(),
              SizedBox(height: 16),
              SelectableButton(),
            ],
          ),
        ),
      ),
    )
  );
}


class SelectableButton extends StatefulWidget {
  const SelectableButton({super.key});

  @override
  State<SelectableButton> createState() => _SelectableButtonState();
}

class _SelectableButtonState extends State<SelectableButton> {
  bool isSelected = false;

  String get buttonText => isSelected ? 'Selected' : 'Not Selected';

  Color get textColor => isSelected ? Colors.white : Colors.black;

  Color get backgroundColor =>
      isSelected ? Colors.blue.shade500 : Colors.blue.shade50;

  void toggleSelected() {
    setState(() {
      isSelected = !isSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 80,
      child: ElevatedButton(
        onPressed: toggleSelected,
        style: ElevatedButton.styleFrom(backgroundColor: backgroundColor),
        child: Text(buttonText, style: TextStyle(color: textColor)),
      ),
    );
  }
}
