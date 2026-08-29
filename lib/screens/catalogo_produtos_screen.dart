import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:zouri_appscomerciais/models/sneaker_model.dart';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/screens/detalhes_catalogo_produtos_screen.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';

class CatalogoProdutosScreen extends StatefulWidget {
  const CatalogoProdutosScreen({super.key});

  @override
  _CatalogoProdutosScreenState createState() => _CatalogoProdutosScreenState();
}

class _CatalogoProdutosScreenState extends State<CatalogoProdutosScreen> {
  List<SneakersList> filteredSneakers = [];
  List<SneakersList> sneakersList = []; 
  TextEditingController searchController = TextEditingController();
  bool isSearching = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchSneakers();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchSneakers() async {
    const url =
        '${Webservice.webservice}${Webservice.artigos}preco=2&no=1111';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        final List<SneakersList> fetchedSneakers = [];

        for (var productData in jsonData['posts']) {
          final product = SneakersList.fromJson(productData['post']);
          fetchedSneakers.add(product);
        }

        setState(() {
          sneakersList = fetchedSneakers;
          filteredSneakers = fetchedSneakers;
          _isLoading = false;
        });
      } else {
        throw Exception('Erro_carregar_produtos'.tr);
      }
    } catch (e) {
      _isLoading = false;
    }
  }

  void filterSneakers(String query) {
    List<SneakersList> filteredList = sneakersList
        .where((sneaker) =>
            sneaker.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {
      filteredSneakers = filteredList;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(      
      backgroundColor: const Color(0xFFE2E2E2),

      appBar: AppBar(
      backgroundColor: const Color(0xFFE2E2E2),
        title: Text('Catalogo_de_produtos'.tr),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                if (!isSearching) {
                  searchController.clear();
                  filterSneakers('');
                }
              });
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: Column(
        children: [
          if (isSearching)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(8.0),
              height: isSearching ? 60 : 0,
              child: TextField(
                controller: searchController,
                onChanged: filterSneakers,
                decoration: InputDecoration(
                  labelText: "Pesquisar_produtos".tr,
                  hintText: "${"Pesquisar".tr}...",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          _isLoading
              ? SizedBox(
                  height: MediaQuery.of(context).size.height / 1.3,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                )
              : Expanded(
                  child: ListView.builder(
                    itemCount: filteredSneakers.length,
                    itemBuilder: (context, index) {
                      var sneaker = filteredSneakers[index];
                      return ListTile(
                        title: Text(sneaker.name),
                        subtitle: Text(
                            "${"A_partir_de".tr}: ${sneaker.sizes.first.price.toStringAsFixed(2)}€"),
                        leading: Image.network(
                          sneaker.imageUrl,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetalhesCatalogoProdutosScreen(
                                product: sneakersList[index],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
