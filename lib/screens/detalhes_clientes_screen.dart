import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zouri_appscomerciais/screens/fazer_encomenda_screen.dart';
import 'package:zouri_appscomerciais/screens/lista_reclamacoescliente_screen.dart';
import 'package:zouri_appscomerciais/screens/situacao_financeira_screen.dart';
import 'package:zouri_appscomerciais/utils/webservice.dart';
import '../models/client.dart';

class DetalhesClientesScreen extends StatefulWidget {
  final Client client;

  const DetalhesClientesScreen(this.client, {super.key});

  @override
  _DetalhesClientesScreenState createState() => _DetalhesClientesScreenState();
}

class _DetalhesClientesScreenState extends State<DetalhesClientesScreen> {
  Client _loadedClient = Client(
    responsavel: '',
    nome: '',
    morada: '',
    local: '',
    codpost: '',
    telefone: '',
    fax: '',
    plafond: '',
    ncont: '',
    zona: '',
    vendedor: '',
    no: '',
    saldo: '',
    tlmvl: '',
    estab: '',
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
  );

  @override
  void initState() {
    super.initState();
    _fetchClientDetails();
  }

  Future<void> _fetchClientDetails() async {
    final url =
        '${Webservice.webservice}${Webservice.dadoscliente}no=${widget.client.no}&estab=${widget.client.estab}';
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final List<Client> loadedClients = [];
        for (var clientData in jsonResponse['posts']) {
          final client = Client.fromJson(clientData['post']);
          loadedClients.add(client);
        }
        setState(() {
          _loadedClient =
              loadedClients.isNotEmpty ? loadedClients.first : _loadedClient;
        });
      } else {
        throw Exception('Erro_carregar_detalhes_cliente'.tr);
      }
    } catch (error) {
      print('${'Erro_carregar_detalhes_cliente:'.tr} $error');
    }
  }

  Widget _buildCustomButton({
    required String buttonText,
    required IconData icon,
    required Function() onTap,
    required BuildContext context,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Material(
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 60,
            width: 120,
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon),
                const SizedBox(height: 5),
                Center(
                  child: Text(
                    buttonText,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildInfoTextList() {
    List<Widget> infoTextList = [];

    void addInfoText(String label, String value) {
      if (value.isNotEmpty && value != '0.0' && value != '0') {
        infoTextList.add(_buildInfoText(label, value));
      }
    }

    addInfoText('${'Nome'.tr}:', _loadedClient.nome);
    addInfoText('${'Morada'.tr}:', _loadedClient.morada);
    addInfoText('${'Local'.tr}:', _loadedClient.local);
    addInfoText('${'Codigo_Postal'.tr}:', _loadedClient.codpost);
    addInfoText('${'Telefone'.tr}:', _loadedClient.telefone);
    addInfoText('${'Fax'.tr}:', _loadedClient.fax);
    addInfoText('${'Plafond'.tr}:', _loadedClient.plafond);
    addInfoText('${'Numero_conta'.tr}:', _loadedClient.ncont);
    addInfoText('${'Zona'.tr}:', _loadedClient.zona);
    addInfoText('${'Vendedor'.tr}:', _loadedClient.vendedor);
    addInfoText('${'Numero'.tr}:', _loadedClient.no);
    addInfoText('${'Saldo'.tr}:', _loadedClient.saldo);
    addInfoText('${'Telemovel'.tr}:', _loadedClient.tlmvl);
    addInfoText('${'Estabelecimento'.tr}:', _loadedClient.estab);
    addInfoText('${'Preco'.tr}:', _loadedClient.preco);
    addInfoText('${'Area'.tr}:', _loadedClient.area);
    addInfoText('${'Email'.tr}:', _loadedClient.email);
    addInfoText('${'Numero_Vendedor'.tr}:', _loadedClient.numVendedor);
    addInfoText('${'LimiteIdadeSaldo'.tr}:', _loadedClient.limiteIdadeSaldo);
    addInfoText('${'Bloqueado'.tr}:', _loadedClient.bloqueado);
    addInfoText('${'Observacoes'.tr}:', _loadedClient.obs);
    addInfoText('${'DescontoNaLinha'.tr}:', _loadedClient.descontoLinha);
    addInfoText('${'Desconto'.tr}:', _loadedClient.desconto);

    return infoTextList;
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> infoTextList = _buildInfoTextList();
    int halfLength = (infoTextList.length / 2).ceil();
    return Scaffold(
      backgroundColor: const Color(0xFFE2E2E2),
      appBar: AppBar(
        title: Text(widget.client.nome),
        backgroundColor: const Color(0xFFE2E2E2),
      ),
      bottomNavigationBar: GridView.count(
        crossAxisCount: 3,
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        children: [
          InkWell(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _buildCustomButton(
                  buttonText: 'Fazer_Encomenda'.tr,
                  icon: Icons.shopping_cart,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            FazerEncomendaScreen(_loadedClient),
                      ),
                    );
                  },
                  context: context,
                ),
              ],
            ),
          ),
          InkWell(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _buildCustomButton(
                  buttonText: 'Situacao_Financeira'.tr,
                  icon: Icons.account_balance_wallet,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SituacaoFinanceiraScreen(no: _loadedClient.no),
                      ),
                    );
                  },
                  context: context,
                ),
              ],
            ),
          ),
          InkWell(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                _buildCustomButton(
                  buttonText: 'Lista_reclamacoes'.tr,
                  icon: Icons.error,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ListaReclamacoesClienteScreen(
                          idVendedor: widget.client.numVendedor,
                          no: widget.client.no,
                          estab: widget.client.estab,
                          email: widget.client.email,
                        ),
                      ),
                    );
                  },
                  context: context,
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(1.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: infoTextList.sublist(0, halfLength),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: infoTextList.sublist(halfLength),
                  ),
                ),
              ],
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.4),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: RichText(
          text: TextSpan(
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
            ),
            children: [
              TextSpan(
                text: '$label ',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(text: value),
            ],
          ),
        ),
      ),
    );
  }
}
