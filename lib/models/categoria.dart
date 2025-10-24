class Categoria {
  final int? id;
  final String name;
  final String? icon; // logical icon name
  final String? color; // ARGB hex (e.g. FF7BE0C3)

  const Categoria({this.id, required this.name, this.icon, this.color});

  factory Categoria.fromJson(Map<String, dynamic> json) => Categoria(
        id: json['id'] as int?,
        name: json['name'] as String,
        icon: json['icon'] as String?,
        color: json['color'] as String?,
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'name': name,
        if (icon != null) 'icon': icon,
        if (color != null) 'color': color,
      };
}
