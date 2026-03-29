class MenuItem {
  final String name;
  final String image;
  final int price;
  final String type;

  const MenuItem({
    required this.name,
    required this.image,
    required this.price,
    required this.type,
  });

  factory MenuItem.fromMap(Map<String, String> m) => MenuItem(
    name: m['name'] ?? '',
    image: m['image'] ?? '',
    price: int.tryParse(m['price'] ?? '0') ?? 0,
    type: m['type'] ?? '',
  );
}
