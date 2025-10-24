import 'package:dio/dio.dart';
import 'api_client.dart';

class ReporteApi {
  final Dio _dio = ApiClient().dio;

  Future<double> getBalance() async {
    final res = await _dio.get('/api/reportes/balance');
    final map = res.data as Map<String, dynamic>;
    return (map['balanceTotal'] as num?)?.toDouble() ?? 0.0;
  }
}
