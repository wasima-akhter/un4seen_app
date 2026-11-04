import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _lastViewedAnnouncementIdKey =
      'last_viewed_announcement_id';
  static const String _blockedUsersKey = 'blocked_user_ids';

  late SharedPreferences _prefs;

  Future<LocalStorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  Future<void> saveTokens(String access, String refresh) async {
    await _prefs.setString(_accessTokenKey, access);
    await _prefs.setString(_refreshTokenKey, refresh);
  }

  String? get accessToken => _prefs.getString(_accessTokenKey);
  String? get refreshToken => _prefs.getString(_refreshTokenKey);

  String? get lastViewedAnnouncementId =>
      _prefs.getString(_lastViewedAnnouncementIdKey);

  Future<void> saveLastViewedAnnouncementId(String id) async {
    await _prefs.setString(_lastViewedAnnouncementIdKey, id);
  }

  List<String> get blockedUserIds =>
      _prefs.getStringList(_blockedUsersKey) ?? <String>[];

  Future<void> blockUser(String userId) async {
    final list = blockedUserIds.toSet()..add(userId);
    await _prefs.setStringList(_blockedUsersKey, list.toList());
  }

  Future<void> unblockUser(String userId) async {
    final list = blockedUserIds.toSet()..remove(userId);
    await _prefs.setStringList(_blockedUsersKey, list.toList());
  }

  bool isUserBlocked(String userId) => blockedUserIds.contains(userId);

  Future<void> clear() async {
    await _prefs.remove(_accessTokenKey);
    await _prefs.remove(_refreshTokenKey);
  }
}
