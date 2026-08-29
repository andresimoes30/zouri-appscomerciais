import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerGuiaTamanhoScreen extends StatelessWidget {
  final List<Map<String, String>> tamanhoData = [
    {"EU": "35", "UK": "2", "US": "4,5", "CM": "22,5"},
    {"EU": "36", "UK": "3", "US": "5,5", "CM": "23"},
    {"EU": "37", "UK": "4", "US": "6,5", "CM": "23,5"},
    {"EU": "38", "UK": "5", "US": "7,5", "CM": "24"},
    {"EU": "39", "UK": "6", "US": "8,5", "CM": "25"},
    {"EU": "40", "UK": "7", "US": "9,5", "CM": "26"},
    {"EU": "41", "UK": "8", "US": "10,5", "CM": "26,5"},
    {"EU": "42", "UK": "9", "US": "11,5", "CM": "27"},
  ];

   VerGuiaTamanhoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              const Icon(Icons.info, size: 60, color: Colors.blue),
              const SizedBox(height: 20),
              Text("Guia_tamanho".tr,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(
                height: 20,
              ),
              DataTable(
                  columns: const [
                    DataColumn(label: Text("EU")),
                    DataColumn(label: Text("UK")),
                    DataColumn(label: Text("US")),
                    DataColumn(label: Text("CM")),
                  ],
                  rows: tamanhoData.map((size) {
                    return DataRow(cells: [
                      DataCell(Text(size['EU']!)),
                      DataCell(Text(size['UK']!)),
                      DataCell(Text(size['US']!)),
                      DataCell(Text(size['CM']!)),
                    ]);
                  }).toList()),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("OK"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
