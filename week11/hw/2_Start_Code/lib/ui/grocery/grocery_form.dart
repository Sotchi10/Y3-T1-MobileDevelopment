import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key});

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itemName = '';
  String itemQuantity = '';
  GroceryCategory itemCategory = GroceryCategory.fruit;

  bool get showNameMessage => itemName.isNotEmpty;
  bool get isNameValid => itemName.length >= 5 && itemName.contains('ronan');

  String get nameMessage =>
      isNameValid ? 'Valid' : '5 chars min and should contain ronan';

  Color get nameMessageColor => isNameValid ? Colors.green : Colors.red;

  bool get showQuantityMessage => itemQuantity.isNotEmpty;
  bool get isQuantityValid {
    final quantity = int.tryParse(itemQuantity);
    return quantity != null && quantity >= 5 && quantity <= 10;
  }

  String get quantityMessage =>
      isQuantityValid ? 'Valid' : 'Quantity must be between 5 and 10';

  Color get quantityMessageColor => isQuantityValid ? Colors.green : Colors.red;

  bool get isFormValid => isNameValid && isQuantityValid;

  void onCreate() {
    final grocery = Grocery(
      name: itemName,
      quantity: int.parse(itemQuantity),
      category: itemCategory,
    );
    Navigator.pop<Grocery>(context, grocery);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itemName = newValue;
    });
  }

  void onQuantityChanged(String newValue) {
    setState(() {
      itemQuantity = newValue;
    });
  }

  void onCategoryChanged(GroceryCategory? newValue) {
    if (newValue == null) return;

    setState(() {
      itemCategory = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Add a new item', style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: const InputDecoration(label: Text('Title')),
                    onChanged: onNameChanged,
                  ),
                  Visibility(
                    visible: showNameMessage,
                    child: Text(
                      nameMessage,
                      style: TextStyle(color: nameMessageColor),
                    ),
                  ),
                  TextField(
                    decoration: const InputDecoration(label: Text('Quantity')),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: onQuantityChanged,
                  ),
                  Visibility(
                    visible: showQuantityMessage,
                    child: Text(
                      quantityMessage,
                      style: TextStyle(color: quantityMessageColor),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DropdownButton<GroceryCategory>(
                    value: itemCategory,
                    isExpanded: true,
                    items: [
                      for (final category in GroceryCategory.values)
                        DropdownMenuItem<GroceryCategory>(
                          value: category,
                          child: Row(
                            children: [
                              Container(
                                width: 16,
                                height: 16,
                                color: category.color,
                              ),
                              const SizedBox(width: 10),
                              Text(category.label),
                            ],
                          ),
                        ),
                    ],
                    onChanged: onCategoryChanged,
                  ),
                ],
              ),
            ),
          ),
          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(onPressed: onCancel, child: const Text('Cancel')),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: const Text('Create'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
