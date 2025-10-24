import 'package:dio/dio.dart';
import '../models/ingreso.dart';
import 'api_client.dart';

class IngresoApi {
  final Dio _dio = ApiClient().dio;

  Future<List<Ingreso>> getAll() async {
    final res = await _dio.get('/gestor/ingreso');
    final data = res.data as List<dynamic>;
    return data.map((e) => Ingreso.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Ingreso> create(Ingreso ingreso) async {
    final res = await _dio.post('/gestor/ingreso', data: ingreso.toJson());
    return Ingreso.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> delete(int id) async {
    await _dio.delete('/gestor/ingreso/$id');
  }
}
