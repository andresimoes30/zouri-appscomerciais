import 'package:http/http.dart' as http;
import 'package:get/get.dart';


Future<String> login(String username, String password) async {
  final url = Uri.parse(
      'http://access.mobme.pt/valida_acesso_zouri.php?user=$username&pwp=$password&package=pt.roninformatis.zouri');
  
  final response = await http.get(url);

  if (response.statusCode == 200) {
    return response.body;
  } else {
    throw Exception('Falha_Conectar_Servidor'.tr);
  }
}
