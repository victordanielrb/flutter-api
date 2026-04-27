import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/carro.dart';

class CarroService {
  static const String baseUrl = 'http://localhost:3005/api/carros';

  Future<List<Carro>> listar() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Carro.fromJson(json)).toList();
    }
    throw Exception('Erro ao carregar carros');
  }

  Future<Carro> buscarPorId(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/$id'));
    if (response.statusCode == 200) {
      return Carro.fromJson(jsonDecode(response.body));
    }
    throw Exception('Carro não encontrado');
  }

  Future<Carro> criar(Carro carro) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(carro.toJson()),
    );
    if (response.statusCode == 201) {
      return Carro.fromJson(jsonDecode(response.body));
    }
    final erro = jsonDecode(response.body);
    throw Exception(erro['erro'] ?? 'Erro ao criar carro');
  }

  Future<Carro> atualizar(int id, Carro carro) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(carro.toJson()),
    );
    if (response.statusCode == 200) {
      return Carro.fromJson(jsonDecode(response.body));
    }
    final erro = jsonDecode(response.body);
    throw Exception(erro['erro'] ?? 'Erro ao atualizar carro');
  }

  Future<void> deletar(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200) {
      throw Exception('Erro ao deletar carro');
    }
  }
}