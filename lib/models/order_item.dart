class orderItem {
  final String name;
  final int price;
  int qty;

  orderItem({required this.name, required this.price, this.qty = 1});

  int get subtotal => price * qty;
}
