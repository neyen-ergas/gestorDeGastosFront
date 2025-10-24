import 'categoria.dart';

class Gasto {
  final int? id;
  final String name;
  final String description;
  final double price;
  final Categoria? categoria;

  const Gasto({this.id, required this.name, required this.description, required this.price, this.categoria});

  factory Gasto.fromJson(Map<String, dynamic> json) => Gasto(
        id: json['id'] as int?,
        name: json['name'] as String,
        description: (json['description'] as String?) ?? '',
        price: (json['price'] as num).toDouble(),
        categoria: json['categoria'] != null ? Categoria.fromJson(json['categoria'] as Map<String, dynamic>) : null,
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'name': name,
        'description': description,
        'price': price,
        if (categoria != null) 'categoria': categoria!.toJson(),
      };
}
