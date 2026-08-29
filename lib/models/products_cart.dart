class ListaProdutosCart {
  final String id;
  final String name;
  final String imageUrl;
  final String size;
  final String sizeID;
  final String price;
  final String color;
  final String colorID;
  int quantity;

  ListaProdutosCart({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.size,
    required this.price,
    required this.sizeID,
    required this.colorID,
    required this.color,
    required this.quantity,
  });

  static ListaProdutosCart fromMap(Map<String, Object?> json) => ListaProdutosCart(
        id: json['id'].toString(),
        name: json['name'].toString(),
        imageUrl: json['imageUrl'].toString(),
        size: json['size'].toString(),
        price: json['price'].toString(),
        sizeID: json['sizeID'].toString(),
        colorID: json['colorID'].toString(),
        color: json['color'].toString(),
        quantity: int.parse(json['quantity'].toString()),
      );

  Map<String, Object> toMap() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'size': size,
      'price': price,
      'sizeID': sizeID,
      'colorID': colorID,
      'color': color,
      'quantity': quantity,
    };
  }
}
