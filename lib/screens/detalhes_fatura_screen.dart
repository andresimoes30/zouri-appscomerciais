import 'package:flutter/material.dart';
import 'package:get/get.dart';


class DetalhesFaturaScreen extends StatelessWidget {
  final List<Map<String, dynamic>> invoiceDetails;

  const DetalhesFaturaScreen(this.invoiceDetails, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalhes_Fatura'.tr),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: DataTable(
            columnSpacing: 20,
            columns: <DataColumn>[
              DataColumn(label: Text('Referencia'.tr)),
              DataColumn(label: Text('Designacao'.tr)),
              DataColumn(label: Text('Preco_artigo'.tr)),
              DataColumn(label: Text('Descricao'.tr)),
              DataColumn(label: Text('Quantidade'.tr)),
              DataColumn(label: Text('Total'.tr)),
            ],
            rows: invoiceDetails.map((item) {
              return DataRow(cells: <DataCell>[
                DataCell(Text(item['referencia'].toString())),
                DataCell(Text(item['designacao'].toString())),
                DataCell(Text(item['preco'].toStringAsFixed(2))),
                DataCell(Text(item['descricao'].toString())),
                DataCell(Text(item['quantidade'].toString())),
                DataCell(Text(item['total'].toStringAsFixed(2))),
              ]);
            }).toList(),
          ),
        ),
      ),
    );
  }
}
