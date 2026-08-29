import 'package:flutter/material.dart';
import 'package:zouri_appscomerciais/components/db_helper.dart';
import 'package:zouri_appscomerciais/models/products_cart.dart';

class CartProvider extends ChangeNotifier {
  final List<ListaProdutosCart> _cartProducts = [];

  List<ListaProdutosCart> get cartProducts => _cartProducts;

  Future<List<ListaProdutosCart>> loadProducts() async {
    final dataList = await DbHelper.getAllProducts();    

    return dataList;
  }
  
   int removeCart (ListaProdutosCart product){
    
    DbHelper.delete(product);
    notifyListeners();

    return 1;
  }

   int updateCart (ListaProdutosCart product){
    
    DbHelper.update(product);
    notifyListeners();

    return 1;
  }

  void addToCartbd(ListaProdutosCart product) {
    ListaProdutosCart productToAdd = ListaProdutosCart(
      id: product.id,
      name: product.name,
      imageUrl: product.imageUrl,
      size: product.size,
      price: product.price,
      sizeID: product.sizeID,
      colorID: product.colorID,
      color: product.color,
      quantity: product.quantity,
    );

    _cartProducts.add(productToAdd);


    DbHelper.insert('cart', {
      'id': productToAdd.id,
      'name': productToAdd.name,
      'imageUrl': productToAdd.imageUrl,
      'size': productToAdd.size,
      'price': productToAdd.price,
      'sizeID': productToAdd.sizeID,
      'colorID': productToAdd.colorID,
      'color': productToAdd.color,
      'quantity': productToAdd.quantity
    }, productToAdd);
    notifyListeners();
  }
}
