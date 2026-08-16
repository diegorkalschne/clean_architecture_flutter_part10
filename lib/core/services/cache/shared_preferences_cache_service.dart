import 'package:shared_preferences/shared_preferences.dart';

import 'icache_service.dart';

class SharedPreferencesCacheService implements ICacheService {
  Future<SharedPreferences>? _preferences;
  Future<SharedPreferences> get _prefs => _preferences ??= SharedPreferences.getInstance();

  static const String _expirationSuffix = '_expires_at';
  String _expirationKey(String key) => '$key$_expirationSuffix';

  Future<void> _saveExpiration({required String key, required Duration? ttl}) async {
    final prefs = await _prefs;

    if (ttl == null) {
      await prefs.remove(_expirationKey(key));
      return;
    }

    await prefs.setInt(
      _expirationKey(key),
      DateTime.now().add(ttl).millisecondsSinceEpoch,
    );
  }

  Future<bool> _isExpired({required String key}) async {
    final prefs = await _prefs;

    final expiresAt = prefs.getInt(_expirationKey(key));

    if (expiresAt == null) return false;

    if (DateTime.now().millisecondsSinceEpoch < expiresAt) return false;

    await prefs.remove(key);
    await prefs.remove(_expirationKey(key));

    return true;
  }

  @override
  Future<void> saveString({required String key, required String value, Duration? ttl}) async {
    final prefs = await _prefs;

    await prefs.setString(key, value);
    await _saveExpiration(key: key, ttl: ttl);
  }

  @override
  Future<String?> getString({required String key}) async {
    if (await _isExpired(key: key)) return null;

    final prefs = await _prefs;

    return prefs.getString(key);
  }

  @override
  Future<void> saveInt({required String key, required int value, Duration? ttl}) async {
    final prefs = await _prefs;

    await prefs.setInt(key, value);
    await _saveExpiration(key: key, ttl: ttl);
  }

  @override
  Future<int?> getInt({required String key}) async {
    if (await _isExpired(key: key)) return null;

    final prefs = await _prefs;

    return prefs.getInt(key);
  }

  @override
  Future<void> saveBool({required String key, required bool value, Duration? ttl}) async {
    final prefs = await _prefs;

    await prefs.setBool(key, value);
    await _saveExpiration(key: key, ttl: ttl);
  }

  @override
  Future<bool?> getBool({required String key}) async {
    if (await _isExpired(key: key)) return null;

    final prefs = await _prefs;

    return prefs.getBool(key);
  }

  @override
  Future<bool> contains({required String key}) async {
    if (await _isExpired(key: key)) return false;

    final prefs = await _prefs;

    return prefs.containsKey(key);
  }

  @override
  Future<void> remove({required String key}) async {
    final prefs = await _prefs;

    await prefs.remove(key);
    await prefs.remove(_expirationKey(key));
  }

  @override
  Future<void> clear() async {
    final prefs = await _prefs;

    await prefs.clear();
  }
}
