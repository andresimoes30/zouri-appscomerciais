import 'dart:convert';

class SneakersList {
  final String id;
  final String name;
  final String imageUrl;
  final List<ProductSize> sizes;
  final String price;
  final String description;
  final String title;
  final List<String> colors;

  SneakersList({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.sizes,
    required this.price,
    required this.description,
    required this.title,
    required this.colors,
  });

  factory SneakersList.fromJson(Map<String, dynamic> json) {
    


    final tamanhost = jsonDecode(json['tamanhos'].toString());

    List<String> parsedColors = (tamanhost as List<dynamic>)
        .map((size) => size['cor'].toString())
        .toSet()
        .toList();

      return SneakersList(
      id: json['ItemID'] ?? '',
      name: json['Description'] ?? '',
      imageUrl: json['imagens'] ?? '',
      sizes: (tamanhost)
          .map((size) => ProductSize(
              size: size['tamanho'].toString(),
              price: double.parse(size['UnitPrice']),
              PhysicalUnits: double.parse(size['PhysicalUnits']).toInt(),
              color: size['cor'],
              WarehouseID: size['WarehouseID'],
              sizeID: size['SizeID'],
              colorID: size['Colorid'],
              ))
          .toList(),
      price: '€${json['UnitPrice'].toString()}',
      description: json['descricao_tecnica'] ?? '',
      title: json['Description'] ?? '',
      colors: parsedColors,
    );
    }
  
     
  

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'sizes': sizes
          .map((size) => size.toMap())
          .toList(), 
      'price': price,
      'description': description,
      'title': title,
      'colors': colors.join(','), 
    };
  }

  SneakersList copyWith({
    String? id,
    String? name,
    String? imageUrl,
    List<ProductSize>? sizes,
    String? price,
    String? description,
    String? title,
    List<String>? colors,
  }) {
    return SneakersList(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      sizes: sizes ?? this.sizes,
      price: price ?? this.price,
      description: description ?? this.description,
      title: title ?? this.title,
      colors: colors ?? this.colors,
    );
  }
}

class ProductSize {
  String size;
  double price;
  int PhysicalUnits;
  String color;
  String WarehouseID;
  String sizeID;
  String colorID;

  ProductSize(
      {required this.size,
      required this.price,
      required this.PhysicalUnits,
      required this.color,
      required this.WarehouseID,
      required this.sizeID,
      required this.colorID
});

  factory ProductSize.fromJson(Map<String, dynamic> json) {
    return ProductSize(
        size: json['tamanho'],
        price: double.tryParse(json['UnitPrice']) ?? 0.0,
        PhysicalUnits: json['PhysicalUnits'],
        color: json['cor'],
        WarehouseID: json['WarehouseID'],
        sizeID: json['sizeID'],
        colorID: json['colorID']
        );
  }

  Map<String, dynamic> toMap() {
    return {
      'size': size,
      'price': price,
      'PhysicalUnits': PhysicalUnits,
      'color': color,
      'WarehouseID': WarehouseID,
      'sizeID': sizeID,
      'colorID': colorID
    };
  }
}
