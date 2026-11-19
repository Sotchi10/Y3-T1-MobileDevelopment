import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

enum ButtonType { primary, secondary, disabled }

enum IconPosition { left, right }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ButtonsPage(),
    );
  }
}

class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom buttons')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomButton(label: 'Primary', icon: Icons.send),
            SizedBox(height: 12),
            CustomButton(
              label: 'Secondary',
              icon: Icons.check,
              iconPosition: IconPosition.right,
              buttonType: ButtonType.secondary,
            ),
            SizedBox(height: 12),
            CustomButton(
              label: 'Disabled',
              icon: Icons.lock,
              buttonType: ButtonType.disabled,
            ),
          ],
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.buttonType = ButtonType.primary,
  });

  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType buttonType;

  Color get color {
    switch (buttonType) {
      case ButtonType.primary:
        return Colors.blue;
      case ButtonType.secondary:
        return Colors.green;
      case ButtonType.disabled:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(icon, color: Colors.white);
    final labelWidget = Text(
      label,
      style: const TextStyle(color: Colors.white, fontSize: 18),
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: iconPosition == IconPosition.left
            ? [iconWidget, const SizedBox(width: 8), labelWidget]
            : [labelWidget, const SizedBox(width: 8), iconWidget],
      ),
    );
  }
}
