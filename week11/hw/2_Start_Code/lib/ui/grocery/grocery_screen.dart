import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';
import 'package:grocery_project/ui/grocery/grocery_form.dart';
import 'package:grocery_project/ui/grocery/grocery_tile.dart';

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key, required this.groceryService});

  final GroceryService groceryService;

  @override
  State<GroceryScreen> createState() {
    return _GroceryScreenState();
  }
}

class _GroceryScreenState extends State<GroceryScreen> {
  Future<void> onCreateGrocery() async {
    final grocery = await showModalBottomSheet<Grocery>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const GroceryForm(),
    );

    if (grocery == null || !mounted) return;

    setState(() {
      widget.groceryService.addGrocery(grocery);
    });
  }

  void onRemoveGrocery(Grocery grocery) {
    setState(() {
      widget.groceryService.removeGrocery(grocery.id);
    });
  }

  Widget get content {
    Widget content = const Center(child: Text('No items added yet.'));

    final groceries = widget.groceryService.groceries;
    if (groceries.isNotEmpty) {
      content = ListView.builder(
        itemCount: groceries.length,
        itemBuilder: (context, index) {
          final grocery = groceries[index];
          return Dismissible(
            key: ValueKey(grocery.id),
            onDismissed: (direction) => onRemoveGrocery(grocery),
            child: GroceryTile(grocery: grocery),
          );
        },
      );
    }
    return content;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: onCreateGrocery, icon: Icon(Icons.add)),
        ],
        title: const Text('Your Groceries'),
      ),
      body: content,
    );
  }
}
