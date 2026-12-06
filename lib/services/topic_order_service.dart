import 'package:shared_preferences/shared_preferences.dart';

class TopicOrderService {
  static const _key = 'topicOrder';

  Future<void> saveTopicOrder(List<String> topicIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, topicIds);
  }

  Future<List<String>?> loadTopicOrder() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key);
  }
}