# Grocery App assignment walkthrough

This walkthrough follows Parts 1–4 of the [assignment PDF](<../W11 - PRACTICE - Validation  & CRUD operations - Grocery App.pdf>). Follow the parts in order from the starter-code review through adding and removing groceries.

## Part 1 — Understand the starter code and display groceries

### Read the starter code

1. [`grocery.dart`](lib/models/grocery.dart) defines a `Grocery` with a generated ID, a name, an integer quantity, and a category. Each `GroceryCategory` has a label and a color.
2. [`main.dart`](lib/main.dart) creates one `GroceryService` and passes it to the `GroceryScreen` constructor. The screen accesses it through `widget.groceryService`.
3. [`grocery_service.dart`](lib/service/grocery_service.dart) stores the groceries in a private list and exposes an unmodifiable list through its `groceries` getter. This lets the screen read and display the groceries while keeping changes inside the service.
4. The starter service provides `addGrocery(grocery)` and `removeGrocery(groceryId)`. Parts 3 and 4 connect these previously unused methods to the screen. The service's private `_getGroceryFor` helper looks up the item to remove by ID.

### Task 1.1 — Show the category color

1. Open [`grocery_tile.dart`](lib/ui/grocery/grocery_tile.dart) and find the `ListTile`.
2. Set `leading` to a `Container` with a width and height of 20. Use `grocery.category.color` so the square matches the category of the current item.

### Task 1.2 — Show the quantity

1. Set the tile's `trailing` widget to `Text(grocery.quantity.toString())`. The tile continues to use the grocery name as its title.
2. Check that Milk, Bananas, and Shampoo display quantities 1, 5, and 5, respectively, next to their category colors.

### Task 1.3 — Open and cancel the form

1. In [`grocery_screen.dart`](lib/ui/grocery/grocery_screen.dart), use `showModalBottomSheet<Grocery>` inside the `onCreateGrocery` handler for the app bar's **+** button.
2. Set `isScrollControlled: true` so the sheet can use more screen height. Return a `GroceryForm` from the sheet's builder.
3. In the form, **Cancel** calls `Navigator.pop(context)` to close the sheet without returning a grocery.

**Verification** — The first two widget tests checked the dimensions and colors of the squares, the displayed quantities, the sheet's scroll-control setting, and the Cancel flow.

## Part 2 — Complete the form

### Task 2.1 — Add and validate the quantity field

1. In [`grocery_form.dart`](lib/ui/grocery/grocery_form.dart), follow the starter name field's pattern. Its `onChanged` handler saves the text with `setState`, and getters decide which message to display. The name rule requires at least five characters and the lowercase text `ronan`.
2. Add a **Quantity** `TextField`. Set `keyboardType` to `TextInputType.number` for a numeric keyboard and use `FilteringTextInputFormatter.digitsOnly` to filter letters, minus signs, and decimal points from typed or pasted input.
3. Keep the text in `itemQuantity` and update it with `setState` whenever the field changes. Use `int.tryParse` in `isQuantityValid` and require a value from 5 through 10, inclusive.
4. Hide feedback while the field is empty. Show green **Valid** for an accepted quantity and red **Quantity must be between 5 and 10** for an invalid one. Keep the messages in place with `Visibility` so showing or hiding them preserves the text already entered in the fields.

### Task 2.2 — Add the category dropdown

1. Store the selection in `itemCategory` with `GroceryCategory.fruit` as the default.
2. Build a `DropdownButton<GroceryCategory>` with one `DropdownMenuItem` for each value in `GroceryCategory.values`. Each option uses a row with a small square in the category's color followed by its label.
3. Set the dropdown's `value` to `itemCategory` and update the selection with `setState` when the user picks a category.

### Task 2.3 — Enable Create only when the form is valid

1. Add the `isFormValid` getter to combine `isNameValid` and `isQuantityValid` with `&&`. Both checks must pass.
2. Set **Create**'s `onPressed` to `onCreate` when the form is valid and to `null` otherwise. Flutter disables a button with a null handler.

### Task 2.4 — Return the new grocery

1. In `onCreate`, build a `Grocery` from `itemName`, the parsed integer quantity, and `itemCategory`.
2. Call `Navigator.pop<Grocery>(context, grocery)` to close the form and return the item. This approach ties the result to the sheet closing. A callback could pass the item immediately and would require an additional function parameter on the form.

**Verification** — The form test checked digit filtering, red and green feedback, the 5 and 10 boundaries, out-of-range and empty input, and the disabled button. It also checked every category option, changed the selection from Fruit to Vegetables, and inspected the grocery returned by the sheet.

## Part 3 — Add the grocery to the list

1. Make `onCreateGrocery` asynchronous and await the result of `showModalBottomSheet<Grocery>`.
2. Return early if the result is `null` or the screen has been disposed. A cancelled sheet returns `null`.
3. Call `widget.groceryService.addGrocery(grocery)` inside `setState`. The service stores the grocery, and the screen rebuilds the list using the updated data.

**Verification** — The Add flow test submitted `ronan rice` with quantity 7 and category Carbs. It checked that the service held the new item and the list showed its name, color, and quantity.

## Part 4 — Remove a grocery with a swipe

### Task 4.1 — Remove the item through the service

1. Add `onRemoveGrocery(Grocery grocery)` to `GroceryScreen`.
2. Pass `grocery.id` to `widget.groceryService.removeGrocery` inside `setState`. The list refreshes after the service removes the item with that ID.

### Task 4.2 — Make tiles dismissible

1. In `ListView.builder`, wrap each `GroceryTile` in a `Dismissible`. Its default direction supports both left and right swipes.
2. Set the key to `ValueKey(grocery.id)`. The key follows the grocery when rows shift after deletion. An index key would be reused by the next grocery that moves into that position.
3. Call `onRemoveGrocery(grocery)` from `onDismissed`. Removing the item from the service also removes the dismissed widget on the next rebuild.

**Verification** — The swipe test removed items in both directions, confirmed the correct items remained, and checked for **No items added yet.** after the last deletion.

## Final checks and submission

Run these commands from `2_Start_Code` after installing the project dependencies with `flutter pub get`.

```sh
flutter test --no-pub
flutter analyze --no-pub
flutter build web --no-pub
```

All five [widget tests](test/widget_test.dart) passed, static analysis reported no issues, and the web build succeeded. For a manual walkthrough, run `flutter run -d chrome`, create an item such as `ronan rice`, and swipe its tile away.

For submission, the PDF asks you to push the final code to your GitHub repository, attach the repository link to the Microsoft Teams assignment, and turn it in.
