import 'dart:math';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class ImageService {
  ImageService._();

  static final ImageService instance = ImageService._();

  final BaseCacheManager _cacheManager = DefaultCacheManager();
  final List<String> _pool = <String>[];
  final Random _random = Random();
  int _poolIndex = 0;

  Future<void> preload(List<String> urls) async {
    final uniqueUrls = <String>{
      for (final url in urls)
        if (url.trim().isNotEmpty) url.trim(),
    };

    _pool
      ..clear()
      ..addAll(uniqueUrls);
    _pool.shuffle(_random);
    _poolIndex = 0;

    for (final url in _pool) {
      try {
        await _cacheManager.downloadFile(url);
      } catch (_) {
        // Игнорируем ошибки, чтобы прогрев не прерывал запуск приложения.
      }
    }
  }

  String? getNextImageUrl() {
    if (_pool.isEmpty) return null;
    final url = _pool[_poolIndex % _pool.length];
    _poolIndex++;
    return url;
  }
}
