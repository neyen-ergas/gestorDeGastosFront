import 'categoria.dart';

class Ingreso {
  final int? id;
  final String descripcion;
  final double monto;
  final DateTime fecha;
  final Categoria? categoria;

  const Ingreso({this.id, required this.descripcion, required this.monto, required this.fecha, this.categoria});

  factory Ingreso.fromJson(Map<String, dynamic> json) => Ingreso(
        id: json['id'] as int?,
        descripcion: json['descripcion'] as String,
        monto: (json['monto'] as num).toDouble(),
        fecha: DateTime.parse(json['fecha'] as String),
        categoria: json['categoria'] != null ? Categoria.fromJson(json['categoria'] as Map<String, dynamic>) : null,
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'descripcion': descripcion,
        'monto': monto,
        'fecha': fecha.toIso8601String().split('T').first,
        if (categoria != null) 'categoria': categoria!.toJson(),
      };
}
