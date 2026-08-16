abstract class ICacheService {
  Future<void> saveString({required String key, required String value, Duration? ttl});
  Future<String?> getString({required String key});

  Future<void> saveInt({required String key, required int value, Duration? ttl});
  Future<int?> getInt({required String key});

  Future<void> saveBool({required String key, required bool value, Duration? ttl});
  Future<bool?> getBool({required String key});

  Future<bool> contains({required String key});

  Future<void> remove({required String key});

  Future<void> clear();
}
