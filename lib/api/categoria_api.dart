import 'package:dio/dio.dart';
import '../models/categoria.dart';
import 'api_client.dart';

class CategoriaApi {
  final Dio _dio = ApiClient().dio;

  Future<List<Categoria>> getAll() async {
    final res = await _dio.get('/gestor/categoria');
    final data = res.data as List<dynamic>;
    return data.map((e) => Categoria.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Categoria> create(Categoria c) async {
    final res = await _dio.post('/gestor/categoria', data: c.toJson());
    return Categoria.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> delete(int id) async {
    await _dio.delete('/gestor/categoria/$id');
  }
}
