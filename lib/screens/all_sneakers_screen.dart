import 'package:flutter/material.dart';
import 'package:zouri_appscomerciais/models/sneaker_model.dart';
import 'package:get/get.dart';

import 'package:zouri_appscomerciais/screens/product_page_screen.dart';

class AllSneakersScreen extends StatefulWidget {
  final List<SneakersList> sneakers;

  const AllSneakersScreen({super.key, required this.sneakers});

  @override
  _AllSneakersScreenState createState() => _AllSneakersScreenState();
}

class _AllSneakersScreenState extends State<AllSneakersScreen> {
  List<SneakersList> filteredSneakers = []; 
  TextEditingController searchController = TextEditingController();
  bool isSearching = false;

  @override
  void initState() {
    filteredSneakers = widget.sneakers;
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _filterSneakers(String searchText) {
    setState(() {
      filteredSneakers = widget.sneakers
          .where((sneaker) =>
              sneaker.name.toLowerCase().contains(searchText.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            child: isSearching ? _buildSearchField() : const SizedBox.shrink(),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 20.0,
                crossAxisSpacing: 25.0,
                childAspectRatio: 0.75,
              ),
              itemCount: filteredSneakers.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductPageScreen(product: filteredSneakers[index]),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 3),
                        ),
                      ],
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            child: Image.network(
                              filteredSneakers[index].imageUrl,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            filteredSneakers[index].name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(

                            "${"A_partir_de".tr}: ${filteredSneakers[index].sizes.first.price.toStringAsFixed(2)}€",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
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
      appBar: AppBar(
        title: Text('Todas_sapatilhas'.tr),
        backgroundColor: const Color(0xFFE2E2E2),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                if (!isSearching) {
                  filteredSneakers = widget.sneakers;
                  searchController.clear();
                }
              });
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      color: const Color(0xFFE2E2E2),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: TextField(
        controller: searchController,
        onChanged: _filterSneakers,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: "Pesquisar".tr,
          hintStyle: const TextStyle(color: Colors.grey),
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: const BorderSide(color: Colors.grey),
          ),
        ),
      ),
    );
  }
}
