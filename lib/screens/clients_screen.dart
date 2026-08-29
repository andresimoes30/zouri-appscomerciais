import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:zouri_appscomerciais/models/add_client.dart';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';
import '../components/main_drawer.dart';
import '../models/client.dart';
import 'detalhes_clientes_screen.dart';
import 'add_client_screen.dart';

class ClientsScreen extends StatefulWidget {
  final String idVendedor;

  const ClientsScreen({super.key, required this.idVendedor});

  @override
  _ClientsScreenState createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  List<Client> _clients = [];
  List<Client> _filteredClients = [];
  TextEditingController searchController = TextEditingController();
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    _fetchClients();
  }

  Future<void> _fetchClients() async {
    final url =
        '${Webservice.webservice}${Webservice.listaclientes}vendedor=${widget.idVendedor}';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final List<Client> loadedClients = [];
        for (var client in jsonResponse['posts']) {
          loadedClients.add(Client(
            nome: client['post']['nome'],
            plafond: client['post']['plafond'],
            no: client['post']['no'],
            estab: client['post']['estab'],
            zona: client['post']['zona'],
            responsavel: '',
            morada: '',
            local: '',
            codpost: '',
            telefone: '',
            fax: '',
            ncont: '',
            vendedor: '',
            saldo: '',
            tlmvl: '',
            preco: '',
            area: '',
            email: '',
            numVendedor: '',
            limiteIdadeSaldo: '',
            bloqueado: '',
            obs: '',
            descontoLinha: '',
            desconto: '',
            reclamacoes: [],
          ));
        }

        setState(() {
          _clients = loadedClients;
          _filteredClients = loadedClients;
        });
      } else {
        throw Exception(
            '${'Erro_carregar_clientes:'.tr} ${response.statusCode}');
      }
    } catch (error) {
      print('Erro_carregar_clientes: $error'.tr);
    }
  }

  void _filterClients(String query) {
    final filtered = _clients
        .where((client) =>
            client.nome.toLowerCase().contains(query.toLowerCase()) ||
            client.no.toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() {
      _filteredClients = filtered;
    });
  }

  void _toggleSearch() {
    setState(() {
      isSearching = !isSearching;
      if (!isSearching) {
        searchController.clear();
        _filteredClients = _clients;
      }
    });
  }

  void _openClientDetailsPage(Client client) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => DetalhesClientesScreen(client),
      ),
    );
  }

  void _addClient(AddClient newClient) {
    setState(() {});
  }

  void _openAddClientScreen() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AddClientScreen(onSubmit: _addClient),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE2E2E2),
        title: Text("Clientes".tr),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
        ],
        bottom: isSearching
            ? PreferredSize(
                preferredSize: const Size.fromHeight(60.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: searchController,
                    onChanged: _filterClients,
                    decoration: InputDecoration(
                      labelText: "Pesquisar_clientes".tr,
                      hintText: "${"Pesquisar".tr}...",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              )
            : null,
      ),
      drawer: const MainDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: _filteredClients.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _filteredClients.length,
                itemBuilder: (ctx, index) {
                  final client = _filteredClients[index];
                  return Card(
                    margin: const EdgeInsets.all(10),
                    child: ListTile(
                      leading: const Icon(Icons.person),
                      title: Text('${'Cliente'.tr}: ${client.nome}'),
                      subtitle: Text('${'Numero_Cliente'.tr}: ${client.no}'),
                      onTap: () => _openClientDetailsPage(client),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: FloatingActionButton(
          onPressed: _openAddClientScreen,
          backgroundColor: Colors.orange,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          child: const Icon(Icons.add),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
