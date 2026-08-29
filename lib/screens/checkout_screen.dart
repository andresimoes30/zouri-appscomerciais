import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zouri_appscomerciais/components/cart_provider.dart';
import 'package:zouri_appscomerciais/components/db_helper.dart';
import 'package:zouri_appscomerciais/models/products_cart.dart';
import 'package:intl/intl.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';


class CheckoutScreen extends StatefulWidget {
  String idVendedor;
  final String no;
  final String estab;

  CheckoutScreen({super.key, 
    required this.idVendedor,
    required this.no,
    required this.estab,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getAllProducts();
  }

  getStringValuesSF() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? stringValue = prefs.getString('idVendedor');
    widget.idVendedor = stringValue!;
    return stringValue;
  }

  List<ListaProdutosCart> carrinho = [];
  double total = 0;

  Future<void> _addToCart() async {
    List<Map<String, Object>> lista = [];

    for (int i = 0; i < carrinho.length; i++) {
      ListaProdutosCart produto = carrinho[i];
      String notas =
          _notesController.text.isNotEmpty ? _notesController.text : "";

      Map<String, Object> t = {
        "ref": produto.id,
        "epv1": produto.price,
        "desc2": "0",
        "desc": '0',
        "qtd": produto.quantity,
        "total": (double.parse(produto.price)) * (produto.quantity),
        "tipo_desc": "P",
        "num_linha": i + 1,
        "no": widget.no,
        "estab": widget.estab,
        "preco_sd": produto.price,
        "preco": "1",
        "prospeccao": "0",
        "corid": produto.colorID,
        "cordesc": produto.color,
        "tamanhoid": produto.sizeID,
        "tamanhodesc": produto.size,
        "d_ent": DateFormat('MM/dd/yyyy').format(DateTime.now()),
        "notas": notas,
        "design": produto.name,
        "descontofinanceiro": "0",
        "totalcomdescontofinanceiro":
            (double.parse(produto.price)) * (produto.quantity),
        "ndos": "",
        "nmdos": "",
        "email1": "",
        "email2": "",
        "email3": "",
        "parceiro": "",
        "total_sd": (double.parse(produto.price)) * (produto.quantity),
        "num_vendedor": widget.idVendedor,
        "usr": widget.idVendedor,
        "zona": ""
      };

      lista.add(t);
    }

    final url = Uri.parse(
        '${Webservice.webservice}${Webservice.registarencomenda}');
    final headers = {'Content-Type': 'application/json'};
    final body = json.encode({"linhas": lista.toList()});

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      await DbHelper.deleteAll();
      Navigator.of(context).popUntil((route) => route.isFirst);
    } else {
    }
  }

  Future getAllProducts() async {
    carrinho =
        await Provider.of<CartProvider>(context, listen: false).loadProducts();

    total = 0;
    for (int i = 0; i < carrinho.length; i++) {
      total = total + double.parse(carrinho[i].price) * (carrinho[i].quantity);
    }

    setState(() {});

    return carrinho;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'A_sua_encomenda'.tr,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Subtotal:',
                  style: TextStyle(fontSize: 18),
                ),
                Text(
                  '${total.toStringAsFixed(2)}€',
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${'Envio'.tr}:",
                  style: const TextStyle(fontSize: 18),
                ),
                const Text(
                  '0€',
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(thickness: 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${'Total'.tr}:",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${total.toStringAsFixed(2)}€',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _notesController,
              decoration: InputDecoration(
                labelText: 'Notas'.tr,
                border: const OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await _addToCart();
          Navigator.of(context).popUntil((route) => route.isFirst);
        },
        label: Text(
          'Finalizar_Encomenda'.tr,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
