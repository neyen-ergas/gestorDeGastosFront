import 'package:flutter/material.dart';

const Map<String, IconData> kIconMap = {
  // Cuentas / Finanzas
  'bank': Icons.account_balance,
  'wallet': Icons.account_balance_wallet_outlined,
  'card': Icons.credit_card,
  'cash': Icons.attach_money,
  'coins': Icons.monetization_on_outlined,
  'bill': Icons.receipt_long,
  'calc': Icons.calculate_outlined,
  'chart': Icons.insert_chart_outlined,
  'trend_up': Icons.trending_up,
  'percent': Icons.percent,
  'savings': Icons.savings_outlined,

  // Compras
  'cart': Icons.shopping_cart,
  'bag': Icons.shopping_bag_outlined,
  'gift': Icons.card_giftcard,
  'price_tag': Icons.local_offer_outlined,
  'store': Icons.store_mall_directory_outlined,
  'laptop': Icons.laptop_mac,
  'phone': Icons.smartphone,
  'camera': Icons.photo_camera_outlined,
  'watch': Icons.watch_outlined,
  'shoe': Icons.directions_run,
  'dress': Icons.checkroom,

  // Comida y bebida
  'beer': Icons.sports_bar_outlined,
  'burger': Icons.lunch_dining_outlined,
  'pizza': Icons.local_pizza_outlined,
  'coffee': Icons.local_cafe,
  'tea': Icons.emoji_food_beverage_outlined,
  'icecream': Icons.icecream_outlined,
  'fish': Icons.set_meal_outlined,
  'bread': Icons.bakery_dining_outlined,
  'bottle': Icons.local_drink_outlined,

  // Casa
  'home': Icons.home_outlined,
  'painting': Icons.image_outlined,
  'plant': Icons.local_florist_outlined,
  'key': Icons.vpn_key_outlined,
  'clean': Icons.cleaning_services_outlined,
  'wash': Icons.local_laundry_service_outlined,
  'sofa': Icons.chair_alt_outlined,
  'bed': Icons.bed_outlined,
  'light': Icons.lightbulb_outline,
  'tools': Icons.home_repair_service_outlined,
  'drill': Icons.build_outlined,
  'toilet': Icons.wc,
  'desk': Icons.table_restaurant_outlined,
  'tv': Icons.tv_outlined,
  'fridge': Icons.kitchen_outlined,
  'pan': Icons.soup_kitchen_outlined,

  // Transporte
  'bus': Icons.directions_bus_filled,
  'car': Icons.directions_car_filled,
  'bike': Icons.pedal_bike,
  'subway': Icons.directions_subway_filled,
  'train': Icons.train,
  'tram': Icons.tram,
  'taxi': Icons.local_taxi,
  'scooter': Icons.electric_scooter,
  'plane': Icons.flight,
  'ship': Icons.directions_boat_filled,
  'parking': Icons.local_parking_outlined,

  // Salud y belleza
  'health': Icons.health_and_safety_outlined,
  'heartbeat': Icons.favorite_border,
  'doctor': Icons.medical_services_outlined,
  'meds': Icons.vaccines_outlined,
  'spa': Icons.spa_outlined,
  'glasses': Icons.remove_red_eye_outlined,
  'lipstick': Icons.brush_outlined,
  'razor': Icons.content_cut,

  // Educación
  'bell': Icons.notifications_none,
  'book': Icons.menu_book_outlined,
  'certificate': Icons.grade_outlined,
  'cap': Icons.school_outlined,
  'computer': Icons.computer_outlined,
  'trophy': Icons.emoji_events_outlined,

  // Entretenimiento / ocio
  'mic': Icons.mic_none_outlined,
  'film': Icons.movie_creation_outlined,
  'music': Icons.music_note,
  'popcorn': Icons.local_movies_outlined,
  'board': Icons.sports_esports_outlined,
  'friends': Icons.group_outlined,
  'target': Icons.adjust_outlined,
  'ticket': Icons.confirmation_number_outlined,

  // Familia / Mascotas / Niños
  'baby': Icons.child_care_outlined,
  'kid': Icons.face_retouching_natural_outlined,
  'stroller': Icons.stroller_outlined,
  'family': Icons.family_restroom_outlined,
  'dog': Icons.pets_outlined,
  'cat': Icons.pets,
  'paw': Icons.pets_outlined,

  // Deporte/Rutina & Viaje
  'gym': Icons.fitness_center,
  'run': Icons.directions_run,
  'tennis': Icons.sports_tennis,
  'football': Icons.sports_soccer,
  'sun': Icons.wb_sunny_outlined,
  'camp': Icons.park_outlined,
  'hotel': Icons.hotel_outlined,
  'luggage': Icons.luggage_outlined,
  'beach': Icons.beach_access_outlined,

  // Otros
  'info': Icons.info_outline,
  'question': Icons.help_outline,
  'star': Icons.star_border,
  'heart': Icons.favorite_border,
};

IconData iconFromName(String? name) => kIconMap[name] ?? Icons.category_outlined;

Color? colorFromHex(String? hex) {
  if (hex == null || hex.isEmpty) return null;
  try {
    return Color(int.parse(hex, radix: 16)); // ARGB
  } catch (_) {
    return null;
  }
}
