import 'package:flutter/material.dart';
import '../models/category.dart';
import '../utils/app_routes.dart';

class CategoryItem extends StatelessWidget {
  final Category category;

  const CategoryItem(this.category, {super.key});

  void _selectCategory(BuildContext context) {
    switch (category.id) {
      case 'c1':
        Navigator.of(context).pushNamed(AppRoutes.FAZER_ENCOMENDA);
        break;
      case 'c2':
        Navigator.of(context).pushNamed(AppRoutes.SITUACAO_FINANCEIRA);
        break;
      case 'c3':
        Navigator.of(context).pushNamed(AppRoutes.DADOS_CLIENTE);
        break;
      case 'c4':
        Navigator.of(context).pushNamed(AppRoutes.LISTA_RECLAMACOES_CLIENTE);
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _selectCategory(context),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [
              category.color.withOpacity(0.6),
              category.color,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Text(
          category.title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}
