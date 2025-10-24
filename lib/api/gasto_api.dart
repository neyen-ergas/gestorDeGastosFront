import 'package:dio/dio.dart';
import '../models/gasto.dart';
import 'api_client.dart';

class GastoApi {
  final Dio _dio = ApiClient().dio;

  Future<List<Gasto>> getAll() async {
    final res = await _dio.get('/gestor/gasto');
    final data = res.data as List<dynamic>;
    return data.map((e) => Gasto.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Gasto> create(Gasto gasto) async {
    final res = await _dio.post('/gestor/gasto', data: gasto.toJson());
    return Gasto.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> delete(int id) async {
    await _dio.delete('/gestor/gasto/$id');
  }
}
