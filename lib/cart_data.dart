class CartItem {
  final Map<String, dynamic> product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartData {
  static final List<CartItem> cartItems = [];

  static void addToCart(Map<String, dynamic> product) {
    for (var item in cartItems) {
      if (item.product['nama'] == product['nama']) {
        item.quantity++;
        return;
      }
    }

    cartItems.add(CartItem(product: product));
  }
}