import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zouri_appscomerciais/components/cart_provider.dart';
import 'package:zouri_appscomerciais/models/client.dart';
import 'package:zouri_appscomerciais/models/products_cart.dart';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/screens/checkout_screen.dart';
import '../components/db_helper.dart';

class AddToCartScreen extends StatefulWidget {
  final Client client;

  const AddToCartScreen({super.key, 
    required this.client,
  });

  @override
  _AddToCartScreenState createState() => _AddToCartScreenState();
}

class _AddToCartScreenState extends State<AddToCartScreen> {
  int quantity = 1;

  late ScrollController _scrollController;

  _scrollListener() {
    setState(() {});
  }

  @override
  void initState() {
    _scrollController = ScrollController();

    _scrollController.addListener(_scrollListener);

    super.initState();
  }

  List<ListaProdutosCart> carrinho = [];

  void _addToCart() async {}

  Future getAllProducts() async {
    carrinho =
        await Provider.of<CartProvider>(context, listen: false).loadProducts();

    return carrinho;
  }

  void _navigateToCheckoutPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckoutScreen(idVendedor: widget.client.numVendedor, no: widget.client.no, estab: widget.client.estab ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var crossAxisSpacing = 8;

    var screenWidth = MediaQuery.of(context).size.width;

    var crossAxisCount = 1;

    var width = (screenWidth - ((crossAxisCount - 1) * crossAxisSpacing)) /
        crossAxisCount;

    var cellHeight = 150;

    var aspectRatio = width / cellHeight;
    return FutureBuilder(
        future: getAllProducts(),
        builder: (context, snapshot) {
          if (snapshot.data == null) {
            return Scaffold(
              body: const Center(
                child: CircularProgressIndicator(),
              ),
              appBar: AppBar(
                backgroundColor: const Color(0xFFE2E2E2),
                title: Text('Carrinho'.tr),
              ),
            );
          } else {
            if (snapshot.data.length > 0) {
              return Scaffold(
                backgroundColor: const Color(0xFFE2E2E2),
                appBar: AppBar(
                  backgroundColor: const Color(0xFFE2E2E2),
                  title: Text('Carrinho'.tr),
                ),
                floatingActionButton: ElevatedButton(
                  onPressed: () {
                    _navigateToCheckoutPage();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Checkout'.tr,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            childAspectRatio: aspectRatio),
                        itemCount: snapshot.data.length,
                        shrinkWrap: true,
                        controller: _scrollController,
                        itemBuilder: (context, index) {
                          final produto =
                              snapshot.data[index] as ListaProdutosCart;
                          return Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            child: Image.network(
                                              produto.imageUrl,
                                              width: 100,
                                              height: 60,
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  vertical: 8.0,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      produto.name,
                                                      style: const TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              6.0),
                                                      child: InkWell(
                                                        onTap: () async {
                                                          await DbHelper.delete(
                                                              produto);
                                                          setState(() {});
                                                        },
                                                        child:
                                                            const Icon(Icons.delete),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(height: 5),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    '${'Tamanho'.tr}: ${produto.size}',
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.grey,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 20),
                                                  Text(
                                                    '${double.parse(produto.price).toStringAsFixed(2)}€',
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.fromLTRB(
                                                        50, 0, 0, 0),
                                                child: Text(
                                                  '${'Total'.tr}: ${(produto.quantity * double.parse(produto.price)).toStringAsFixed(2)}€',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        if (produto.quantity > 1) {
                                          produto.quantity--;
                                          DbHelper.update(produto);
                                          setState(() {});
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: const Icon(Icons.remove, size: 20),
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      '${produto.quantity}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    GestureDetector(
                                      onTap: () {
                                        produto.quantity++;
                                        DbHelper.update(produto);
                                        setState(() {});
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[200],
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: const Icon(Icons.add, size: 20),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Scaffold(
                backgroundColor: const Color(0xFFE2E2E2),
                appBar: AppBar(
                  backgroundColor: const Color(0xFFE2E2E2),
                  title: Text('Carrinho'.tr),
                ),
                body: Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Carrinho_Sem_Produtos".tr,
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }
          }
        });
  }
}
