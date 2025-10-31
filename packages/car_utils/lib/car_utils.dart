import 'package:intl/intl.dart';

String formatMileage(int mileage) {
  final formatter = NumberFormat('#,###', 'ru_RU');
  return '${formatter.format(mileage)} км';
}

String? defaultImageForBrand(String brand) {
  final normalized = brand.trim().toLowerCase();
  return _brandImages[normalized];
}

List<String> defaultBrandImages() => List<String>.from(_brandImages.values);

const Map<String, String> _brandImages = {
  'toyota': 'https://images.unsplash.com/photo-1605559424843-9e4c228bf79b?auto=format&fit=crop&w=1200&q=80',
  'hyundai': 'https://images.unsplash.com/photo-1615109398623-88346a601842?auto=format&fit=crop&w=1200&q=80',
  'volkswagen': 'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&w=1200&q=80',
  'kia': 'https://images.unsplash.com/photo-1606664515524-ed3b3f17f4be?auto=format&fit=crop&w=1200&q=80',
  'mercedes-benz': 'https://images.unsplash.com/photo-1525609004556-c46c7d6cf023?auto=format&fit=crop&w=1200&q=80',
  'skoda': 'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?auto=format&fit=crop&w=1200&q=80',
};
