
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cep.dart';

class CepService {

  Future<Cep?> buscarCep(String cep) async {

    final url = 'https://viacep.com.br/ws/$cep/json/';

    final response = await http.get(Uri.parse(url));

    final dados = json.decode(response.body);

    if (dados['erro'] == true) {
      return null;
    }

    return Cep.fromJson(dados);
  }
}
