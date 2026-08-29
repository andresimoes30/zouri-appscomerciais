import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/screens/all_sneakers_screen.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';
import '../models/client.dart';
import '../models/sneaker_model.dart';
import '../views/shared/product_card.dart';
import 'add_to_cart_screen.dart';
import 'product_page_screen.dart';

class FazerEncomendaScreen extends StatefulWidget {
  final Client client;

  const FazerEncomendaScreen(this.client, {super.key});

  @override
  State<FazerEncomendaScreen> createState() => _FazerEncomendaScreenState();
}

class _FazerEncomendaScreenState extends State<FazerEncomendaScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<SneakersList> sneakers = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _fetchProducts();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchProducts() async {
    final url =
        '${Webservice.webservice}${Webservice.artigos}preco=2&no=${widget.client.no}';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final List<SneakersList> loadedSneakers = [];
        for (var productData in jsonResponse['posts']) {
          final product = SneakersList.fromJson(productData['post']);
          loadedSneakers.add(product);
        }
        setState(() {
          sneakers = loadedSneakers;
          _isLoading = false;
        });
      } else {
        throw Exception('Erro_carregar_produtos'.tr);
      }
    } catch (error) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _navigateToCarrinhoPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddToCartScreen(client: widget.client),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2E2E2),
        title: Text('Fazer_Encomenda'.tr),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    TextButton(
                      onPressed: () {
                        _tabController.animateTo(0);
                      },
                      child: Text(
                        'Artigos'.tr,
                        style: TextStyle(
                          color: _tabController.index == 0
                              ? Colors.black
                              : Colors.grey,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        _navigateToCarrinhoPage();
                      },
                      child: Text(
                        'Carrinho'.tr,
                        style: TextStyle(
                          color: _tabController.index == 1
                              ? Colors.black
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _isLoading
                  ? SizedBox(
                    height: MediaQuery.of(context).size.height / 2,
                    child: const SingleChildScrollView(
                      child: Center(
                          child: CircularProgressIndicator(), 
                        ),
                    ),
                  )
                  : Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.37,
                          child: ListView.builder(
                            itemCount: sneakers.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductPageScreen(
                                        product: sneakers[index],
                                      ),
                                    ),
                                  );
                                },
                                child: ProductCard(
                                  price:
                                      "${"A_partir_de".tr}: ${sneakers[index].sizes.first.price.toStringAsFixed(2)}€",
                                  id: sneakers[index].id,
                                  name: sneakers[index].name,
                                  image: sneakers[index].imageUrl,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Mais".tr,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        AllSneakersScreen(sneakers: sneakers),
                                  ),
                                );
                              },
                              child: const Row(
                                children: [
                                  Icon(Icons.arrow_forward),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.16,
                          child: ListView.builder(
                            itemCount: sneakers.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductPageScreen(
                                        product: sneakers[index],
                                      ),
                                    ),
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Column(
                                    children: [
                                      Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.1,
                                        width:
                                            MediaQuery.of(context).size.width *
                                                0.25,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Colors.black38,
                                              spreadRadius: 1,
                                              blurRadius: 0.8,
                                              offset: Offset(0, 1),
                                            )
                                          ],
                                        ),
                                        child: Column(
                                          children: [
                                            Expanded(
                                              child: Image.network(
                                                sneakers[index].imageUrl,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(4.0),
                                              child: Text(
                                                sneakers[index].name,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
