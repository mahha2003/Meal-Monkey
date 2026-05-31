class CartItem {
  final String name;
  final int price;
  final String image;

  CartItem({required this.name, required this.price, required this.image});
}

class Cart {
  static final List<CartItem> items = [];

  static void addItem(CartItem item) {
    items.add(item);
  }

  static int get subtotal => items.fold(0, (sum, item) => sum + item.price);

  static int get delivery => items.isEmpty ? 0 : 2;

  static int get total => subtotal + delivery;
}
