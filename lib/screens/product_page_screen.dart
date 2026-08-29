import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import 'package:insta_image_viewer/insta_image_viewer.dart';
import 'package:provider/provider.dart';
import 'package:zouri_appscomerciais/models/products_cart.dart';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/screens/ver_guia_tamanho_screen.dart';
import '../components/cart_provider.dart';
import '../models/sneaker_model.dart';

class ProductPageScreen extends StatefulWidget {
  final SneakersList product;

  const ProductPageScreen({super.key, required this.product});

  @override
  _ProductPageScreenState createState() => _ProductPageScreenState();
}



class _ProductPageScreenState extends State<ProductPageScreen> {
  String? selectedSize;
  int quantity = 1;

  void _addToCart() async {
    if (selectedSize != null) {

      final ListaProdutosCart produto =  ListaProdutosCart(
            id: widget.product.id,
            name: widget.product.name,
            imageUrl: widget.product.imageUrl,
            size: selectedSize.toString(),
            price: widget.product.sizes
                .where((size) => size.size == selectedSize)
                .first
                .price
                .toString(),
            sizeID: widget.product.sizes
                .where((size) => size.size == selectedSize)
                .first
                .sizeID
                .toString(),
            colorID: widget.product.sizes
                .where((size) => size.size == selectedSize)
                .first
                .colorID
                .toString(),
            color: widget.product.sizes
                .where((size) => size.size == selectedSize)
                .first
                .color,
            quantity: quantity);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Produto_Adicionado'.tr),
          duration: const Duration(seconds: 2),
        ),
      );
        Provider.of<CartProvider>(context, listen: false).addToCartbd(produto
       ,
      );
      Navigator.pop(context);

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Selecione_tamanho'.tr),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String startingPriceText =
        '${'A_partir_de'.tr}: ${widget.product.sizes.first.price.toStringAsFixed(2)}€';

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            leadingWidth: 0,
            title: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(AntDesign.close),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Icon(Ionicons.ellipsis_horizontal),
                  ),
                ],
              ),
            ),
            pinned: true,
            snap: false,
            floating: true,
            backgroundColor: const Color(0xFFE2E2E2),
            expandedHeight: MediaQuery.of(context).size.height * 0.4,
            flexibleSpace: FlexibleSpaceBar(
              background: InstaImageViewer(
                child: Image.network(
                  widget.product.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      2,
                      (index) => const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: CircleAvatar(
                          radius: 5,
                          backgroundColor: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.product.name,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  selectedSize != null
                      ? Text(
                          '${widget.product.sizes.where((size) => size.size == selectedSize).first.price.toStringAsFixed(2)}€',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        )
                      : Text(
                          startingPriceText,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Selecionar_tamanho".tr,
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(context, 
                              MaterialPageRoute(builder: (context) => VerGuiaTamanhoScreen()));
                            },
                            child: Text(
                              "Ver_guia_tamanho".tr,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 40,
                        child: ListView.builder(
                          itemCount: widget.product.sizes.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            String size = widget.product.sizes[index].size;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedSize = size;
                                });
                              },
                              child: Container(
                                width: 40,
                                height: 40,
                                alignment: Alignment.center,
                                margin: const EdgeInsets.symmetric(horizontal: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.black),
                                  color: size == selectedSize
                                      ? Colors.black
                                      : Colors.grey[300],
                                ),
                                child: Text(
                                  size,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: size == selectedSize
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Divider(
                    indent: 10,
                    endIndent: 10,
                    color: Colors.black,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (quantity > 1) {
                            setState(() {
                              quantity--;
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.remove, size: 20),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '$quantity',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            quantity++;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(Icons.add, size: 20),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Divider(
                    indent: 10,
                    endIndent: 10,
                    color: Colors.black,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.product.description,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: GestureDetector(
                        onTap: _addToCart,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          height: 50,
                          width: MediaQuery.of(context).size.width * 0.9,
                          child: Center(
                            child: Text(
                              "Adicionar_Carrinho".tr,
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
